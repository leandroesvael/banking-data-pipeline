from utils.executor_sql import executar_sql
from config.paths import SQL_PROFILE_DIR, PROFILE_OUTPUT
import os
import pandas as pd

CUSTOMERS_SQL = os.path.join(SQL_PROFILE_DIR, 'customers.sql')
PROFILE_SQL = os.path.join(SQL_PROFILE_DIR, 'customer_profile.sql')
SEGMENTATION_SQL = os.path.join(SQL_PROFILE_DIR, 'segmentation_flags.sql')
PERSONA_SQL = os.path.join(SQL_PROFILE_DIR, 'customer_persona.sql')

customers_df = executar_sql(CUSTOMERS_SQL)
profile_df = executar_sql(PROFILE_SQL)
segmentation_df = executar_sql(SEGMENTATION_SQL)
persona_df = executar_sql(PERSONA_SQL)

df = customers_df.merge(profile_df, how='left', on='ID_CUSTOMER') \
                 .merge(segmentation_df, how='left', on='ID_CUSTOMER') \
                 .merge(persona_df, how='left', on='ID_CUSTOMER')

df.to_parquet(PROFILE_OUTPUT, index=False)
