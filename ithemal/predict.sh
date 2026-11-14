#!/bin/bash
# Ithemal throughput prediction: newline-separated block hex on stdin, "hex,prediction" on stdout.
# Predictions are in BHive units (cycles per 100 iterations); failed blocks print "hex,fail".
# Usage: ithemal/predict.sh [skl|hsw|ivb] < blocks.hex
set -euo pipefail
ROOT=$(cd "$(dirname "$0")/.." && pwd)
UARCH=${1:-skl}
PARALLEL=${PARALLEL:-4}
MODELS=$ROOT/third_party/Ithemal-models/bhive
# docker run -v creates a missing source as an empty directory, and predict.py
# then dies in its workers while still exiting 0, so check for the weights here.
[ -f "$MODELS/$UARCH.dump" ] || { echo "missing $MODELS/$UARCH.dump; run ithemal/setup.sh" >&2; exit 1; }
docker run --rm -i --platform linux/amd64 -v "$MODELS:/models:ro" ithemal:skl \
  python learning/pytorch/ithemal/predict.py --model /models/$UARCH.dump --model-data /models/$UARCH.mdl \
  --raw-stdin --parallel "$PARALLEL"
