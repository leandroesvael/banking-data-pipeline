-- ------------------------------------------------------------------------------------------------------------
-- Gerencia de Analytics
-- Gestor Glaucio Muller
-- Criado em 01 fev 2025 -- Leandro Esvael
-- Utilizado no script
-- Alterado em --  -- por
-- Alteração..
-- obs: date'{data_bdq}' gravar como variavel nao foi possivel pois as datas do
-- bdq estao descincronizadas
-- ------------------------------------------------------------------------------------------------------------

SELECT 
    COD_CLIENTE, VLR_CLV
FROM BIG.POS_CLV_CLIENTE_BDQ
WHERE DATA_REFERENCIA = (SELECT MAX(DATA_REFERENCIA) FROM BIG.POS_CLV_CLIENTE_BDQ)-- date'{data_bdq}'