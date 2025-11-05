-- ------------------------------------------------------------------------------------------------------------
-- Gerencia de Analytics
-- Gestor Glaucio Muller
-- Criado em 01 fev 2025 -- Leandro Esvael
-- Utilizado no script
-- Alterado em 07 jul 2025 por Leonardo Dornelles
-- Alteração..
-- ------------------------------------------------------------------------------------------------------------

SELECT
    COD_CLIENTE,    
    MAX(COD_MATURIDADE_DIGITAL) AS COD_MATURIDADE_DIGITAL,
    MAX(TRIM(CLASSIFICACAO_VULNERABILIDADE)) AS VULNERABILIDADE -- A CLASSIFICACAO_VUNERABILIDADE TEM UM ESPAÇO NAS PALAVRAS MENORES QUE "BAIXISSIMO", POR ISSO TEM UM TRIM
FROM BIG.CLIENTE_VULNERAVEL_BRM 
WHERE
    IND_PESSOA_FISCAL = 'F'
    AND DATA_REFERENCIA = (SELECT MAX(DATA_REFERENCIA) FROM BIG.CLIENTE_VULNERAVEL_BRM) --date'{data_pcm}' -- PEGAR APENAS O PERFIL RECENTE DO CLIENTE
GROUP BY COD_CLIENTE
