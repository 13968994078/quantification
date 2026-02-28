from datetime import date

from fastapi import APIRouter, Query

from app.schemas.analysis import AnalysisResponse
from app.services.indicators import build_demo_levels
from app.services.risk import calc_demo_risk


router = APIRouter()


@router.get("/stock", response_model=AnalysisResponse)
def get_stock_analysis(
    symbol: str = Query(..., description="Stock symbol"),
    trade_date: date | None = Query(default=None),
) -> AnalysisResponse:
    levels = build_demo_levels(symbol=symbol)
    risk = calc_demo_risk(symbol=symbol)
    return AnalysisResponse(
        symbol=symbol.upper(),
        trade_date=trade_date or date.today(),
        trend=levels["trend"],
        support=levels["support"],
        resistance=levels["resistance"],
        signal=levels["signal"],
        risk=risk,
    )
