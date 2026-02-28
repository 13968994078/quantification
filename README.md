# Quantification MVP (Scheme A + MySQL)

This is a starter scaffold for a quant analysis platform focused on:

- Trend analysis per stock
- Support/resistance levels
- Buy/sell signal suggestions
- News and sector sentiment inputs
- Explainable risk score
- UI dashboard

## Stack

- Backend: FastAPI
- Quant/Indicators: pandas + pandas-ta
- Database: MySQL 8.x
- Cache/queue helper: Redis
- UI: Streamlit

## Python Version

- Use Python `3.13` (project pinned via `.python-version`).
- Python 3.14 may trigger source builds for some deps (for example `pydantic-core`) and fail.

## Project Layout

- `backend/` API service and core logic
- `ui/` Streamlit dashboard
- `sql/` MySQL DDL
- `docs/` architecture and module notes
- `docker-compose.yml` local infra (MySQL + Redis)

## Quick Start

1. Start infra:

```powershell
docker compose up -d
```

2. Create schema:

```powershell
mysql -h 127.0.0.1 -P 3306 -u root -p quantification < sql/mysql_schema.sql
```

3. Configure env:

```powershell
Copy-Item .env.example .env
```

4. Run backend:

```powershell
py -3.13 -m venv .venv
.\.venv\Scripts\activate
python -m pip install -U pip setuptools wheel
pip install -r backend/requirements.txt
uvicorn app.main:app --reload --app-dir backend
```

5. Run UI:

```powershell
pip install -r ui/requirements.txt
streamlit run ui/streamlit_app.py
```

## Next Build Targets

1. Add market data ingestion jobs
2. Add news ingestion + sentiment model
3. Add backtest module and strategy registry
4. Add auth + multi-user watchlists
