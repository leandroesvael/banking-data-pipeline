import os

# Diretório de entrada (onde estão os scripts originais)
DIR_ORIGEM = "scripts_sql/original"
# Diretório de saída (onde os scripts mascarados serão salvos)
DIR_SAIDA = "scripts_sql/anonimizados"
os.makedirs(DIR_SAIDA, exist_ok=True)

# Dicionário de mascaramento (schemas e tabelas)
mascara_tabelas = {
    # Dados básicos e cadastro
    "BIG.CLIENTE": "SRC.TB_CUSTOMERS",
    "BIG.RELACAO_CLIENTE": "SRC.TB_CUSTOMER_RELATION",

    # Digital behavior
    "BIG.V_REMOTEBANKING": "SRC.TB_APP_USAGE",
    "BIG.CAD_CARTEIRA_VIRTUAL_BAE": "SRC.TB_VIRTUAL_CARD_REQUESTS",
    "BIG.CLIENTE_VULNERAVEL_BRM": "SRC.TB_VULNERABILITY_PROFILE",

    # CLV e risco
    "BIG.POS_CLV_CLIENTE_BDQ": "SRC.TB_CLV_SCORES",
    "BIG.POS_DESERCAO_CLIENTE_BDQ": "SRC.TB_CHURN_SCORE",
    "BIG.RISCO_ATUAL_BRM": "SRC.TB_RISK_SCORE",

    # Impedimentos e crédito
    "BIG.CADASTRO_IMPED_EQUIFAX": "SRC.TB_CREDIT_FLAGS_REF",
    "BIG.V_IMPEDIMENTO_CLIENTE": "SRC.TB_CREDIT_FLAGS",
    "BIG.CALENDARIO": "SRC.TB_CALENDAR",

    # Produtos e propensão
    "BIG.POS_PROPENSAO_CLIENTE_PROD_BDQ": "SRC.TB_PROPENSITY_SCORES",
    "BIG.SCM_BUX_SEGURO": "SRC.TB_INSURANCE_PRODUCTS",
    "BIG.CONTA": "SRC.TB_ACCOUNTS",
    "BIG.SUBPRODUTO": "SRC.TB_PRODUCTS",
    "BIG.CONTA_BANRISUL_DIA_BDP": "SRC.TB_DIGITAL_ACCOUNTS",

    # KPIs de relacionamento
    "BIO.POS_KPI_CLIENTE_MES": "SRC.TB_CUSTOMER_KPI",

    # Renda e atividade
    "BIG.FONTE_RENDA": "SRC.TB_INCOME_SOURCES",
    "BIG.ATIVIDADE_EMPREGO": "SRC.TB_EMPLOYMENT_ACTIVITY",

    # Escolaridade (descartado, mas se quiser manter como referência)
    "BIG.NIVEL_ESCOLARIDADE": "SRC.TB_EDUCATION_LEVELS"
}

