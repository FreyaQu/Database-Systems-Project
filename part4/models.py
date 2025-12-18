# models.py
from sqlalchemy import Column, Integer, String, Date, Numeric, ForeignKey, create_engine
from sqlalchemy.orm import declarative_base, relationship, sessionmaker
import urllib

Base = declarative_base()

# 1. Customer table mapping
class Customer(Base):
    __tablename__ = 'Customer'
    
    CustomerID = Column(Integer, primary_key=True, autoincrement=True)
    CustLastName = Column(String(255))
    CustFirstName = Column(String(255))
    CustDOB = Column(Date)
    Gender = Column(String(255))

    # Estabilish the relationship with Survey (One-to-Many)
    surveys = relationship("PatientHealthSurvey", back_populates="customer")
    # Estabilish the relationship with Disease (One-to-Many)
    diseases = relationship("ChronicDiseaseRecord", back_populates="customer")

# 2. PatientHealthSurvey table mapping
class PatientHealthSurvey(Base):
    __tablename__ = 'PatientHealthSurvey'
    
    SurveyID = Column(Integer, primary_key=True, autoincrement=True)
    CustomerID = Column(Integer, ForeignKey('Customer.CustomerID'), nullable=False)
    SurveyDate = Column(Date)
    SmokingStatus = Column(String(20))
    AlcoholConsumption = Column(String(20))
    DietQuality = Column(String(20))
    ExerciseFrequency = Column(Numeric(4, 1))
    StressLevel = Column(String(20))
    SleepHours = Column(Numeric(4, 2))
    
    customer = relationship("Customer", back_populates="surveys")

# 3. ChronicDiseaseRecord table mapping
class ChronicDiseaseRecord(Base):
    __tablename__ = 'ChronicDiseaseRecord'
    
    DiseaseRecordID = Column(Integer, primary_key=True, autoincrement=True)
    CustomerID = Column(Integer, ForeignKey('Customer.CustomerID'))
    DiseaseType = Column(String(60))
    
    customer = relationship("Customer", back_populates="diseases")

# Database connection function
def get_db_connection():
    SERVER = "insurance-db-server-01.database.windows.net"
    DATABASE = "insuranceDB"
    USERNAME = "sqladmin"
    PASSWORD = "SQLdatabase!"
    
    driver = "{ODBC Driver 18 for SQL Server}"
    
    params = urllib.parse.quote_plus(
        f"DRIVER={driver};"
        f"SERVER=tcp:{SERVER},1433;"
        f"DATABASE={DATABASE};"
        f"UID={USERNAME};"
        f"PWD={PASSWORD};"
        "Encrypt=yes;"
        "TrustServerCertificate=no;"
        "MultipleActiveResultSets=True;"
    )
    
    engine = create_engine(f"mssql+pyodbc:///?odbc_connect={params}")
    Session = sessionmaker(bind=engine)
    return Session(), engine