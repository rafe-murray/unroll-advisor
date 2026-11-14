#!/bin/bash
# Fetch Ithemal, its trained models and BHive at pinned commits, then build the ithemal:skl image.
# Runs on the development machine (the M2: the image is amd64 and runs under emulation).
set -euo pipefail
ROOT=$(cd "$(dirname "$0")/.." && pwd)
TP=$ROOT/third_party; mkdir -p "$TP"
fetch() {  # name url commit
  [ -d "$TP/$1" ] || git clone -q "$2" "$TP/$1"
  git -C "$TP/$1" checkout -q "$3"
}
fetch Ithemal        https://github.com/ithemal/Ithemal.git        b3c39a8
fetch Ithemal-models https://github.com/ithemal/Ithemal-models.git 87c2468
fetch bhive          https://github.com/ithemal/bhive.git          5f1d500
docker buildx build --platform linux/amd64 --load -t ithemal:skl -f "$ROOT/ithemal/Dockerfile" \
  --build-context src="$TP/Ithemal" "$TP/Ithemal/docker"
printf '4801d8\n' | "$ROOT/ithemal/predict.sh" skl   # expect ~100 (add rax,rbx: 1 cycle/iter)
