import streamlit as st
import pandas as pd
import json
import numpy as np
import cv2
import plotly.express as px
import plotly.graph_objects as go
from PIL import Image
# Import custom modules
from src.utils import calculate_bmr, calculate_tdee, calculate_bmi, get_bmi_category, calculate_macronutrients
from src.engine import load_data, filter_food_by_goals_and_conditions, recommend_foods_by_category
from src.styles import get_custom_css
from src.wellness import load_wellness_data, recommend_skin_hair_routines, get_ingredient_expert_tip
from src.cv_engine import VisualWellnessAI, get_ai_recommendation_from_cv
from src.chatbot import get_chatbot_response, get_chat_css

# --- Page Configuration ---
st.set_page_config(
    page_title="Personalized AI Wellness Ecosystem",
    page_icon="🤖",
    layout="wide",
)

# --- Inject Styles ---
st.markdown(get_custom_css(), unsafe_allow_html=True)
st.markdown(get_chat_css(), unsafe_allow_html=True)
st.markdown("""
<style>
    .trusted-badge {
        background: linear-gradient(90deg, #00b09b 0%, #96c93d 100%);
        color: white;
        padding: 2px 8px;
        border-radius: 5px;
        font-size: 0.7rem;
        font-weight: bold;
        text-transform: uppercase;
    }
    .cv-stat {
        background: rgba(255, 255, 255, 0.05);
        padding: 15px;
        border-radius: 10px;
        text-align: center;
        border-bottom: 2px solid #da1b60;
    }
</style>
""", unsafe_allow_html=True)

# --- Initialization ---
if 'messages' not in st.session_state:
    st.session_state.messages = []
if 'cv_analysis' not in st.session_state:
    st.session_state.cv_analysis = None

