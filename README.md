# Meta RL Trading Project for macOS

macOS-focused version of Metafxclub RL Studio.

This fork is designed for:

- opening the CustomTkinter dashboard on macOS
- importing or selecting existing CSV datasets
- PPO training from CSV
- backtesting
- walk-forward validation
- regime analysis
- reading the dashboard guide docs
- preparing ONNX/MT5 export packages

Full native MT5 data collection, MT5 Strategy Tester execution, and live trading are still best handled on Windows. On Mac, export the CSV from MT5 elsewhere first, then bring the CSV into this project.

## Quick Install On Mac

```bash
git clone https://github.com/omesbooks/meta_rl_project_mac.git
cd meta_rl_project_mac
chmod +x run_rl_app.sh
./run_rl_app.sh
```

`run_rl_app.sh` will:

- create `.venv`
- install `requirements.txt`
- create local `mt5_common_files/`
- launch `rl_app.py`

If the environment already exists:

```bash
source .venv/bin/activate
python rl_app.py
```

## Using With Codex

After cloning the repo, open the project folder in Codex and ask:

```text
อ่าน AGENTS.md แล้วเช็ค setup จากนั้นรัน ./run_rl_app.sh ให้หน่อย
```

Codex should use `.venv/bin/python` for Python commands.

## Data Workflow On Mac

Because native MT5 integration is limited on macOS:

1. Export CSV from MT5/DataCollector_RL on a Windows machine or VM.
2. Copy the CSV to this Mac project.
3. Either place it in the project root or in:

```text
mt5_common_files/
```

4. Open the dashboard with `./run_rl_app.sh`.
5. Use `Data Tools` to import/select the CSV.
6. Train, backtest, and validate from the CSV.

You can also point the dashboard to another collector folder:

```bash
export MT5_COMMON_FILES="/path/to/your/common/files"
./run_rl_app.sh
```

## What Is Not Included

The repo intentionally does not include:

- datasets (`*.csv`)
- trained models (`*.zip`)
- normalization files (`*_norm.csv`)
- `.params.json` sidecars
- API keys
- backtest/log/chart artifacts

Each user should generate these locally.

## Current Guide Docs

Start here:

```text
docs/metafxclub studio guide/00_reading_order.md
docs/metafxclub studio guide/03_dashboard_user_flow_guide.html
docs/metafxclub studio guide/15_data_prep_import_detail.html
```

Background/reference explainers:

```text
docs/explainers/
```

## Core Commands

Train:

```bash
.venv/bin/python rl_train.py your_data.csv --steps 200000 --window 10 --name rl_v1
```

Backtest:

```bash
.venv/bin/python backtest_live.py rl_v1 your_data.csv --conf 0.85 --window 10 --mode pure_agent
```

Walk-forward:

```bash
.venv/bin/python rl_walkforward.py your_data.csv --windows 5 --steps 50000
```

Export ONNX package:

```bash
.venv/bin/python export_to_onnx.py rl_v1 --name rl_v1_deploy
```

Copy the generated MT5 files to a Windows MT5 terminal for compile/tester use.

## Mac Notes

- Python 3.10+ is recommended.
- If `tkinter` is missing, install a Python build that includes Tk, such as the official Python.org macOS installer.
- `MetaTrader5` Python API is not installed by default in this Mac fork.
- `legacy/` keeps old PyCaret/MQL files for reference, but the active RL workflow is `rl_app.py`, `rl_train.py`, `backtest_live.py`, `rl_walkforward.py`, and `export_to_onnx.py`.

## Safety

This is research software. Training success does not mean the model is tradable.

Always validate with out-of-sample backtest, walk-forward testing, drawdown review, and MT5 Strategy Tester before any deployment.
