#!/usr/bin/env bash
set -euo pipefail

python3 -m venv .venv

if [[ -f ".venv/bin/activate" ]]; then
  # shellcheck disable=SC1091
  source .venv/bin/activate
fi

python -m pip install --upgrade pip wheel

python -m pip install torch torchvision --index-url https://download.pytorch.org/whl/cpu
python -m pip install -r requirements.txt

echo "SAM2 environment setup complete. Activate with: source .venv/bin/activate"
