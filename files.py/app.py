import streamlit as st

st.set_page_config(
    page_title="TrustLens AI",
    page_icon="🛡️",
    layout="wide"
)

st.title("🛡️ TrustLens AI")
st.subheader("AI Powered Scam Detection System")

st.write("""
Welcome to TrustLens AI.

Detect scam SMS, phishing emails, fake messages and suspicious links using Artificial Intelligence.
""")

st.markdown("---")

st.header("✨ Features")

col1, col2, col3 = st.columns(3)

with col1:
    st.success("📩 SMS Analysis")

with col2:
    st.info("🔗 Link Checker")

with col3:
    st.warning("🛡️ Trust Score")

st.markdown("---")

st.text_area("Paste your message here")

if st.button("Analyze"):
    st.success("AI Analysis Started...")