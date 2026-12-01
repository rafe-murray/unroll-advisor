#!/bin/bash
# Fetch uiCA at the pinned commit, build its XED Python module and its instruction
# tables. Runs natively on the development machine (the M2) and on the UBC servers.
set -euo pipefail
ROOT=$(cd "$(dirname "$0")/.." && pwd)
TP=$ROOT/third_party; mkdir -p "$TP"
U=$TP/uiCA
[ -d "$U" ] || git clone -q https://github.com/andreas-abel/uiCA.git "$U"
git -C "$U" checkout -q 6ebeeab
if ! ls "$U"/xed.*.so >/dev/null 2>&1; then
  git -C "$U" submodule update --init -q
  # The system cc: on the Mac, a Homebrew $CC cannot find the SDK that python3 was built with.
  (cd "$U/XED-to-XML" && CC=cc python3 ./mfile.py --opt=2 --no-encoder pymodule && cp xed.*.so ..)
fi
# uops.info publishes instructions.xml unversioned, so record which one was used.
if [ ! -f "$U/instrData/CLX_data.py" ]; then
  curl -fsSL -o "$U/instructions.xml" https://www.uops.info/instructions.xml
  echo "$(shasum -a 256 < "$U/instructions.xml" | cut -d" " -f1)  instructions.xml $(date -u +%F)" | tee "$ROOT/uica/instructions.xml.sha256"
  (cd "$U" && python3 ./convertXML.py instructions.xml)
  rm "$U/instructions.xml"
fi
# Expect 1.00 (add rax,rbx: 1 cycle/iter).
printf '\x48\x01\xd8' > "$U/smoke.bin"
python3 "$U/uiCA.py" "$U/smoke.bin" -raw -arch CLX -TPonly
