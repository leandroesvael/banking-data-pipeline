from utils.executor_sql import executar_sql
from config.paths import SQL_CHURN_DIR, CHURN_PROPENSITY_OUTPUT
import os
import pandas as pd

sql_files = [
    'churn_score.sql',
    'product_propensity_scores.sql',
    'customer_tenure_kpis.sql'
]

dfs = [executar_sql(os.path.join(SQL_CHURN_DIR, f)) for f in sql_files]
from functools import reduce
df = reduce(lambda left, right: pd.merge(left, right, on='ID_CUSTOMER', how='outer'), dfs)

df.to_parquet(CHURN_PROPENSITY_OUTPUT, index=False)

'''
df_churn = executar_sql(SQL_CHURN_DIR + '/churn_score.sql')
df_propensity = executar_sql(SQL_CHURN_DIR + '/product_propensity_scores.sql')
df_tenure = executar_sql(SQL_CHURN_DIR + '/customer_tenure_kpis.sql')

df_churn_propensity = (
    df_churn
    .merge(df_propensity, on='id_customer', how='outer')
    .merge(df_tenure, on='id_customer', how='outer')
)

df_churn_propensity.to_parquet(CHURN_PROPENSITY_OUTPUT, index=False)
'''