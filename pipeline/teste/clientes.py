import pandas as pd
import datetime as dt
import gc  
from conexao_db import criar_conexao

script_sql = r'..\scripts_sql\clientes\clientes.sql' 

def read_file(conn, script_sql):
    with open(script_sql, 'r') as arquivo:
        script_sql = arquivo.read()  # Lê todo o conteúdo do arquivo e grava como string        
        df = pd.read_sql(script_sql, conn)
    return df
 
if __name__ == "__main__":  

    #chama função para conectar no oracle   

    conn = criar_conexao()

    print('Criando base de clientes..')
    print('Inicio:.. ', dt.datetime.now())        

    if conn:            
        clientes_df = read_file(conn, script_sql)
        
        clientes_df.columns = clientes_df.columns.str.upper()
        #exporta dados
        
        clientes_df.to_parquet(r'..\Fontes de Dados\clientes.parquet', index=False)
        
        #limpa memoria
        del clientes_df
        gc.collect()
    
    conn.close()
    print('Base criada:..  ', dt.datetime.now())        
