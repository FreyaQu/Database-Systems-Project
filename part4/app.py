# app.py
import streamlit as st
from sqlalchemy.orm import sessionmaker
import pandas as pd
from datetime import datetime
from models import get_db_connection, PatientHealthSurvey, Customer
from ml_engine import DiseaseRiskPredictor

# Configure the page
st.set_page_config(page_title="Insurance Risk Underwriting System", layout="wide")
st.title("Intelligent Insurance Underwriting System")
st.markdown("Part 4 End-to-End Solution: Integration of OLTP Database & Machine Learning")

# Initialize the DB engine and ML model
@st.cache_resource
def init_resources():
    dummy_session, engine = get_db_connection()
    dummy_session.close()
    
    predictor = DiseaseRiskPredictor(engine)
    predictor.train() # Train the model
    return engine, predictor

try:
    engine, predictor = init_resources()
    
    Session = sessionmaker(bind=engine)
    session = Session()
    
    st.success("System Connected to Azure SQL Database & ML Model Loaded.")
except Exception as e:
    st.error(f"Connection Error: {e}")
    st.stop()

# ================= Side Bar: Input the Information =================
st.sidebar.header("Customer Health Assessment")

# 1. Select the customer
# To show it more convenient, we input the Cutomer ID manually, or you can also read from the DB
customer_id = st.sidebar.number_input("Customer ID", min_value=1, value=101)

# Get the customer basic information (Age, Gender) to predict
customer = session.query(Customer).filter(Customer.CustomerID == customer_id).first()
if customer:
    # Calculate the age
    today = datetime.now().date()
    age = today.year - customer.CustDOB.year - ((today.month, today.day) < (customer.CustDOB.month, customer.CustDOB.day))
    gender = customer.Gender
    st.sidebar.info(f"Selected: {customer.CustFirstName} {customer.CustLastName} (Age: {age}, Gender: {gender})")
else:
    st.sidebar.warning("Customer ID not found. Using default demographics.")
    age = 30
    gender = 'M'

# 2. Input the healthy suvey data
with st.sidebar.form("survey_form"):
    smoking = st.selectbox("Smoking Status", ['Never', 'Former', 'Current'])
    alcohol = st.selectbox("Alcohol Consumption", ['None', 'Low', 'Moderate', 'High'])
    diet = st.selectbox("Diet Quality", ['Poor', 'Average', 'Excellent'])
    exercise = st.slider("Exercise Frequency (times/week)", 0.0, 7.0, 3.0)
    stress = st.selectbox("Stress Level", ['Low', 'Moderate', 'High'])
    sleep = st.slider("Sleep Hours (per night)", 4.0, 10.0, 7.0)
    
    submitted = st.form_submit_button("Submit & Assess Risk")

# ================= Main Page: Show the Result =================

col1, col2 = st.columns([2, 1])

with col1:
    st.subheader("Real-time Data Pipeline")
    if submitted:
        # 1. Save data to the database
        new_survey = PatientHealthSurvey(
            CustomerID=customer_id,
            SurveyDate=datetime.now(),
            SmokingStatus=smoking,
            AlcoholConsumption=alcohol,
            DietQuality=diet,
            ExerciseFrequency=exercise,
            StressLevel=stress,
            SleepHours=sleep
        )
        session.add(new_survey)
        session.commit()
        st.success(f"Survey data saved to Azure SQL Database (SurveyID: {new_survey.SurveyID})")
        
        # 2. Using ML model to predict
        prediction, prob = predictor.predict(age, gender, smoking, alcohol, diet, exercise, stress, sleep)
        
        # 3. Show the redult
        st.divider()
        st.subheader("Risk Assessment Result")
        
        if prediction == 1:
            st.error(f"HIGH RISK DETECTED")
            st.metric("Chronic Disease Probability", f"{prob*100:.2f}%")
            st.markdown("**Recommendation:** Require detailed medical examination before policy approval.")
        else:
            st.success(f"LOW RISK")
            st.metric("Chronic Disease Probability", f"{prob*100:.2f}%")
            st.markdown("**Recommendation:** Approve for standard insurance policy.")
            
    else:
        st.info("Please fill out the survey form in the sidebar to generate a risk assessment.")

with col2:
    st.subheader("Model Insights")
    # Show Feature Importance
    if predictor.model:
        importances = predictor.model.feature_importances_
        features = ['Age', 'Gender', 'Smoking', 'Alcohol', 'Diet', 'Exercise', 'Stress', 'Sleep']
        df_imp = pd.DataFrame({'Feature': features, 'Importance': importances}).sort_values(by='Importance', ascending=True)
        
        st.bar_chart(df_imp.set_index('Feature'))
        st.caption("Feature Importance Chart: Shows which factors drive the risk decision.")