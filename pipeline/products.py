from utils.executor_sql import executar_sql
from config.paths import SQL_PRODUCTS_DIR, PRODUCTS_OUTPUT
import os
import pandas as pd

sql_files = [
    'product_a.sql',
    'product_b.sql',
    'product_c.sql',
    'product_d.sql',
    'product_e.sql'
]

dfs = [executar_sql(os.path.join(SQL_PRODUCTS_DIR, f)) for f in sql_files]
from functools import reduce
df = reduce(lambda left, right: pd.merge(left, right, on='ID_CUSTOMER', how='outer'), dfs)

df.to_parquet(PRODUCTS_OUTPUT, index=False)
