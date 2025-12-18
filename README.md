# Database Systems Project

**Team:** Fangyu Qu (fq2069), Chloe He (ch4087)  
**Term:** Fall 2025

---

## 1) Project Overview

This project builds an Enterprise Data Architecture (EDA) for an insurance domain, extends the schema to support health/lifestyle risk analytics, and delivers an *nd-to-end workflow application that integrates an Azure SQL OLTP/ODS database with machine learning for operational underwriting decision support.

The application:
- Collects lifestyle survey inputs for a selected customer
- Writes a new survey row into the OLTP database
- Runs a trained ML model to predict chronic disease risk probability (HasDisease)
- Displays a risk tier + recommendation + model explainability (feature importance)

---

## 2) Repository Structure

```
.
├── part1/
│   ├── qu_he_p1_fa25_report.docx
│   └── qu_he_p1_fa25_er_model.pdf # ER diagrams / EDA artifacts
├── part2/
│   ├── qu_he_p2_fa25_report.docx
│   └── qu_he_p2_fa25_schema.sql   # full logical schema DDL
├── part3/
│   ├── qu_he_p3_fa25_report.docx
│   ├── qu_he_p3_fa25_db.sql
│   └── qu_he_p3_fa25_machine_learning.ipynb
├── part4/
│   ├── qu_he_final-project_fa25_report.docx
│   ├── app.py                     # Streamlit workflow portal UI
│   ├── models.py                  # SQLAlchemy ORM + DB connection
│   └── ml_engine.py               # training + inference module
└── README.md
```

---

## 3) Design Highlights

### Part I — EDA / ER Model
- ER model decomposed into logical domains (e.g., Customer, Account, Associate, Product/Contract, Payments/Claims).
- Business-case verification demonstrates that the model supports the required relationship patterns and constraints.

### Part II — Schema Optimization + Unstructured Collection
- Introduced surrogate keys for high-fanout tables and bridge tables for many-to-many relationships.
- Added health/lifestyle extension tables:
  - `PatientHealthSurvey`
  - `ChronicDiseaseRecord`
  - `Disease_Claim` (bridge)
- Deployed to Azure SQL Database.

### Part III — Machine Learning Model
- Built a chronic disease risk predictor using:
  - Features: Age, Gender, SmokingStatus, AlcoholConsumption, DietQuality, ExerciseFrequency, StressLevel, SleepHours
  - Label: `HasDisease` derived from presence in `ChronicDiseaseRecord`
- Trained a `RandomForestClassifier` with class imbalance handling (`class_weight='balanced'`).

### Part IV — End-to-End Integration (Workflow Portal)
- Implemented a Streamlit underwriting portal:
  - OLTP write: inserts a new `PatientHealthSurvey` row
  - Analytics: calls the ML engine to score the customer in real time
  - Transparency: displays feature importance
- Retraining support:
  - Model retrains at portal initialization

---

## 4) Requirements

### 4.1 Python
- Python **3.9+** recommended.

### 4.2 SQL Server ODBC Driver
- Install **ODBC Driver 18 for SQL Server** (required by pyodbc + SQLAlchemy connection).

### 4.3 Python dependencies
Create (or update) `requirements.txt` to include at least:
- streamlit
- sqlalchemy
- pyodbc
- pandas
- numpy
- scikit-learn
- matplotlib

---

## 5) Database Setup (Azure SQL)

### 5.1 Create schema
Run the DDL in Part II SQL file on Azure SQL database:

- `part2/qu_he_p2_fa25_schema.sql`

You can execute it via:
- Azure Portal Query editor

### 5.2 Load data
If you are using the Part III synthetic dataset:
- Run the DDL in Part III SQL file on Azure SQL database:

- `part3/qu_he_p3_fa25_db.sql`

You can execute it via:
- Azure Portal Query editor

### 5.3 Minimum required tables
The portal + ML engine assumes these tables exist:
- `Customer`
- `PatientHealthSurvey`
- `ChronicDiseaseRecord`

---

## 6) Run the Part IV Portal (Streamlit)

From the folder that contains `app.py`:
```bash
streamlit run app.py
```

Then open the URL shown in your terminal (usually `http://localhost:8501`).

### Using the portal
1. Enter a valid `CustomerID`
2. Confirm the portal displays the selected customer’s age and gender
3. Fill the lifestyle survey fields
4. Click **Submit & Assess Risk**
5. Confirm:
   - Success message (survey inserted)
   - Risk tier + probability + recommendation
   - Feature importance chart

---

## 7) Authors
- Fangyu Qu (fq2069)
- Chloe He (ch4087)
