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
		REF_DATE, ID_CUSTOMER, COD_CONTRATO
	FROM DW.TB_CUSTOMER_BALANCE 
	WHERE ID_ACCOUNT IN ('30140044')   
		AND REF_DATE >= ADD_MONTHS(date'{data_pcm}',-11) --ULTIMOS 12 MESES
	    AND FLAG_PF ='F'
	    AND SITUACAO_OPER= '1' 	
	GROUP BY REF_DATE, ID_CUSTOMER, COD_CONTRATO
) 
	SELECT
		ID_CUSTOMER,		
		COUNT(DISTINCT(COD_CONTRATO)) AS QTD_CONTRATOS,
		'S' AS USED_PRODUCT_D_12M
	FROM CRED1_MENSAL   	
	GROUP BY ID_CUSTOMER