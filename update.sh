#!/usr/bin/env bash
# One-time setup of See-through on macOS (Apple Silicon). Run from Terminal:
#   cd <this folder> && bash setup_mac.sh
set -euo pipefail
cd "$(dirname "$0")"

if ! command -v uv >/dev/null 2>&1; then
  echo "uv is not installed. Install it with:  brew install uv"
  exit 1
fi

source .venv/bin/activate

# Normal macOS PyTorch build (includes the Apple GPU / MPS backend). Not the CUDA build the README pins.
uv pip install torch torchvision torchaudio

if ! command -v git >/dev/null 2>&1; then
  echo "git is not installed. Install it with:  xcode-select --install"
  exit 1
fi

git fetch --all

cd see-through
git reset --hard HEAD
cd ..

git submodule update --init --recursive

cd see-through
uv pip install -r requirements.txt

git apply ../mac_mps.patch

echo
echo "Update finished. Now run:  bash run_test.sh [path/to/image.png]"
