# Marketing Analytics Datamart Pipeline

Este repositório contém um projeto completo de pipeline de dados voltado para automação de análises e campanhas de marketing com foco em segmentação de clientes, enriquecimento de dados e geração de audiências.

## 🔧 Tecnologias utilizadas

- Python 3.11
- Pandas, NumPy, SQLAlchemy, oracledb
- Power BI (etapa visual, não incluída no código)
- Oracle DB (camada de origem)
- Parquet (como formato de exportação intermediária)
- Planilha Excel para orquestração (`controle_scripts.xlsx`)

## 📁 Estrutura do projeto

projeto_martech_analytics_datamart/
├── config/ # Caminhos centralizados do projeto
├── data/ # Arquivos .parquet (ou sintéticos)
├── pipeline/ # Scripts de extração e transformação
├── scripts_sql/
│ ├── anonimizados/ # SQLs mascarados e padronizados
│ └── original/ # (ignorado no Git)
├── tabelas/
│ └── controle_scripts.xlsx # Ordem e controle da execução
├── utils/ # Funções auxiliares (conexão, limpeza, execução)
├── orquestrador.py # Script principal para executar os scripts em sequência
├── requirements.txt
├── .gitignore
└── README.md

## ▶️ Como executar

1. Configure seu ambiente virtual:

```bash
python -m venv venv
source venv/bin/activate  # ou venv\Scripts\activate no Windows
pip install -r requirements.txt

python orquestrador.py


--Etapas futuras

Substituir planilha Excel por Apache Airflow (DAG baseada na ordem do controle)

Geração de dados sintéticos com os mesmos schemas dos .sql mascarados

Versão Jupyter Notebook para simulações e visualização

Deploy parcial como API com FastAPI para acesso a segmentos

-- Autor

Leandro Acacio Esvael
Projeto com fins educacionais e de portfólio