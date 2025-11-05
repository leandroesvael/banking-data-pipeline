import pandas as pd
import subprocess
import datetime as dt
import time
from config.paths import TABLES_DIR
import os

start_time = dt.datetime.now()
print('Iniciando script para criação do datamart e geracao de audiencias ...\n')    
print('Inicio: ', start_time)
 
# Carrega o Excel
arquivo = os.path.join(TABLES_DIR,'controle_scripts.xlsx')
#arquivo = 'tabelas\mvp controle.xlsx'

df = pd.read_excel(arquivo, sheet_name='scripts')
df = df.sort_values(by='ordem')

for i, linha in df.iterrows():
    script = linha['script']    
    executar = str(linha['executar']).strip().lower()

    if executar != 'sim':
        print(f"Pulando {script} (executar != 'sim')")
        continue

    print(f"\nExecutando {script}...")    
    
    try:        
        subprocess.run(['python', '-m', f'pipeline.{script}'], check=True)
        df.at[i, 'status'] = 'Sucesso'
        df.at[i, 'mensagem'] = ''
        print(f"{script} executado com sucesso.")
    except subprocess.CalledProcessError as e:
        df.at[i, 'status'] = 'Erro'
        df.at[i, 'mensagem'] = str(e)
        print(f"Erro ao executar {script}: {e}")
    fim= time.time()    
    
    df.at[i, 'data_execucao'] = dt.datetime.now().strftime('%Y-%m-%d %H:%M:%S')
    
# Salva de volta no mesmo Excel
with pd.ExcelWriter(arquivo, engine='openpyxl', mode='a', if_sheet_exists='replace') as writer:
    df.to_excel(writer, sheet_name='scripts', index=False)

print("\nExecução concluída. Resultados registrados no Excel.")

end_time = dt.datetime.now()
print("Tempo de execucao total:", end_time - start_time)