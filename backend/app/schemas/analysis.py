from datetime import date

from pydantic import BaseModel, Field


class RiskBreakdown(BaseModel):
    total_score: float = Field(..., ge=0, le=100)
    market_risk: float = Field(..., ge=0, le=100)
    technical_risk: float = Field(..., ge=0, le=100)
    sentiment_risk: float = Field(..., ge=0, le=100)
    liquidity_risk: float = Field(..., ge=0, le=100)
    confidence: float = Field(..., ge=0, le=1)
    reasons: list[str] = Field(default_factory=list)


class AnalysisResponse(BaseModel):
    symbol: str
    trade_date: date
    trend: str
    support: float
    resistance: float
    signal: str
    risk: RiskBreakdown
