import datetime as dt

import requests
import streamlit as st


st.set_page_config(page_title="Quantification", layout="wide")
st.title("Quantification MVP")

api_base = st.sidebar.text_input("API Base URL", "http://127.0.0.1:8000/api/v1")
symbol = st.sidebar.text_input("Stock Symbol", "AAPL")
trade_date = st.sidebar.date_input("Trade Date", dt.date.today())

if st.sidebar.button("Run Analysis"):
    try:
        response = requests.get(
            f"{api_base}/analysis/stock",
            params={"symbol": symbol, "trade_date": trade_date.isoformat()},
            timeout=10,
        )
        response.raise_for_status()
        data = response.json()
    except Exception as exc:
        st.error(f"Request failed: {exc}")
    else:
        left, right = st.columns(2)
        with left:
            st.subheader("Core Signals")
            st.metric("Trend", data["trend"])
            st.metric("Support", data["support"])
            st.metric("Resistance", data["resistance"])
            st.metric("Signal", data["signal"])
        with right:
            st.subheader("Risk")
            risk = data["risk"]
            st.metric("Total Risk Score", risk["total_score"])
            st.progress(min(max(risk["total_score"] / 100, 0.0), 1.0))
            st.write(
                {
                    "market_risk": risk["market_risk"],
                    "technical_risk": risk["technical_risk"],
                    "sentiment_risk": risk["sentiment_risk"],
                    "liquidity_risk": risk["liquidity_risk"],
                    "confidence": risk["confidence"],
                }
            )
            st.caption("Reasons")
            for reason in risk["reasons"]:
                st.write(f"- {reason}")
