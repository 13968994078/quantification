# Architecture (MVP)

## Module Flow

1. Data ingestion writes market/news/sector data to MySQL
2. Indicator service computes technical factors per stock per day
3. Signal service generates buy/sell candidate points
4. Risk service outputs score and reason breakdown
5. FastAPI exposes query endpoints
6. Streamlit presents charts, levels, signals, and risk details

## Service Boundaries

- `backend/app/services/indicators.py`: technical indicators and structure levels
- `backend/app/services/risk.py`: weighted explainable risk score
- `backend/app/api/v1/endpoints/analysis.py`: API aggregation for UI

## Risk Score (0-100)

- Market regime risk: 30%
- Stock technical risk: 30%
- News sentiment risk: 25%
- Liquidity risk: 15%

The API returns both `total_score` and component scores for explainability.
