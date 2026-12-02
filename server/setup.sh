#!/bin/bash
# Set up a UBC ECE SSH server for the unroll-advisor tests and runs.
#
# From the Mac:   server/setup.sh [host] [--sweep KERNEL]   (host defaults to linux2)
#   UA_ROOT (default /tmp/<remote user>) is the install directory. The script
#   rsyncs this repo to $UA_ROOT/proj on the host, then runs the steps below there.
# On the server:  $UA_ROOT/proj/server/setup.sh --here [--sweep KERNEL]
#
# Every step is skipped when its result is already there, so the script is safe to
# rerun, e.g. after a reboot wipes /tmp (tmpfs). Steps:
#   1. LLVM 23.1.4 release archive (sha256-checked) -> $UA_ROOT/LLVM-23.1.4-Linux-X64
#   2. PolyBench/C 4.2.1-beta (sha256-checked)      -> $UA_ROOT/polybench-c-4.2.1-beta
#   3. the plugin, built with the system g++         -> advisor/plugin/build/UnrollAdvisor.so
#   4. $UA_ROOT/env.sh, which sets LLVM_BIN, PB and PATH
#   5. the advisor's unit tests, end to end included
#   6. with --sweep KERNEL: run (sweep + mca decisions), oracle build and oracle check
#      into advisor/out/KERNEL. Timing is left to you; the script prints the command.
set -euo pipefail

LLVM_VER=23.1.4
LLVM_NAME=LLVM-$LLVM_VER-Linux-X64
LLVM_URL=https://github.com/llvm/llvm-project/releases/download/llvmorg-$LLVM_VER/$LLVM_NAME.tar.xz
LLVM_SHA=25d814fda50d5fb0084b42be09605d8b1595d49d5e2e03a3345d7e112ff6f9f3
PB_NAME=polybench-c-4.2.1-beta
PB_URL=https://downloads.sourceforge.net/project/polybench/$PB_NAME.tar.gz
PB_SHA=426519ee8443a5f2175de6a3e9328cda8917a5e33053d0e8f59855ab56d689a4

HERE=0; HOST=linux2; KERNEL=
while [ $# -gt 0 ]; do
  case $1 in
    --here) HERE=1 ;;
    --sweep) KERNEL=${2:?--sweep needs a kernel}; shift ;;
    -h|--help) sed -n '2,17p' "$0"; exit 0 ;;
    -*) echo "unknown option $1" >&2; exit 2 ;;
    *) HOST=$1 ;;
  esac
  shift
done

log() { printf '\n== %s\n' "$*"; }

if [ $HERE = 0 ]; then
  # Mac side. UA_ROOT defaults to the remote user's /tmp directory.
  ROOT=$(cd "$(dirname "$0")/.." && pwd)
  REMOTE_ROOT=${UA_ROOT:-$(ssh -o BatchMode=yes "$HOST" 'echo /tmp/$USER')}
  log "sync $ROOT -> $HOST:$REMOTE_ROOT/proj"
  ssh -o BatchMode=yes "$HOST" "mkdir -p $REMOTE_ROOT && chmod 700 $REMOTE_ROOT"
  # Excluded paths are also kept on the server: its build and run outputs survive.
  rsync -a --delete --exclude .git/ --exclude .claude/ --exclude third_party/ \
    --exclude plugin/build/ --exclude __pycache__/ --exclude /advisor/out/ \
    -e 'ssh -o BatchMode=yes' "$ROOT/" "$HOST:$REMOTE_ROOT/proj/"
  exec ssh -o BatchMode=yes "$HOST" \
    "UA_ROOT=$REMOTE_ROOT bash $REMOTE_ROOT/proj/server/setup.sh --here ${KERNEL:+--sweep $KERNEL}"
fi

# Server side.
UA_ROOT=${UA_ROOT:-/tmp/$USER}
PROJ=$(cd "$(dirname "$0")/.." && pwd)
mkdir -p "$UA_ROOT"; chmod 700 "$UA_ROOT"; cd "$UA_ROOT"
echo "# host=$(hostname) root=$UA_ROOT load=$(cut -d' ' -f1-3 /proc/loadavg)"

