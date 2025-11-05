from utils.executor_sql import executar_sql
from config.paths import SQL_INCOME_RISK_DIR, INCOME_RISK_OUTPUT
import os
import pandas as pd

sql_files = [
    'clv_scores.sql',
    'income_profile.sql',
    'credit_flags.sql',
    'risk_score.sql'
]

dfs = [executar_sql(os.path.join(SQL_INCOME_RISK_DIR, f)) for f in sql_files]
from functools import reduce
df = reduce(lambda left, right: pd.merge(left, right, on='ID_CUSTOMER', how='outer'), dfs)

df.to_parquet(INCOME_RISK_OUTPUT, index=False)

'''
df_income = executar_sql(SQL_INCOME_RISK_DIR + '/income_profile.sql')
df_clv = executar_sql(SQL_INCOME_RISK_DIR + '/clv_scores.sql')
df_credit = executar_sql(SQL_INCOME_RISK_DIR + '/credit_flags.sql')
df_risk = executar_sql(SQL_INCOME_RISK_DIR + '/risk_score.sql')

df_income_risk = (
    df_income
    .merge(df_clv, on='id_customer', how='outer')
    .merge(df_credit, on='id_customer', how='outer')
    .merge(df_risk, on='id_customer', how='outer')
)

df_income_risk.to_parquet(INCOME_RISK_OUTPUT, index=False)
'''