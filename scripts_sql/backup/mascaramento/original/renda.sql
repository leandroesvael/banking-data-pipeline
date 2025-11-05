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
        COD_CLIENTE, 
        VALOR_RENDIMENTO, 
        DATA_DEMISSAO, 
        COD_RENDA_COMPROVADA, 
        DESC_ATIVIDADE_EMPREGO
    FROM BIG.FONTE_RENDA F 
    LEFT JOIN BIG.ATIVIDADE_EMPREGO AE ON F.COD_ATIVIDADE_EMPREGO = AE.COD_ATIVIDADE_EMPREGO   
    WHERE DATA_REFERENCIA = date'{data_pcm}' --Buscando o ultimo dia que foi feita a atualização dos dados mensais
        AND (DATA_DEMISSAO IS NULL OR DATA_DEMISSAO = '')
),
ATIVIDADE_PRINCIPAL AS (
	SELECT 
        COD_CLIENTE,
		MAX(VALOR_RENDIMENTO) AS VALOR_RENDIMENTO,
		DESC_ATIVIDADE_EMPREGO AS ATIVIDADE_PRINCIPAL
	FROM RENDAS
	WHERE COD_RENDA_COMPROVADA = '0'
	GROUP BY COD_CLIENTE, DESC_ATIVIDADE_EMPREGO	
),
RENDA_DESCRICAO AS (
	SELECT
		R.COD_CLIENTE,
		MAX(COALESCE(ATIVIDADE_PRINCIPAL,R.DESC_ATIVIDADE_EMPREGO,' ')) AS ATIVIDADE_PRINCIPAL, 
		SUM(R.VALOR_RENDIMENTO) AS RENDA_DECLARADA,
        SUM(CASE WHEN R.COD_RENDA_COMPROVADA = '0' THEN 0 ELSE R.VALOR_RENDIMENTO END) AS RENDA_COMPROVADA	
	FROM RENDAS R LEFT JOIN ATIVIDADE_PRINCIPAL AP ON R.COD_CLIENTE = AP.COD_CLIENTE 
	GROUP BY R.COD_CLIENTE
)
SELECT DISTINCT * FROM RENDA_DESCRICAO