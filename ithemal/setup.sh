#!/bin/bash
# Fetch Ithemal, its trained models and BHive (submodules, pinned at b3c39a8, 87c2468 and
# 5f1d500), then build the ithemal:skl image.
# Runs on the development machine (the M2: the image is amd64 and runs under emulation).
set -euo pipefail
ROOT=$(cd "$(dirname "$0")/.." && pwd)
TP=$ROOT/third_party
git -C "$ROOT" submodule update --init -q third_party/Ithemal third_party/Ithemal-models third_party/bhive
docker buildx build --platform linux/amd64 --load -t ithemal:skl -f "$ROOT/ithemal/Dockerfile" \
  --build-context src="$TP/Ithemal" "$TP/Ithemal/docker"
printf '4801d8\n' | "$ROOT/ithemal/predict.sh" skl   # expect ~100 (add rax,rbx: 1 cycle/iter)
