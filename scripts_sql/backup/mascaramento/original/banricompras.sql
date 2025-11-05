-- ------------------------------------------------------------------------------------------------------------
-- Gerencia de Analytics
-- Gestor Glaucio Muller
-- Criado em 01 fev 2025 -- Leandro Esvael
-- Utilizado no script
-- Alterado em 03 jul 2025 por Leonardo Dornelles
-- Alteração..
-- ------------------------------------------------------------------------------------------------------------
SELECT
    COD_CLIENTE,
    MAX(CASE 
        WHEN DATA_REFERENCIA >= (DATE '{data_pcd}' - 90)
             AND COD_PRODUTO = 1
             AND COD_CONTA_BIB IN ('68000031','68000032','68000020')
        THEN 'S'
        ELSE 'N'
    END) AS BANRI_PRE_UTILIZADO_90D
FROM BIG.REDE_COMERCIAL RC
GROUP BY COD_CLIENTE