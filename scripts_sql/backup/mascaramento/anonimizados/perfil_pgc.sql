-- ------------------------------------------------------------------------------------------------------------
-- Gerencia de Analytics
-- Gestor Glaucio Muller
-- Criado em 01 fev 2025 -- Leandro Esvael
-- Utilizado no script
-- Alterado em 07 jul 2025 por Leonardo Dornelles
-- revisar o MAX(HS.DESCR_SEGMENTO_PGC) -- TEM MAIS DE 1?
-- -------------------------------------------------------
WITH cli AS ( -- Cliente e o segmento do cliente
SELECT ID_CUSTOMER,COD_SEGMENTO_PGC 
FROM BIG.POS_CLIENTE_SEGMENTO_PGC_BDQ 
WHERE REF_DATE = (SELECT MAX(REF_DATE) FROM BIG.POS_CLIENTE_SEGMENTO_PGC_BDQ)--date'{data_bdq}'
GROUP BY ID_CUSTOMER,COD_SEGMENTO_PGC
)
,perfil AS ( -- Lista de segmentos com descrição delas
SELECT DESCR_SEGMENTO_PGC AS PERFIL, COD_SEGMENTO_PGC
FROM BIG.HIST_SEGMENTO_PGC_BDQ 
WHERE REF_DATE = (SELECT MAX(REF_DATE) FROM BIG.HIST_SEGMENTO_PGC_BDQ)
GROUP BY DESCR_SEGMENTO_PGC, COD_SEGMENTO_PGC
)
SELECT c.ID_CUSTOMER, p.perfil -- Pegar o CPF do cliente e a descrição do perfil dele seguindo a lista de segmentos
FROM cli c LEFT JOIN perfil p ON c.COD_SEGMENTO_PGC = p.COD_SEGMENTO_PGC
GROUP BY c.ID_CUSTOMER, p.perfil

