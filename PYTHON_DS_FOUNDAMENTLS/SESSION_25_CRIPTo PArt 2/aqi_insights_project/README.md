# AQI Insights and Hourly History Project

## Included files
- `aqi_insights.ipynb` — Tasks 1 and 2: volatility, below-mean cities, threshold counts and ranking.
- `aqi_hourly_job.py` — Tasks 3 and 4: hourly history collection, retries and error logging.
- `aqi_errors.log` — illustrative sample log entries; running the script recreates the log with actual failure details.
- `README.md` — setup and run instructions.

## Requirements
- Python 3.9+
- Jupyter Notebook / JupyterLab
- `requests`

Install:
```bash
python -m pip install requests
```

## Notebook
Place the previous session's `aqi_hourly_raw.json` and `aqi_tracker.csv` beside the notebook, then run **Kernel → Restart & Run All**. If either file is missing, the notebook fetches a compatible five-city fallback dataset as allowed by the task.

Notebook outputs:
- `aqi_insights.json`
- `aqi_ranking.csv`

## Hourly job
Run:
```bash
python aqi_hourly_job.py
```

The script uses test settings `INTERVAL_SECONDS = 20` and `ROUNDS = 3`, and appends 30 data rows (10 cities × 3 rounds) to `aqi_history.csv` if all city calls succeed. It tests an invalid variable (expected HTTP 400) and an unreachable host, logging failures with timestamps to `aqi_errors.log`.

For hourly production polling, change `INTERVAL_SECONDS` to `3600`. The script uses live Open-Meteo requests; network failures can prevent some readings from being populated, but each city still receives a history row with a blank reading when a fetch fails.