# Dicionário de mascaramento (campos)
mascara_campos = {
    # Identificação e atributos demográficos
    "COD_CLIENTE": "ID_CUSTOMER",
    "SEQUENCIA_CLIENTE": "SEQ_CUSTOMER",
    "NOME_CLIENTE": "NAME_CUSTOMER",
    "IDADE": "AGE",
    "SEXO": "GENDER",
    "CIDADE": "CITY",
    "UF": "STATE",
    "PERFIL_CLIENTE": "CUSTOMER_PROFILE",
    "COD_NIVEL_ESCOLARIDADE": "ID_EDUCATION_LEVEL",
    "DESC_NIVEL_ESCOLARIDADE": "EDUCATION_LEVEL",

    # Datas e sistema
    "DATA_REFERENCIA": "REF_DATE",
    "SISTEMA_ORIGEM_REGISTO": "SYSTEM_ORIGIN",
    "IND_PESSOA_FISCAL": "IS_PF",
    "IND_CLI_ATIVO_BANRISUL": "IS_ACTIVE",

    # Indicadores de produtos e relacionamento
    "IND_CARTAO_VIRTUAL": "HAS_VIRTUAL_CARD",
    "IND_CONTA_CORRENTE": "HAS_CURRENT_ACCOUNT",
    "IND_CONTA_INSS": "HAS_PENSION_ACCOUNT",
    "IND_CONTA_POUPANCA": "HAS_SAVINGS_ACCOUNT",
    "IND_CONTA_REGISTRO": "HAS_RECORD_ACCOUNT",
    "IND_LIMITE_CH_ESPECIAL": "HAS_OVERDRAFT_LIMIT",
    "IND_CONTA_DIGITAL": "HAS_DIGITAL_ACCOUNT",
    "DIGITAL_FORA_ESTADO": "IS_DIGITAL_OUT_OF_REGION",
    "IND_SEGURO_VIDA": "HAS_LIFE_INSURANCE",
    "IND_SEGURO_DIGITAL": "HAS_DIGITAL_INSURANCE",

    # Indicadores de perfil
    "ACESSO_APP": "APP_USAGE_LEVEL",
    "MATURIDADE_DIGITAL": "DIGITAL_MATURITY",
    "COD_MATURIDADE_DIGITAL": "DIGITAL_MATURITY_CODE",
    "CLASSIFICACAO_VULNERABILIDADE": "VULNERABILITY_SCORE",

    # Propensão a produtos
    "PROP_CART_CREDITO": "PROPENSITY_CREDIT_CARD",
    "PROP_CH_ESPECIAL": "PROPENSITY_OVERDRAFT",
    "PROP_CPB_1MIN": "PROPENSITY_FAST_CREDIT",
    "PROP_CDB": "PROPENSITY_INVESTMENT_CDB",
    "PROP_SEG_VIDA": "PROPENSITY_LIFE_INSURANCE",
    "PROP_CRED_PESS_CONSIG": "PROPENSITY_PAYROLL_LOAN",
    "PROP_COMP_DIVIDA": "PROPENSITY_DEBT_RESTRUCTURE",

    # Financeiro e renda
    "VLR_CLV": "CLV_VALUE",
    "RENDA_COMPROVADA": "INCOME_VERIFIED",
    "RENDA_DECLARADA": "INCOME_DECLARED",
    "DESC_ATIVIDADE_EMPREGO": "EMPLOYMENT_DESCRIPTION",

    # Indicadores de risco
    "RISCO_ATUAL": "RISK_SCORE",
    "LIM_LC_ATUAL": "LIMIT_LC",
    "LIMITE_CARTAO_ATUAL": "LIMIT_CREDIT_CARD",
    "LIMITE_CALCULADO_ATUAL": "LIMIT_CALCULATED",
    "LIMITE_MAXIMO_ATUAL": "LIMIT_MAX",

    # Impedimentos
    "PRIORIDADE_IMPEDIMENTO": "CREDIT_BLOCK_PRIORITY",
    "IND_IMPEDIDO": "IS_BLOCKED"
}

def aplicar_mascaramento(texto, dicionario):
    for original in sorted(dicionario, key=len, reverse=True):
        texto = texto.replace(original, dicionario[original])
    return texto

# Processa todos os arquivos .sql no diretório de origem
for arquivo in os.listdir(DIR_ORIGEM):
    if arquivo.endswith(".sql"):
        with open(os.path.join(DIR_ORIGEM, arquivo), encoding="utf-8") as f:
            conteudo = f.read()

        conteudo = aplicar_mascaramento(conteudo, mascara_tabelas)
        conteudo = aplicar_mascaramento(conteudo, mascara_campos)

        with open(os.path.join(DIR_SAIDA, arquivo), "w", encoding="utf-8") as f_out:
            f_out.write(conteudo)

        print(f"✔️ {arquivo} mascarado e salvo em '{DIR_SAIDA}'")
