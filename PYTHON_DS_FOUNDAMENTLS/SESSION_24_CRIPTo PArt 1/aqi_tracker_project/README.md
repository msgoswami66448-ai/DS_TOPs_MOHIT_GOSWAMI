# CityAir Tracker – PM2.5 Project

## Files
- `aqi_tracker.ipynb` — all three requested tasks.
- `README.md` — setup and execution instructions.

## Requirements
- Python 3.9+
- Jupyter Notebook / JupyterLab
- requests

Install:
```bash
python -m pip install requests
```

## Run
1. Extract the ZIP.
2. Open `aqi_tracker.ipynb` in Jupyter.
3. Select **Kernel → Restart & Run All**.
4. The notebook creates `aqi_tracker.csv` and `aqi_hourly_raw.json`.

Live Open-Meteo API access and internet connection are required. Missing readings are preserved as JSON null and ignored for summary calculations.
