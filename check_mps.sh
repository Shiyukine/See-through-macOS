#!/usr/bin/env bash
# Checks that PyTorch can use the Apple GPU, including bf16 (the pipeline runs in bf16).
set -euo pipefail
cd "$(dirname "$0")"
source .venv/bin/activate
python - <<'PY'
import torch
print("torch", torch.__version__)
print("mps built:", torch.backends.mps.is_built(), "| mps available:", torch.backends.mps.is_available())
assert torch.backends.mps.is_available(), "Apple GPU backend not available"
for dt in (torch.float32, torch.float16, torch.bfloat16):
    try:
        a = torch.randn(512, 512, device="mps", dtype=dt)
        (a @ a).sum().item()
        print(dt, "OK")
    except Exception as e:
        print(dt, "FAILED:", e)
PY
