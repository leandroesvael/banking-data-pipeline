-- ------------------------------------------------------------------------------------------------------------
-- Gerencia de Analytics
-- Gestor Glaucio Muller
-- Criado em 01 fev 2025 -- Leandro Esvael
-- Utilizado no script
-- Alterado em --  -- por
-- Alteração..
-- ------------------------------------------------------------------------------------------------------------
SELECT 
	COD_CLIENTE,
	CASE 
		WHEN COD_ALERTA = 1
		THEN 'BAIXA'
		WHEN COD_ALERTA = 2
		THEN 'MODERADA'
		WHEN COD_ALERTA = 3
		THEN 'ALTA'
	END AS DESERCAO	
FROM BIG.POS_DESERCAO_CLIENTE_BDQ
WHERE DATA_REFERENCIA = (SELECT MAX(DATA_REFERENCIA) FROM BIG.POS_DESERCAO_CLIENTE_BDQ)