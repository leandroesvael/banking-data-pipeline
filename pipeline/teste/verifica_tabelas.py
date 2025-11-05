#scritp para verificar a disponibilidade de tabelas

import pandas as pd
import datetime as dt
import gc  
from sqlalchemy.exc import ProgrammingError
from sqlalchemy import create_engine, exc
import oracledb as cx
from conexao_db import criar_conexao

#IMPORTA ARQUIVO COM TABELAS UTILIZADAS NOS SCRITPS

tabelas_df = pd.read_excel(r'..\tabelas\tabelas_necessarias_excel.xlsx')
#tabelas_df = pd.read_csv(r'..\tabelas\tabelas_necessarias.csv')

def verifica_tabelas(conn, df_tabelas):
    """
    Verifica a disponibilidade de tabelas listadas em um DataFrame.
    Args:
        conn: A conexão com o banco de dados.
        df_tabelas: Um DataFrame onde cada coluna representa uma categoria 
                     e contém os nomes das tabelas a serem verificadas.
    Returns:
        Um DataFrame do pandas com as tabelas, suas categorias e 
        a disponibilidade no banco de dados.
    """

    resultados = []
    for categoria in df_tabelas.columns:
        for tabela in df_tabelas[categoria]:
            if pd.notna(tabela):  # Ignora valores nulos no DataFrame
                try:
                    pd.read_sql(f"SELECT 1 FROM {tabela} WHERE ROWNUM = 1", con=conn, dtype_backend='pyarrow')
                    resultados.append({'Script_que_utiliza': categoria, 'Tabela': tabela, 'Disponibilidade': 'Disponível'})
                except exc.ProgrammingError as e:
                    #print(f"Erro ao verificar tabela '{tabela}': {e}")
                    resultados.append({'Script_que_utiliza': categoria, 'Tabela': tabela, 'Disponibilidade': 'Indisponível'})
                except Exception as e:
                    #print(f"Erro ao verificar tabela '{tabela}': {e}")
                    resultados.append({'Script_que_utiliza': categoria, 'Tabela': tabela, 'Disponibilidade': 'Indisponível'})

    return pd.DataFrame(resultados)


if __name__ == "__main__":
    # chama função para conectar no oracle
    conn = criar_conexao()
    print('Verificando tabelas necessárias para os scripts...')

    if conn:
        resultado_verificacao = verifica_tabelas(conn, tabelas_df)
        print('\nResultado da verificação:\n', resultado_verificacao, '\n')
        
        conn.close()
        
        del resultado_verificacao,tabelas_df
        gc.collect()
        
        print('\nFim da verificação.')
        
        