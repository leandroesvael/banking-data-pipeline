-- ------------------------------------------------------------------------------------------------------------
-- Gerencia de Analytics
-- Gestor Glaucio Muller
-- Criado em 01 fev 2025 -- Leandro Esvael
-- Utilizado no script
-- Alterado em --  -- por
-- OBS: BIG.POS_PROPENSAO_CLV_CLI_PROD_BDQ EH A TABELA REFERENCIA DE DATA DO BDQ. SEGUNDO RESPONSVAEIS, A MESMA EH A ULTIMA A RODAR
-- ------------------------------------------------------------------------------------------------------------

WITH DATAS_CALENDARIO AS (
SELECT 
	MAX(CASE WHEN c.ULT_PCD = 'S' THEN c.DATA_REFERENCIA END) DATA_PCD,
	MAX(CASE WHEN c.ULT_PCM = 'S' THEN c.DATA_REFERENCIA END) DATA_PCM	
FROM BIG.CALENDARIO c 
WHERE c.ULT_PCD = 'S' OR c.ULT_PCM = 'S'
)
,BDQ AS (
	SELECT MAX(DATA_REFERENCIA) AS DATA_BDQ FROM BIG.POS_PROPENSAO_CLV_CLI_PROD_BDQ 
)
SELECT 
	to_char(C.DATA_PCD,'yyyy-mm-dd') AS DATA_PCD,
	to_char(DATA_PCM,'yyyy-mm-dd') AS DATA_PCM,
	to_char((SELECT DATA_BDQ FROM BDQ),'yyyy-mm-dd') AS DATA_BDQ
FROM DATAS_CALENDARIO C
