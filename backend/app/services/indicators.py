def build_demo_levels(symbol: str) -> dict:
    # Placeholder logic; replace with real indicator pipeline from DB bars.
    base = float(sum(ord(c) for c in symbol.upper()) % 100) + 10.0
    support = round(base * 0.95, 2)
    resistance = round(base * 1.05, 2)
    trend = "UP" if int(base) % 2 == 0 else "DOWN"
    signal = "BUY" if trend == "UP" else "HOLD"
    return {
        "trend": trend,
        "support": support,
        "resistance": resistance,
        "signal": signal,
    }
