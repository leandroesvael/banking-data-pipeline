-- ------------------------------------------------------------------------------------------------------------
-- Gerencia de Analytics
-- Gestor Glaucio Muller
-- Criado em 01 fev 2025 -- Leandro Esvael
-- Utilizado no script
-- Alterado em 03 jul 2025 por Leonardo Dornelles
-- Alteração..
-- ------------------------------------------------------------------------------------------------------------
SELECT
    ID_CUSTOMER,
    MAX(CASE 
        WHEN REF_DATE >= (DATE '{data_pcd}' - 90)
             AND COD_PRODUTO = 1
             AND ID_ACCOUNT_BIB IN ('68000031','68000032','68000020')
        THEN 'S'
        ELSE 'N'
    END) AS USED_PRODUCT_A_90D
FROM DW.TB_COMMERCIAL_NETWORK RC
GROUP BY ID_CUSTOMER