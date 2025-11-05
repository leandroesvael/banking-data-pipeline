
import pandas as pd
import numpy as np
import getpass
import os  #op. system 
from sqlalchemy.exc import ProgrammingError
from sqlalchemy import create_engine, exc
import oracledb as cx


def criar_conexao(matricula=None, senha_oracle=None):
    """
    
    Parâmetros:
    - matricula (str): usuário Oracle. Se None, usa o usuário logado.
    - senha_oracle (str): senha Oracle. Se None, tenta buscar em variável de ambiente 'sOra' ou solicita via prompt.


    Retorna:
    - sqlalchemy.engine.Connection: conexão ativa com o banco.    
    """
    try:
        # Obtém o nome de usuário logado
        user = matricula or getpass.getuser()       
        #user = "BIOU01"

        # Obtém a senha da variável de ambiente (MELHORAR SEGURANÇA!) #@todo: caso usuario nao tenha senha como variavel de ambiente solicitar.. pwd = input()
        pwd = senha_oracle or os.environ.get('sOra') or getpass.getpass("Digite sua senha Oracle: ")
        #pwd = "ugdaPBI"
        
        # Define o diretório de configuração do oracledb
        cx.init_oracle_client(config_dir=r"\\n031\Admin")

        # Cria a engine do SQLAlchemy
        engine = create_engine(
            f'oracle+oracledb://{user}:{pwd}@BIGDBP.World', 
            max_identifier_length=128
        )

        # Estabelece a conexão com o banco de dados
        print("\nConexão com o banco de dados estabelecida com sucesso!\n")
        return engine.connect()

    except Exception as e:
        print(f"Erro ao conectar ao banco de dados: {e}")
        return None
        
        
if __name__ == "__main__":      
    while True:                 
        conn = criar_conexao()
        if conn:
            sql = input('sql: \n')
            try:
                df = pd.read_sql(sql,conn)
                print('head:',df.head())
                print('----------------')
                print(df.info())
                
            except Exception as e:
                print(f'Problemas com a query, erro {e}')
                df = None
            
            nova_consulta =  (input('Nova consulta? (S/n:)\n')).upper()
            if nova_consulta != 'S':
                break
        
        
        