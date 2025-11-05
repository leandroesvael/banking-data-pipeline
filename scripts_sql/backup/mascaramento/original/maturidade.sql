-- ------------------------------------------------------------------------------------------------------------
-- Gerencia de Analytics
-- Gestor Glaucio Muller
-- Criado em 01 fev 2025 -- Leandro Esvael
-- Utilizado no script
-- Alterado em --  -- por
-- Alteração..
-- ------------------------------------------------------------------------------------------------------------

with sequencia_cliente as (
    SELECT SEQUENCIA_CLIENTE , COD_CLIENTE FROM big.RELACAO_CLIENTE
)
,maturidade as (
SELECT
    COD_SEQ_CLIENTE,
    CASE 
	    WHEN MATURIDADE_DIGITAL = 1 THEN 'NAO DIGITAL'  
	    WHEN MATURIDADE_DIGITAL = 2 THEN 'INICIANTE' 
	    WHEN MATURIDADE_DIGITAL = 3 THEN 'DIGITAL'
	    WHEN MATURIDADE_DIGITAL = 4 THEN 'DIGITAL PRO'
	END AS MATURIDADE_DIGITAL
FROM BIO.POS_KPI_CLIENTE_MES 
WHERE IND_PESSOA_FISCAL = 'F' AND DATA_REFERENCIA = (SELECT MAX(DATA_REFERENCIA) FROM BIO.POS_KPI_CLIENTE_MES)--date'{data_bdq}'
)
select COD_CLIENTE, MATURIDADE_DIGITAL from maturidade m INNER JOIN sequencia_cliente s ON m.COD_SEQ_CLIENTE = s.SEQUENCIA_CLIENTE 