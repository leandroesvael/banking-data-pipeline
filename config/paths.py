import os

# Base Directory
BASE_DIR = os.path.abspath(os.path.join(os.path.dirname(__file__), '..'))

# Main directories
DATA_DIR = os.path.join(BASE_DIR, 'data')
SQL_DIR = os.path.join(BASE_DIR, 'scripts_sql')
TABLES_DIR = os.path.join(BASE_DIR, 'tables')
DATAMART_DIR = os.path.join(DATA_DIR, 'datamart')

# DataSources (silver)
PROFILE_OUTPUT = os.path.join(DATA_DIR, 'profile.parquet')
DIGITAL_OUTPUT = os.path.join(DATA_DIR, 'digital.parquet')
INCOME_RISK_OUTPUT = os.path.join(DATA_DIR, 'income_risk.parquet')
PRODUCTS_OUTPUT = os.path.join(DATA_DIR, 'products.parquet')
CHURN_PROPENSITY_OUTPUT = os.path.join(DATA_DIR, 'churn_propensity.parquet')

# Outputs gold (datamart final)
GOLD_DATAMART_OUTPUT = os.path.join(DATAMART_DIR, 'gold_datamart.parquet')

# SQL pipelines
SQL_PROFILE_DIR = os.path.join(SQL_DIR, 'profile')
SQL_DIGITAL_DIR = os.path.join(SQL_DIR, 'digital')
SQL_INCOME_RISK_DIR = os.path.join(SQL_DIR, 'income_risk')
SQL_PRODUCTS_DIR = os.path.join(SQL_DIR, 'products')
SQL_CHURN_DIR = os.path.join(SQL_DIR, 'churn_propensity')


# control excel 
CONTROL_SCRIPTS_XLSX = os.path.join(TABLES_DIR, 'scripts_control.xlsx')