# fetch URL FILE SHA256: download (resuming a partial file) and check the hash.
fetch() {
  if [ -f "$2" ] && echo "$3  $2" | sha256sum -c --status; then return; fi
  curl -fL --retry 3 -C - -o "$2" "$1" || { rm -f "$2"; curl -fL --retry 3 -o "$2" "$1"; }
  echo "$3  $2" | sha256sum -c --quiet || { rm -f "$2"; echo "bad checksum: $2" >&2; exit 1; }
}

# extract ARCHIVE DIR: untar into a staging directory, then rename, so an
# interrupted extraction never looks finished.
extract() {
  rm -rf "$2.partial"; mkdir "$2.partial"
  tar -xf "$1" -C "$2.partial" --strip-components=1
  rm -rf "$2"; mv "$2.partial" "$2"
}

LLVM=$UA_ROOT/$LLVM_NAME
llvm_ok() {
  for t in clang opt llc llvm-link llvm-mca llvm-mc llvm-objcopy llvm-size; do
    [ -x "$LLVM/bin/$t" ] || return 1
  done
  [ -f "$LLVM/lib/cmake/llvm/LLVMConfig.cmake" ] &&
    "$LLVM/bin/opt" --version | grep -q "version $LLVM_VER"
}
log "LLVM $LLVM_VER"
if llvm_ok; then
  echo "present: $LLVM"
else
  fetch "$LLVM_URL" "$LLVM_NAME.tar.xz" "$LLVM_SHA"
  extract "$LLVM_NAME.tar.xz" "$LLVM"
  llvm_ok || { echo "LLVM install incomplete: $LLVM" >&2; exit 1; }
  rm -f "$LLVM_NAME.tar.xz"  # 2 GB of tmpfs, i.e. RAM, on a shared machine
fi

PB=$UA_ROOT/$PB_NAME
log "PolyBench"
if [ -f "$PB/utilities/polybench.c" ]; then
  echo "present: $PB"
else
  fetch "$PB_URL" "$PB_NAME.tar.gz" "$PB_SHA"
  extract "$PB_NAME.tar.gz" "$PB"
  rm -f "$PB_NAME.tar.gz"
fi

# The release clang++ picks GCC 14's install directory, which has no libstdc++,
# so build with cmake's default compiler, the system g++.
log "plugin"
cd "$PROJ/advisor"
PLUGIN=plugin/build/UnrollAdvisor.so
loads() { "$LLVM/bin/opt" -load-pass-plugin "$PLUGIN" -disable-output </dev/null; }
build() {
  cmake -S plugin -B plugin/build -G Ninja -DCMAKE_BUILD_TYPE=Release \
    -DLLVM_DIR="$LLVM/lib/cmake/llvm" "$@" >/dev/null
  ninja -C plugin/build
}
# A cached build against another (wiped) LLVM path is stale.
if ! grep -qs "LLVM_DIR:PATH=$LLVM/lib/cmake/llvm\$" plugin/build/CMakeCache.txt; then
  rm -rf plugin/build
fi
build -DUA_LINK_LLVM_DYLIB=OFF
if ! loads; then
  echo "plugin does not load into opt; relinking against libLLVM"
  build -DUA_LINK_LLVM_DYLIB=ON
  loads
fi
echo "loads into $LLVM/bin/opt: $PROJ/advisor/$PLUGIN"

log "env"
cat > "$UA_ROOT/env.sh" <<EOF
# source $UA_ROOT/env.sh, then cd \$UA_PROJ/advisor
export LLVM_BIN=$LLVM/bin
export PB=$PB
export UA_PROJ=$PROJ
export PATH=\$LLVM_BIN:\$PATH
EOF
cat "$UA_ROOT/env.sh"
export LLVM_BIN=$LLVM/bin

log "unit tests"
python3 -m unittest discover tests

if [ -n "$KERNEL" ]; then
  OUT=out/$KERNEL
  log "sweep, decide and oracle check: $KERNEL -> $PROJ/advisor/$OUT"
  python3 -m unroll_advisor run --polybench "$PB" --kernel "$KERNEL" -o "$OUT" -e "$OUT/${KERNEL}_mca"
  python3 -m unroll_advisor oracle build "$OUT"
  python3 -m unroll_advisor oracle check "$OUT"
  cat <<EOF

Timing (long: run it in tmux, or under nohup):
  source $UA_ROOT/env.sh && cd \$UA_PROJ/advisor
  python3 -m unroll_advisor oracle time $OUT --rounds 30 --cpu 3
  python3 -m unroll_advisor oracle report $OUT
EOF
fi
