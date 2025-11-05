import pandas as pd
from config.paths import (
    PROFILE_OUTPUT,
    DIGITAL_OUTPUT,
    INCOME_RISK_OUTPUT,
    PRODUCTS_OUTPUT,
    CHURN_PROPENSITY_OUTPUT,
    DATES_PATH,
    CLIENTES_ATIVOS_OUTPUT
)

# Carregar as datas
dates_df = pd.read_parquet(DATES_PATH)
date_ref = dates_df['DATE_REF'].max()

# Carregar todas as camadas prata
df_profile = pd.read_parquet(PROFILE_OUTPUT)
df_digital = pd.read_parquet(DIGITAL_OUTPUT)
df_income = pd.read_parquet(INCOME_RISK_OUTPUT)
df_products = pd.read_parquet(PRODUCTS_OUTPUT)
df_churn = pd.read_parquet(CHURN_PROPENSITY_OUTPUT)

# Merge de todos os blocos
from functools import reduce
dfs = [df_profile, df_digital, df_income, df_products, df_churn]
df_final = reduce(lambda left, right: pd.merge(left, right, on='ID_CUSTOMER', how='outer'), dfs)

# Adicionar a data referência a todos
df_final['REFERENCE_DATE'] = date_ref

# Exemplo: marcar clientes ativos se alguma variável estiver presente
df_final['IS_ACTIVE'] = df_final['ID_CUSTOMER'].notnull().astype(int)

# Salvar camada ouro
df_final.to_parquet(CLIENTES_ATIVOS_OUTPUT, index=False)
