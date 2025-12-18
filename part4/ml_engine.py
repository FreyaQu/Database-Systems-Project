# ml_engine.py
import pandas as pd
from datetime import datetime
from sklearn.ensemble import RandomForestClassifier
from sqlalchemy import text

class DiseaseRiskPredictor:
    def __init__(self, db_engine):
        self.engine = db_engine
        self.model = None
        # Define mapping dictionary
        self.mappings = {
            'Gender': {'F': 0, 'M': 1},
            'SmokingStatus': {'Never': 0, 'Former': 1, 'Current': 2},
            'AlcoholConsumption': {'None': 0, 'Low': 1, 'Moderate': 2, 'High': 3},
            'DietQuality': {'Poor': 0, 'Average': 1, 'Excellent': 2},
            'StressLevel': {'Low': 0, 'Moderate': 1, 'High': 2}
        }

    def fetch_training_data(self):
        """Extract latest data from SQL database"""
        query_cust = "SELECT CustomerID, CustDOB, Gender FROM Customer"
        query_survey = "SELECT CustomerID, SmokingStatus, AlcoholConsumption, DietQuality, ExerciseFrequency, StressLevel, SleepHours FROM PatientHealthSurvey"
        query_disease = "SELECT CustomerID FROM ChronicDiseaseRecord"
        
        with self.engine.connect() as conn:
            df_cust = pd.read_sql(text(query_cust), conn)
            df_survey = pd.read_sql(text(query_survey), conn)
            df_disease = pd.read_sql(text(query_disease), conn)
            
        return df_cust, df_survey, df_disease

    def preprocess(self, df_cust, df_survey, df_disease):
        """Feature engineering"""
        # 1. Merge Customer & Survey
        df_merged = pd.merge(df_cust, df_survey, on='CustomerID', how='inner')
        
        # 2. Create Target Label (HasDisease)
        diseased_ids = set(df_disease['CustomerID'].unique())
        df_merged['HasDisease'] = df_merged['CustomerID'].apply(lambda x: 1 if x in diseased_ids else 0)
        
        # 3. Calculate Age
        current_date = datetime.now()
        df_merged['CustDOB'] = pd.to_datetime(df_merged['CustDOB'])
        df_merged['Age'] = df_merged['CustDOB'].apply(
            lambda x: current_date.year - x.year - ((current_date.month, current_date.day) < (x.month, x.day))
        )
        
        # 4. Encoding
        df_merged['Gender_Code'] = df_merged['Gender'].map(self.mappings['Gender']).fillna(0)
        df_merged['Smoking_Code'] = df_merged['SmokingStatus'].map(self.mappings['SmokingStatus']).fillna(0)
        df_merged['Alcohol_Code'] = df_merged['AlcoholConsumption'].map(self.mappings['AlcoholConsumption']).fillna(0)
        df_merged['Diet_Code'] = df_merged['DietQuality'].map(self.mappings['DietQuality']).fillna(1)
        df_merged['Stress_Code'] = df_merged['StressLevel'].map(self.mappings['StressLevel']).fillna(1)
        
        return df_merged

    def train(self):
        """Train the model"""
        print("Starting Model Retraining...")
        df_cust, df_survey, df_disease = self.fetch_training_data()
        df_processed = self.preprocess(df_cust, df_survey, df_disease)
        
        feature_cols = ['Age', 'Gender_Code', 'Smoking_Code', 'Alcohol_Code', 'Diet_Code', 'ExerciseFrequency', 'Stress_Code', 'SleepHours']
        X = df_processed[feature_cols]
        y = df_processed['HasDisease']
        
        # Use Class Weight 'balanced' to handle unbalance data
        self.model = RandomForestClassifier(n_estimators=100, random_state=42, class_weight='balanced')
        self.model.fit(X, y)
        print("Model Training Completed.")
        return self.model

    def predict(self, age, gender, smoking, alcohol, diet, exercise, stress, sleep):
        """Predict the data"""
        if self.model is None:
            self.train()
            
        # Establish the input vetor
        input_vector = pd.DataFrame([{
            'Age': age,
            'Gender_Code': self.mappings['Gender'].get(gender, 0),
            'Smoking_Code': self.mappings['SmokingStatus'].get(smoking, 0),
            'Alcohol_Code': self.mappings['AlcoholConsumption'].get(alcohol, 0),
            'Diet_Code': self.mappings['DietQuality'].get(diet, 1),
            'ExerciseFrequency': exercise,
            'Stress_Code': self.mappings['StressLevel'].get(stress, 1),
            'SleepHours': sleep
        }])
        
        probability = self.model.predict_proba(input_vector)[0][1] # Get the diseaase probability
        prediction = self.model.predict(input_vector)[0]
        
        return prediction, probability