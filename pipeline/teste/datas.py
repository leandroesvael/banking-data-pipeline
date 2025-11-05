import os
import pandas as pd
from datetime import datetime
import os  #op. system 
import gc  
from conexao_db import criar_conexao
import time

datas_script = r'..\scripts_sql\diversos\datas.sql' 

# Data atual para pastas
current_date = datetime.now()
current_month = current_date.strftime("%Y-%m")

conn = criar_conexao()

if conn:
    # Datas para execucao scripts
    with open(datas_script, 'r') as file:
        sql_datas = file.read()                       

    df_datas = pd.read_sql(sql_datas, conn)

    df_datas.to_parquet(r'..\Fontes de Dados\datas.parquet', index=False)