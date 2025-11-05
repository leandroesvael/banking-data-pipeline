#copy files and renaming all for .sql

import os
import shutil

#create a folder
os.makedirs("txt_backup", exist_ok=True)

txt_files = [file for file in os.listdir() if file.endswith('txt')]

for file in txt_files:
    shutil.copy(file, f'txt_backup/{file}')
    new_file = file.replace('_sql.txt','.sql')
    with open(file, 'r',encoding='utf-8') as original:
        content = original.read()
    with open(new_file, 'w', encoding='utf-8') as new:
        new.write(content)
#print(txt_files)