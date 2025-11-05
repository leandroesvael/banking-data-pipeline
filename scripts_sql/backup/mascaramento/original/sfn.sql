-- ------------------------------------------------------------------------------------------------------------
-- Gerencia de Analytics
-- Gestor Glaucio Muller
-- Criado em 07 de  2025 -- Leandro Esvael
-- Utilizado no script
-- Alterado em 
-- Alteração..
-- ------------------------------------------------------------------------------------------------------------
		
WITH SFN AS (
    SELECT 
        DATA_REFERENCIA, 
        LPAD(MIOLO_CPF_CNPJ,14,'0') AS COD_CLIENTE,
        COD_MODALIDADE,
        VLR_VENCIDO,
        VLR_VINCENDO, 
        MIOLO_CPF_CNPJ
    FROM BIG.OPERACAO_SFN_BMZ    
),
ULTIMA_DATA AS (
    SELECT MAX(DATA_REFERENCIA) AS DATA_MAXIMA FROM SFN
),
PRIMEIRA_DATA AS (
    SELECT     
        COD_CLIENTE,  
        MAX(CASE 
            WHEN DATA_REFERENCIA = (SELECT DATA_MAXIMA FROM ULTIMA_DATA) AND VLR_VENCIDO > 0 
            THEN 'S' ELSE 'N' 
        END) AS IND_VALOR_VENCIDO,
        MIN(CAST(DATA_REFERENCIA AS DATE)) AS PRIMEIRA_DATA,
        MONTHS_BETWEEN(SYSDATE, MIN(CAST(DATA_REFERENCIA AS DATE))) AS MESES_NO_SISBACEN
    FROM SFN
    GROUP BY COD_CLIENTE
)
SELECT 
    COD_CLIENTE,
    IND_VALOR_VENCIDO,
    ROUND(MESES_NO_SISBACEN) AS MESES_NO_SISBACEN,
    CASE 
        WHEN MESES_NO_SISBACEN BETWEEN 0 AND 6 THEN '0 a 6 meses'
        WHEN MESES_NO_SISBACEN BETWEEN 7 AND 12 THEN '7 a 12 meses'
        WHEN MESES_NO_SISBACEN BETWEEN 13 AND 18 THEN '13 a 18 meses'
        WHEN MESES_NO_SISBACEN BETWEEN 19 AND 24 THEN '19 a 24 meses'
        ELSE 'Mais de 24 meses'
    END AS FAIXA_TEMPO_SFN    
FROM PRIMEIRA_DATA 