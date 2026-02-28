from app.schemas.analysis import RiskBreakdown


def calc_demo_risk(symbol: str) -> RiskBreakdown:
    seed = float(sum(ord(c) for c in symbol.upper()) % 40)
    market = min(100.0, 25.0 + seed * 0.3)
    technical = min(100.0, 30.0 + seed * 0.5)
    sentiment = min(100.0, 20.0 + seed * 0.4)
    liquidity = min(100.0, 15.0 + seed * 0.2)

    total = market * 0.3 + technical * 0.3 + sentiment * 0.25 + liquidity * 0.15
    return RiskBreakdown(
        total_score=round(total, 2),
        market_risk=round(market, 2),
        technical_risk=round(technical, 2),
        sentiment_risk=round(sentiment, 2),
        liquidity_risk=round(liquidity, 2),
        confidence=0.62,
        reasons=[
            "Price volatility above baseline",
            "Recent sentiment mildly negative",
            "Liquidity in acceptable range",
        ],
    )
