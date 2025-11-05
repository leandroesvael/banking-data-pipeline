-- ------------------------------------------------------------------------------------------------------------
-- Gerencia de Analytics
-- Gestor Glaucio Muller
-- Criado em 01 fev 2025 -- Leandro Esvael
-- Utilizado no script
-- Alterado em 07 jul 2025 por Leonardo Dornelles
-- Alteração..
-- ------------------------------------------------------------------------------------------------------------

WITH risco AS ( -- Tabela para apresentar o risco do cliente
	SELECT 
		ID_CUSTOMER,
		RISCO_ATUAL,
		LIM_LC_ATUAL,
		LIMITE_CALCULADO_ATUAL,
		LIMITE_MAXIMO_ATUAL,
		LIMITE_CARTAO_ATUAL
	FROM big.RISCO_ATUAL_BRM 
	WHERE REF_DATE = date'{data_pcm}' -- PEGAR APENAS DATA REFERENCIA MAIS RECENTE
	)
SELECT 
		ID_CUSTOMER,
		COALESCE(TO_CHAR(RISCO_ATUAL), 'NAO_CALCULADO') AS RISCO_ATUAL, -- SE FOR CALCULADO RISCO, MOSTRAR RISCO, SE NÃO, MOSTRAR "NAO_CALCULADO"
		LIM_LC_ATUAL,
		LIMITE_CALCULADO_ATUAL,
		LIMITE_MAXIMO_ATUAL,
		LIMITE_CARTAO_ATUAL
FROM risco