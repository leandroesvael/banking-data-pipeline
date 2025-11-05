from utils.executor_sql import executar_sql
from config.paths import SQL_DIGITAL_DIR, DIGITAL_OUTPUT
import os
import pandas as pd

'''
sql_files = [
    'digital_access.sql',
    'virtual_card_flags.sql',
    'digital_maturity.sql',
    'vulnerability_score.sql',
    'digital_account_flags.sql',
    'insurance_flags.sql'
]

dfs = [executar_sql(os.path.join(SQL_DIGITAL_DIR, f)) for f in sql_files]
from functools import reduce
df = reduce(lambda left, right: pd.merge(left, right, on='ID_CUSTOMER', how='outer'), dfs)

df.to_parquet(DIGITAL_OUTPUT, index=False)
'''

df_access = executar_sql(SQL_DIGITAL_DIR + '/digital_access.sql')
df_card = executar_sql(SQL_DIGITAL_DIR + '/virtual_card_flags.sql')
df_score = executar_sql(SQL_DIGITAL_DIR + '/digital_maturity.sql')
df_vuln = executar_sql(SQL_DIGITAL_DIR + '/vulnerability_score.sql')
df_acc_type = executar_sql(SQL_DIGITAL_DIR + '/digital_account_flags.sql')
df_insur = executar_sql(SQL_DIGITAL_DIR + '/insurance_flags.sql')

df_digital = (
    df_access
    .merge(df_card, on='id_customer', how='outer')
    .merge(df_score, on='id_customer', how='outer')
    .merge(df_vuln, on='id_customer', how='outer')
    .merge(df_acc_type, on='id_customer', how='outer')
    .merge(df_insur, on='id_customer', how='outer')
)

df_digital.to_parquet(DIGITAL_OUTPUT, index=False)