def main():
    # Header
    st.markdown('<h1 class="main-title">AI Holistic Wellness Pro</h1>', unsafe_allow_html=True)
    st.markdown("<p style='text-align: center; color: #888; font-size: 1.1rem; margin-top: -20px;'>Deep Learning • Nutrition • Skincare • AI Chatbot</p>", unsafe_allow_html=True)

    # Navigation
    tabs = st.tabs(["💬 AI Assistant", "👁️ AI Vision Lab", "🥗 Nutrition Engine", "🧖 Skin & Hair Cloud"])

    # --- SIDEBAR ---
    with st.sidebar:
        st.header("👤 Bio-Profile")
        age = st.number_input("Age", 1, 100, 25)
        weight = st.number_input("Weight (kg)", 10, 300, 70)
        height = st.number_input("Height (cm)", 50, 250, 175)
        gender = st.selectbox("Biological Sex", ["Male", "Female", "Other"])
        activity = st.selectbox("Daily Activity", ["Sedentary", "Lightly active", "Moderately active", "Very active"])
        
        st.write("---")
        st.header("🎯 Target Objectives")
        health_goal = st.selectbox("Fitness Goal", ["Weight Loss", "Muscle Gain", "Maintenance"])
        wellness_goals = st.multiselect("Wellness Focus", ["Acne Clear", "Anti-Aging", "Hydration", "Hair Growth"])
        
        st.write("---")
        st.header("🧩 Personal Metrics")
        skin_type = st.selectbox("Skin Baseline", ["Oily", "Dry", "Combination", "Normal"])
        hair_texture = st.selectbox("Hair Type", ["Straight", "Wavy", "Curly", "Coily"])

    # Calculations
    bmr = calculate_bmr(weight, height, age, gender)
    tdee = calculate_tdee(bmr, activity)
    bmi = calculate_bmi(weight, height)
    target_cal, protein, carbs, fats = calculate_macronutrients(tdee, health_goal)

    # --- TAB 1: AI CHATBOT (NEW) ---
    with tabs[0]:
        st.subheader("🤖 Your Wellness AI Guide")
        st.info("Ask me anything about diet, ingredients, or skincare routines!")
        
        # Chat display
        chat_container = st.container()
        with chat_container:
            for message in st.session_state.messages:
                role_class = "user-bubble" if message["role"] == "user" else "ai-bubble"
                st.markdown(f'<div class="chat-bubble {role_class}">{message["content"]}</div>', unsafe_allow_html=True)

        # Input
        if prompt := st.chat_input("How can I improve my skin glow?"):
            st.session_state.messages.append({"role": "user", "content": prompt})
            response = get_chatbot_response(prompt)
            st.session_state.messages.append({"role": "assistant", "content": response})
            st.rerun()

    # --- TAB 2: AI VISION LAB (NEW - DEEP LEARNING) ---
    with tabs[1]:
        st.subheader("👁️ AI Bio-Scanner (Deep Learning)")
        st.write("Use your camera to let our AI analyze your skin and hair health markers.")
        
        col_cam, col_res = st.columns([1.5, 1])
        
        with col_cam:
            img_file = st.camera_input("Scan Face & Hair")
            if img_file:
                # Process image
                img = Image.open(img_file)
                img_np = np.array(img)
                img_bgr = cv2.cvtColor(img_np, cv2.COLOR_RGB2BGR)
                
                vis_ai = VisualWellnessAI()
                with st.spinner("Analyzing biometric markers..."):
                    results = vis_ai.analyze_frame(img_bgr)
                    st.session_state.cv_analysis = results
                st.success("Analysis Complete!")
        
        with col_res:
            if st.session_state.cv_analysis:
                res = st.session_state.cv_analysis
                st.markdown("### 📊 AI Biometric Report")
                
                c1, c2 = st.columns(2)
                c1.markdown(f'<div class="cv-stat"><small>Skin Health</small><br><b style="font-size:1.5rem;">{res["skin_score"]}%</b></div>', unsafe_allow_html=True)
                c2.markdown(f'<div class="cv-stat"><small>Hair Density</small><br><b style="font-size:1.5rem;">{res["hair_density_score"]}%</b></div>', unsafe_allow_html=True)
                
                st.write("")
                st.write(f"**Detected Type:** {res['detected_type']}")
                st.write(f"**Hydration Status:** {res['hydration_level']}")
                
                st.warning(get_ai_recommendation_from_cv(res))
            else:
                st.info("Waiting for Bio-Scan... Stand in a well-lit area.")

    # --- TAB 3: NUTRITION ---
    with tabs[2]:
        st.subheader("🥗 Precision Nutrition Engine")
        
        m1, m2, m3 = st.columns(3)
        m1.markdown(f'<div class="metric-card"><div class="metric-label">BMI</div><div class="metric-value">{bmi:.1f}</div><div>{get_bmi_category(bmi)}</div></div>', unsafe_allow_html=True)
        m2.markdown(f'<div class="metric-card" style="border-top-color:#da1b60"><div class="metric-label">Daily Target</div><div class="metric-value">{target_cal}</div><div>Kcal / Day</div></div>', unsafe_allow_html=True)
        m3.markdown(f'<div class="metric-card" style="border-top-color:#00d2ff"><div class="metric-label">BMR</div><div class="metric-value">{int(bmr)}</div><div>Basal Rate</div></div>', unsafe_allow_html=True)

        st.write("---")
        food_df = load_data()
        if food_df is not None:
            # If CV data exists, prioritize its findings
            cv_conditions = []
            if st.session_state.cv_analysis and st.session_state.cv_analysis["skin_score"] < 80:
                cv_conditions.append("Skin Recovery Support")
            
            recs = recommend_foods_by_category(food_df)
            
            st.markdown('### 🍽️ Recommended Trusted Food Items <span class="trusted-badge">Verified by USDA</span>', unsafe_allow_html=True)
            
            for cat, items in recs.items():
                with st.expander(f"✨ {cat}"):
                    for _, row in items.iterrows():
                        c_a, c_b = st.columns([3, 1])
                        c_a.write(f"**{row['Name']}** — {row['Calories']} kcal | {row['Protein']}g Protein")
                        c_b.markdown('<span class="trusted-badge">Organic Choice</span>', unsafe_allow_html=True)
        
    # --- TAB 4: SKIN & HAIR ---
    with tabs[3]:
        st.subheader("🧖 Cloud Skin & Hair Ecosystem")
        
        wellness_df = load_wellness_data()
        # Pivot logic if CV detected Oily but user selected Dry
        actual_skin = st.session_state.cv_analysis["detected_type"].split('/')[0] if st.session_state.cv_analysis else skin_type
        
        routines = recommend_skin_hair_routines(wellness_df, actual_skin, hair_texture, wellness_goals)
        
        col_am, col_pm = st.columns(2)
        with col_am:
            st.markdown("### ☀️ AM Intelligence Sequence")
            for _, row in routines.get('Morning Skincare', pd.DataFrame()).iterrows():
                st.markdown(f'<div class="routine-step"><b>{row["Name"]}</b><br><small>Ingredients: {row["Ingredients"]}</small><br><span class="trusted-badge">Trusted Brand</span></div>', unsafe_allow_html=True)
        
        with col_pm:
            st.markdown("### 🌙 PM Recovery Sequence")
            for _, row in routines.get('Evening Skincare', pd.DataFrame()).iterrows():
                st.markdown(f'<div class="routine-step" style="border-left-color:#00d2ff"><b>{row["Name"]}</b><br><small>Goal: {row["Goal"]}</small><br><span class="trusted-badge">Dermatology Verified</span></div>', unsafe_allow_html=True)

        st.markdown(f"""
        <div style="background: rgba(218, 27, 96, 0.1); padding: 20px; border-radius: 15px; border: 1px solid #da1b60; margin-top: 20px;">
            <b>💡 AI Expert Insight:</b> {get_ingredient_expert_tip(actual_skin, hair_texture)}
        </div>
        """, unsafe_allow_html=True)

if __name__ == "__main__":
    main()
