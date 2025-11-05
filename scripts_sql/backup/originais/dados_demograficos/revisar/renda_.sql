-- ------------------------------------------------------------------------------------------------------------
-- Gerencia de Analytics
-- Gestor Glaucio Muller
-- Criado em 01 fev 2025 -- Leandro Esvael
-- Utilizado no script
-- Alterado em 04 jul 2025 por Leonardo Dornelles
-- Alteração..
-- @todo: renda atividade emprego, esta retornando duplicidade
-- ------------------------------------------------------------------------------------------------------------
WITH RENDAS AS (
    SELECT
        DATA_REFERENCIA, 
        COD_CLIENTE, 
        VALOR_RENDIMENTO, 
        DATA_DEMISSAO, 
        COD_RENDA_COMPROVADA, 
        DESC_ATIVIDADE_EMPREGO
    FROM BIG.FONTE_RENDA F 
    LEFT JOIN BIG.ATIVIDADE_EMPREGO AE ON F.COD_ATIVIDADE_EMPREGO = AE.COD_ATIVIDADE_EMPREGO   
    WHERE DATA_REFERENCIA = date('data_pcm') --Buscando o ultimo dia que foi feita a atualização dos dados mensais
        AND (DATA_DEMISSAO IS NULL OR DATA_DEMISSAO = '')
),
MAX_RENDIMENTO AS (
    SELECT
        COD_CLIENTE,
        MAX(VALOR_RENDIMENTO) AS MAX_VALOR_RENDIMENTO
    FROM RENDAS
    GROUP BY COD_CLIENTE
),
VALOR_RENDA AS (
    SELECT 
        R.COD_CLIENTE,
        SUM(R.VALOR_RENDIMENTO) AS RENDA_DECLARADA,
        SUM(CASE WHEN R.COD_RENDA_COMPROVADA = '0' THEN 0 ELSE R.VALOR_RENDIMENTO END) AS RENDA_COMPROVADA,
        R.DESC_ATIVIDADE_EMPREGO
    FROM RENDAS R
    JOIN MAX_RENDIMENTO ON R.COD_CLIENTE = MAX_RENDIMENTO.COD_CLIENTE AND R.VALOR_RENDIMENTO = MAX_RENDIMENTO.MAX_VALOR_RENDIMENTO
    GROUP BY R.COD_CLIENTE, MAX_RENDIMENTO.MAX_VALOR_RENDIMENTO, R.DESC_ATIVIDADE_EMPREGO
)
SELECT * FROM VALOR_RENDA