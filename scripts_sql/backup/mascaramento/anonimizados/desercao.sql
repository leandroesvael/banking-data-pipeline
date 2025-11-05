-- ------------------------------------------------------------------------------------------------------------
-- Gerencia de Analytics
-- Gestor Glaucio Muller
-- Criado em 01 fev 2025 -- Leandro Esvael
-- Utilizado no script
-- Alterado em --  -- por
-- Alteração..
-- ------------------------------------------------------------------------------------------------------------
SELECT 
	ID_CUSTOMER,
	CASE 
		WHEN COD_ALERTA = 1
		THEN 'BAIXA'
		WHEN COD_ALERTA = 2
		THEN 'MODERADA'
		WHEN COD_ALERTA = 3
		THEN 'ALTA'
	END AS DESERCAO	
FROM BIG.POS_DESERCAO_CLIENTE_BDQ
WHERE REF_DATE = (SELECT MAX(REF_DATE) FROM BIG.POS_DESERCAO_CLIENTE_BDQ)