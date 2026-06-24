#!/usr/bin/env bash
set -euo pipefail

cd "$(dirname "$0")"

PYTHON_BIN="${PYTHON_BIN:-python3}"
VENV_PY=".venv/bin/python"

if [ ! -x "$VENV_PY" ]; then
  echo "[setup] .venv not found. Creating virtual environment..."
  "$PYTHON_BIN" -m venv .venv
fi

if [ ! -x "$VENV_PY" ]; then
  echo "[error] Cannot find or create .venv/bin/python"
  echo "Please install Python 3.10+ and try again."
  exit 1
fi

echo "[setup] Upgrading pip..."
"$VENV_PY" -m pip install --upgrade pip

if [ -f "requirements.txt" ]; then
  echo "[setup] Installing requirements..."
  "$VENV_PY" -m pip install -r requirements.txt
fi

if [ ! -f "rl_app.py" ]; then
  echo "[error] rl_app.py not found in this folder:"
  pwd
  exit 1
fi

export PYTHONIOENCODING=utf-8

if [ ! -d "mt5_common_files" ]; then
  mkdir -p "mt5_common_files"
fi

echo "[run] Starting Metafxclub RL Studio (macOS mode)..."
"$VENV_PY" rl_app.py
