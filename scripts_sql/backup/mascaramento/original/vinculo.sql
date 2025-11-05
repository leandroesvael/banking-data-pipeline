-- ------------------------------------------------------------------------------------------------------------
-- Gerencia de Analytics
-- Gestor Glaucio Muller
-- Criado em 01 fev 2025 -- Leandro Esvael
-- Utilizado no script
-- Alterado em --  -- por
-- Alteração..
-- OBS: A TABELA TEM 3 DESCRICOES PARA O COD_PERFIL = 0; POR ESTE MOTIVO A QUERY MARCA COMO 'NAO IDENTIFICADO'
--
--	COD_PERFIL	VINCULO
--	0	NAO IDENTIFICADO
--	0	PESSOA JURIDICA
--	0	PESSOA FISICA
--- ------------------------------------------------------------------------------------------------------------
SELECT
	MAX(COD_PERFIL_RISCO) as COD_PERFIL,
	CASE
		WHEN COD_PERFIL_RISCO = 0 THEN 'NAO IDENTIFICADO'
		ELSE DESCR_PERFIL_RICSO
	END AS VINCULO
FROM BIG.TIPO_PERFIL_RISCO
GROUP BY
	CASE 
		WHEN COD_PERFIL_RISCO = 0 THEN 'NAO IDENTIFICADO'
		ELSE DESCR_PERFIL_RICSO
	END