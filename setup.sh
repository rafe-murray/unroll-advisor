#!/bin/bash
# Set up this repo on the development machine: everything a sweep needs locally.
# For the UBC servers, use server/setup.sh instead.
#
# Usage: ./setup.sh
#   LLVM_BIN, if set, is the LLVM bin/ to build against; otherwise Homebrew's
#   llvm@23, then the opt on PATH. It must be LLVM 23.
#
# Every step is skipped when its result is already there, so the script is safe to
# rerun. Steps:
#   1. PolyBench/C 4.2.1-beta (sha256-checked) -> third_party/polybench-c-4.2.1-beta
#   2. the plugin                              -> advisor/plugin/build/UnrollAdvisor.so
#   3. ithemal/setup.sh: Ithemal, its models and BHive, and the ithemal:skl image
#      (skipped when docker is not installed)
#   4. uica/setup.sh: uiCA and its instruction tables
set -euo pipefail

PB_NAME=polybench-c-4.2.1-beta
PB_URL=https://downloads.sourceforge.net/project/polybench/$PB_NAME.tar.gz
PB_SHA=426519ee8443a5f2175de6a3e9328cda8917a5e33053d0e8f59855ab56d689a4

case ${1:-} in
  -h|--help) sed -n '2,16p' "$0"; exit 0 ;;
  ?*) echo "unknown argument $1" >&2; exit 2 ;;
esac

ROOT=$(cd "$(dirname "$0")" && pwd)
TP=$ROOT/third_party; mkdir -p "$TP"
log() { printf '\n== %s\n' "$*"; }

log "LLVM"
if [ -z "${LLVM_BIN:-}" ]; then
  if [ -x /opt/homebrew/opt/llvm@23/bin/opt ]; then
    LLVM_BIN=/opt/homebrew/opt/llvm@23/bin
  elif command -v opt >/dev/null; then
    LLVM_BIN=$(dirname "$(command -v opt)")
  else
    echo "cannot find LLVM: set LLVM_BIN or put its bin/ on PATH" >&2; exit 1
  fi
fi
LLVM_BIN=$(cd "$LLVM_BIN" && pwd)
LLVM_PREFIX=$(dirname "$LLVM_BIN")
"$LLVM_BIN/opt" --version | grep -q 'version 23\.' ||
  { echo "need LLVM 23: $LLVM_BIN/opt" >&2; exit 1; }
echo "$LLVM_BIN ($("$LLVM_BIN/opt" --version | grep -o 'version [0-9.]*'))"

PB=$TP/$PB_NAME
log "PolyBench"
if [ -f "$PB/utilities/polybench.c" ]; then
  echo "present: $PB"
else
  tgz=$TP/$PB_NAME.tar.gz
  curl -fL --retry 3 -o "$tgz" "$PB_URL"
  echo "$PB_SHA  $tgz" | shasum -a 256 -c --quiet || { rm -f "$tgz"; echo "bad checksum: $tgz" >&2; exit 1; }
  # Untar into a staging directory, then rename, so an interrupted run never looks finished.
  rm -rf "$PB.partial"; mkdir "$PB.partial"
  tar -xzf "$tgz" -C "$PB.partial" --strip-components=1
  rm -rf "$PB"; mv "$PB.partial" "$PB"; rm -f "$tgz"
fi

log "plugin"
cd "$ROOT/advisor"
PLUGIN=plugin/build/UnrollAdvisor.so
loads() { "$LLVM_BIN/opt" -load-pass-plugin "$PLUGIN" -disable-output </dev/null; }
build() {
  cmake -S plugin -B plugin/build -G Ninja -DCMAKE_BUILD_TYPE=Release \
    -DLLVM_DIR="$LLVM_PREFIX/lib/cmake/llvm" "$@" >/dev/null
  ninja -C plugin/build
}
# A build configured against another LLVM is stale.
if ! grep -qs "^LLVM_DIR:[A-Z]*=$LLVM_PREFIX/lib/cmake/llvm\$" plugin/build/CMakeCache.txt; then
  rm -rf plugin/build
fi
build -DUA_LINK_LLVM_DYLIB=OFF
if ! loads; then
  echo "plugin does not load into opt; relinking against libLLVM"
  build -DUA_LINK_LLVM_DYLIB=ON
  loads
fi
echo "loads into $LLVM_BIN/opt: $ROOT/advisor/$PLUGIN"

log "Ithemal"
if ! command -v docker >/dev/null; then
  echo "skipped: no docker on this machine, so the ithemal model is unavailable here"
else
  if ! docker info >/dev/null 2>&1 && [ "$(uname)" = Darwin ]; then
    echo "starting Docker"; open -a Docker
    for _ in $(seq 60); do docker info >/dev/null 2>&1 && break; sleep 2; done
  fi
  docker info >/dev/null 2>&1 || { echo "the Docker daemon is not running" >&2; exit 1; }
  "$ROOT/ithemal/setup.sh"
fi

log "uiCA"
"$ROOT/uica/setup.sh"

log "done"
cat <<EOF
To run the advisor:
  export LLVM_BIN=$LLVM_BIN
  cd $ROOT/advisor && python3 -m unittest discover tests
  python3 -m unroll_advisor sweep --polybench $PB --kernel gemm --models mca,uica -o out/gemm
EOF
