import pandas as pd
import numpy as np
import datetime as dt
import getpass
import os  #op. system 
import gc  
from conexao_db import criar_conexao
import time

user_btw_sql = r'..\scripts_sql\user_id_ad_id\user_btw.sql' 


def read_file(conn, script_sql):
    with open(script_sql, 'r') as arquivo:
        sql = arquivo.read()  # Lê todo o conteúdo do arquivo e grava como string        
    df = pd.read_sql(sql, conn)
    return df
    
def clean_df(df):
    df.columns = df.columns.str.upper()
    user_id = df[['COD_CLIENTE','ID_USER']]
    ad_id = df[['COD_CLIENTE','ID_AD']]
    
    user_id = user_id.drop_duplicates(subset=['ID_USER'])
    ad_id = ad_id.drop_duplicates(subset=['ID_AD'])
    
    ad_id = ad_id.dropna()
    user_id = user_id.dropna()
    
    df = user_id.merge(ad_id, on='COD_CLIENTE', how='left')
    
    return df
 
if __name__ == "__main__":  

    #chama função para conectar no oracle   
    conn = criar_conexao()

    print('Atualizando users do btw..')
    print('Inicio ', dt.datetime.now())        
    print('Criando base de dados..')
    
    if conn:            
        print('script de user btw executando..\n')
        inicio = time.time()        
        user_btw_df = read_file(conn, user_btw_sql)
        fim = time.time()
        print('Tempo de execucao :', round(fim - inicio,2),' s')                
        
        user_btw_df = clean_df(user_btw_df)
        
        user_btw_df.to_parquet(r'..\Fontes de Dados\data_mart\user_btw.parquet', index=False)
        
        #limpa memoria
        del user_btw_df
        gc.collect()

    conn.close()
    