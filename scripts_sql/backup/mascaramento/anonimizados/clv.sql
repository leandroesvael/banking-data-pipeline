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
    ID_CUSTOMER, VLR_CLV
FROM BIG.POS_CLV_CLIENTE_BDQ
WHERE REF_DATE = (SELECT MAX(REF_DATE) FROM BIG.POS_CLV_CLIENTE_BDQ)-- date'{data_bdq}'