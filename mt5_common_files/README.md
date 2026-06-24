# mt5_common_files

On macOS, place exported MT5/DataCollector_RL CSV files here when you want the dashboard's Data Tools import dropdown to find them.

Generated files such as `*.csv` and `*.params.json` are ignored by git.

You can also point the dashboard to another folder:

```bash
export MT5_COMMON_FILES="/path/to/common/files"
./run_rl_app.sh
```
