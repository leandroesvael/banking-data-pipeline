import pandas as pd
import datetime as dt
import os  #op. system 
import gc  
import time
import numpy as np
from conexao_db import criar_conexao


clientes_base = os.path.join(r'..\Fontes de Dados\clientes.parquet')

script_sql = r'..\scripts_sql\propensao\propensao.sql' 

tabela_produtos_propensoes = r'I:\Inteligencia-Dados-GA\GA-Workspace\PERFOMANCE & ANALYTICS\orquestrador_python\tabelas\ProdutosPropensao.xlsx'


def read_file(conn, script_sql):
    with open(script_sql, 'r') as arquivo:
        script_sql = arquivo.read()  # Lê todo o conteúdo do arquivo e grava como string        
        df = pd.read_sql(script_sql, conn)
    return df

def classificar_propensao(propensao):
    if propensao == 'não calculada':
        return 'Não Calculada'
    elif propensao < 0.33:
        return 'Baixa'
    elif propensao > 0.66:
        return 'Alta'
    else:
        return 'Média'


def ajusta_propensoes(clientes_propensao,tabela_propensao_df): 
    clientes_unicos = clientes_propensao['COD_CLIENTE'].unique()
    produtos = tabela_propensao_df['CODIGO DO PRODUTO'].unique()
    
    pares = []
    for cliente in clientes_unicos:
        for produto in produtos:
            pares.append((cliente, produto))
            
    propensoes = []
    for cliente, produto in pares:
        filtro = (clientes_propensao['CODIGO DO PRODUTO'] == produto) & (clientes_propensao['COD_CLIENTE'] == cliente)
        if filtro.any():
            propensao = clientes_propensao.loc[filtro, 'PROPENSAO_CONSUMO'].values[0]
        else:
            propensao = 'não calculada'
        propensoes.append(propensao)
        
    df_novo = pd.DataFrame({
        'COD_CLIENTE': [cliente for cliente, _ in pares],
        'CODIGO DO PRODUTO': [produto for _, produto in pares],
        'PROPENSAO_CONSUMO': propensoes
    })
    
    df = pd.merge(df_novo,tabela_propensao_df, on='CODIGO DO PRODUTO', how='left')
    
    df.drop(columns=['CODIGO DO PRODUTO','NIVEL AGRUPAMENTO'],inplace=True)
    
    df['CLASSIFICACAO_PROPENSAO'] = df['PROPENSAO_CONSUMO'].apply(lambda x: classificar_propensao(x))
    
    return df

 
if __name__ == "__main__":      
    #chama função para conectar no oracle   
    conn = criar_conexao()

    #chama execucao para todos os clientes ativos    
    
    print('Inicio ', dt.datetime.now())        
    print('Criando base de dados..')
    
    if conn:                    
        
        #base de clientes
        print('Carregando base de clientes')
        clientes_df =  pd.read_parquet(clientes_base)
        clientes_df.columns = clientes_df.columns.str.upper()
        
        clientes_df =  clientes_df[['COD_CLIENTE']]      
        
        #produtos e propensoes
        tabela_propensao = pd.read_excel(tabela_produtos_propensoes) 
        
        #propensoes do modelo
        print('Executando consulta em propensoes.sql')
        propensoes_clientes_df = read_file(conn, script_sql)
        
        #atribui propensoes aos clientes ativos
        print('Executando uniao das bases..')
        clientes_propensao = clientes_df.merge(propensoes_clientes_df, on='COD_CLIENTE', how='left')   

        del propensoes_clientes_df,clientes_df  
        gc.collect()    
        
        #ajusta df com todas as propensoes por clientes
        clientes_propensao = ajusta_propensoes(clientes_propensao,tabela_propensao)

        #socios_df.to_csv(r'..\Fontes de Dados\socios_ativos.csv', index=False)
        clientes_propensao.to_parquet(r'..\Fontes de Dados\data_mart\propensoes.parquet', index=False)
        
        #limpa memoria
        del clientes_propensao,tabela_propensao
        gc.collect()

    conn.close()