import pandas as pd
import numpy as np
import datetime as dt
import os  #op. system 
import gc  


directory_path = r'..\Fontes de Dados' 

datas_base = os.path.join(directory_path, 'datas.parquet')

clientes_base = os.path.join(directory_path, 'clientes.parquet')
#clientes_df = os.path.join(directory_path, 'clientes_teste_df.parquet') @teste


def merge_df(directory, df):
    """    
    Returns:
        pandas.DataFrame: A DataFrame containing the merged results of all executed scripts.
    """
    for filename in os.listdir(directory):
        if filename.endswith(".parquet") and filename != "clientes.parquet":         
            database_path = os.path.join(directory, filename)
            df_new = pd.read_parquet(database_path)            
            df_new.columns = df_new.columns.str.upper()
            df.columns = df.columns.str.upper()                
           
            if 'COD_CLIENTE' in df_new.columns.str.upper():
                merge_key = 'COD_CLIENTE'
            else:
                # Handle cases where no matching merge key is found
                print(f"Warning: Chave cod_cliente nao localizado em {filename}. Skipping.")
                continue  # Skip to the next file                            
            print('Para a fonte de dados: ',filename)
            print(r'adicionada coluna/s: ',set(df_new.columns).difference(set(df.columns)))            
            df = df.merge(df_new, on=merge_key, how='left')                              
            # Colunas em df2 que não estão em df1            
            print('df size:', df.shape)
            print(f"Memória usada: {df.memory_usage(deep=True).sum() / 1024**2:.2f} MB")
            del df_new
            gc.collect()
    return df    

def clean_df(df):
    #limpa df. necessario incluir na query para retornar limpo
    df.columns = df.columns.str.upper()
    # Verifica se existem valores nulos na coluna 'IND_IMPEDIDO'
    columns_to_clean_n = ['IND_CARTAO_VIRTUAL','IND_IMPEDIDO','IND_CONSENTIMENTO','IND_VALOR_VENCIDO']
    
    columns_to_clean_nc = ['FAIXA_TEMPO_SFN','ACESSO_APP','RISCO_ATUAL','PROP_CART_CREDITO','PROP_CH_ESPECIAL','PROP_CPB_1MIN','PROP_CDB','PROP_SEG_VIDA','PROP_CRED_PESS_CONSIG','PROP_COMP_DIVIDA']
    
    try:    
        for column in columns_to_clean_n:
            if column in df.columns:
                if df[column].isnull().any():
                    df[column].replace(np.nan, "N", inplace=True)
                    
        for column in columns_to_clean_nc:
            if column in df.columns:
                if df[column].isnull().any():
                    df[column].replace(np.nan, "NC", inplace=True)        
                
        df.drop_duplicates(subset='COD_CLIENTE',inplace=True)        
    except Exception as e:
        print(f'Erro {e} ao tentar limpar arquivos')        
    
    return df
    
if __name__ == "__main__":  
        
    # concatena dados demograficos, impedimentos, dados_audiencia, cred1min, socios
    print('****************************************************************************************************')
    #print '    Inciciando construção do datamart    '.center(width,'*')
    print('*************************    Inciciando construção do datamart    *************************')
    print('****************************************************************************************************')
    print('Inicio em ', dt.datetime.now())        

    clientes_df =  pd.read_parquet(clientes_base)
    clientes_df.columns = clientes_df.columns.str.upper()
    clientes_df.drop(columns=['COD_NIVEL_ESCOLARIDADE','COD_PERFIL'], inplace=True)
    
    print('Base de clientes importada: ',clientes_df.columns)        
    
    datamart = merge_df(directory_path, clientes_df)      
    
    del clientes_df
    gc.collect()
    
    datamart = clean_df(datamart) 
    
    #inclusao das datas
    datas_df= pd.read_parquet(datas_base)
    
    datas_df.columns = datas_df.columns.str.upper()
    
    #pega valores da 1a linha
    datas_unica_linha = datas_df.iloc[0]
    
    #inclui data atualizacao
    data_atualização = dt.datetime.now().strftime('%Y-%m-01')
    
    datamart['DATA_ATUALIZACAO'] = data_atualização
    
    #cria coluna com datas
    datamart[['DATA_PCD','DATA_PCM','DATA_BDQ']] = datas_unica_linha[['DATA_PCD', 'DATA_PCM', 'DATA_BDQ']].values

    print('Data mart criado. Colunas finais: ',datamart.columns)        
    
    print('\nAmostra: ', datamart.sample(3))    
    
    cli_ativos = datamart[datamart['IND_CLI_ATIVO_BANRISUL']=='S']    
    
    #filtra ativos
    
    #exporta datamart
    #datamart.to_csv(r'..\Fontes de Dados\data_mart\clientes_ativos.csv', index=False)        
    try:
        print('Exportando dados, aguarde..')
        cli_ativos.to_parquet(r'..\Fontes de Dados\data_mart\clientes_ativos.parquet', index=False)  
        print('Processo concluído em ', dt.datetime.now())

    except Exception as e:
        print(f'Erro {e} ao salvar dataframe no disco')
    
    #limpa memoria
    del cli_ativos
    gc.collect()
    