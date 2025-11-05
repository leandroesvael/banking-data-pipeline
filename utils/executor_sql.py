from sqlalchemy import create_engine, text
from utils.conexao_db import get_database_url
import pandas as pd

def executar_sql(caminho_sql):
    with open(caminho_sql, 'r', encoding='utf-8') as file:
        sql = file.read()

    engine = create_engine(get_database_url())
    with engine.connect() as conn:
        df = pd.read_sql(text(sql), conn)

    return df
