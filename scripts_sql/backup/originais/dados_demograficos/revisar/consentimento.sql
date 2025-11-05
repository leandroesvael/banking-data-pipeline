-- ------------------------------------------------------------------------------------------------------------
-- Gerencia de Analytics
-- Gestor Glaucio Muller
-- Criado em 2025 -- Guilherme
-- Utilizado no script
-- Alterado em 07 jul 2025 por Leandro Esvael
-- Alteração..
-- ------------------------------------------------------------------------------------------------------------

SELECT
    COD_CLIENTE,
    CASE 
        WHEN DATA_REFERENCIA = (SELECT MAX(DATA_REFERENCIA) FROM BIG.RECEPT_CONSENTIMENTO_CLI_BTO)
             AND DATA_HORA_INCLUSAO <= SYSTIMESTAMP
             AND DATA_HORA_EXPIRACAO > SYSTIMESTAMP
             AND COD_SITUACAO_CONSENTIMENTO = 1
        THEN 'S'
        ELSE 'N'
    END AS IND_CONSENTIMENTO
FROM BIG.RECEPT_CONSENTIMENTO_CLI_BTO
GROUP BY COD_CLIENTE,
         DATA_REFERENCIA,
         DATA_HORA_INCLUSAO,
         DATA_HORA_EXPIRACAO,
         COD_SITUACAO_CONSENTIMENTO
