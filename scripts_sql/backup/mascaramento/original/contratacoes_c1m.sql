-- ------------------------------------------------------------------------------------------------------------
-- Gerencia de Analytics
-- Gestor Glaucio Muller
-- Criado em 01 fev 2025 -- Leandro Esvael
-- Utilizado no script
-- Alterado em --  -- por
-- Alteração..
-- obs: -- bibs: --32100083:LIMITES (BPV), --30140044:OPERAÇÕES
-- ------------------------------------------------------------------------------------------------------------

WITH CRED1_MENSAL AS (
	SELECT 
		DATA_REFERENCIA, COD_CLIENTE, COD_CONTRATO
	FROM BIG.V_POSICAO_CLI_MES 
	WHERE COD_CONTA IN ('30140044')   
		AND DATA_REFERENCIA >= ADD_MONTHS(date'{data_pcm}',-11) --ULTIMOS 12 MESES
	    AND IND_PESSOA_FISCAL ='F'
	    AND SITUACAO_OPER= '1' 	
	GROUP BY DATA_REFERENCIA, COD_CLIENTE, COD_CONTRATO
) 
	SELECT
		COD_CLIENTE,		
		COUNT(DISTINCT(COD_CONTRATO)) AS QTD_CONTRATOS,
		'S' AS CONTRATOU_C1M_12_M
	FROM CRED1_MENSAL   	
	GROUP BY COD_CLIENTE