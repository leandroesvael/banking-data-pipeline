-- ------------------------------------------------------------------------------------------------------------
-- Gerencia de Analytics
-- Gestor Glaucio Muller
-- Criado em 01 fev 2025 -- Leandro Esvael
-- Utilizado no script
-- Alterado em 07 jul 2025 por Leonardo Dornelles
-- Alteração..
-- ------------------------------------------------------------------------------------------------------------

SELECT
    ID_CUSTOMER,    
    MAX(COD_MATURIDADE_DIGITAL) AS COD_MATURIDADE_DIGITAL,
    MAX(TRIM(CLASSIFICACAO_VULNERABILIDADE)) AS VULNERABILIDADE -- A CLASSIFICACAO_VUNERABILIDADE TEM UM ESPAÇO NAS PALAVRAS MENORES QUE "BAIXISSIMO", POR ISSO TEM UM TRIM
FROM DW.TB_CUSTOMERS_VULNERAVEL_BRM 
WHERE
    FLAG_PF = 'F'
    AND REF_DATE = (SELECT MAX(REF_DATE) FROM DW.TB_CUSTOMERS_VULNERAVEL_BRM) --date'{data_pcm}' -- PEGAR APENAS O PERFIL RECENTE DO CLIENTE
GROUP BY ID_CUSTOMER
