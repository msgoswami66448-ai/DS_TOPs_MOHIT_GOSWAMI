# Advanced API Practice

## Files
- `api_advanced.ipynb` — Tasks 1–3: requests Session/cookies, authentication report, asyncio timing.
- `fake_oauth.py` — Task 4: local simulated OAuth token endpoint and automatic refresh.
- `README.md` — setup and run instructions.

## Requirements
- Python 3.9+
- Jupyter Notebook / JupyterLab
- `requests` for Tasks 1 and 2 only

Install:
```bash
python -m pip install requests
```

## Run the notebook
1. Open `api_advanced.ipynb` in Jupyter.
2. Run cells from top to bottom.
3. In the async cell, `await main()` is used directly, as required for Jupyter.

## Run the OAuth simulation
In a terminal opened in this folder:
```bash
python fake_oauth.py
```

The script uses only Python's standard library. It does not contact a real OAuth provider. It creates/overwrites `oauth_flow.log` on each run and checks that exactly two token request lines were recorded.
