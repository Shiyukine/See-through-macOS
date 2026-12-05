#!/usr/bin/env bash
# Usage:  bash run_test.sh [path/to/image] [extra options for inference_psd.py]
# No argument = the sample image shipped with See-through (good first test).
# Output ends up in see-through/workspace/layerdiff_output/<image name>/ (layers + a .psd)
set -euo pipefail
cd "$(dirname "$0")"
ROOT="$(pwd)"
source .venv/bin/activate

if [ $# -ge 1 ]; then
  IMG="$(cd "$(dirname "$1")" && pwd)/$(basename "$1")"
  shift
else
  IMG="$ROOT/see-through/common/assets/test_image.png"
fi

# Let PyTorch fall back to CPU for any operation the Apple GPU backend does not implement.
export PYTORCH_ENABLE_MPS_FALLBACK=1

cd see-through
python inference/scripts/inference_psd.py --srcp "$IMG" --save_to_psd "$@"
