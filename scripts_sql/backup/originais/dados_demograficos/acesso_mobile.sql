-- ------------------------------------------------------------------------------------------------------------
-- Gerencia de Analytics
-- Gestor Glaucio Muller
-- Criado em 01 ago 2025 -- Leandro Esvael
-- Utilizado no script
-- Alterado em --  -- por
-- Alteração..
-- OBS: 
--- ------------------------------------------------------------------------------------------------------------
WITH acessos_priorizados AS (
    SELECT 
        COD_CLIENTE,
        CASE 
            WHEN TRUNC(DATA_REFERENCIA) = TRUNC(SYSDATE) - 1 THEN 1
            WHEN TRUNC(DATA_REFERENCIA) >= TRUNC(SYSDATE) - 6 THEN 2
            WHEN TRUNC(DATA_REFERENCIA) >= TRUNC(SYSDATE) - 14 THEN 3
            WHEN TRUNC(DATA_REFERENCIA) >= TRUNC(SYSDATE) - 30 THEN 4
            WHEN TRUNC(DATA_REFERENCIA) >= TRUNC(SYSDATE) - 180 THEN 5
            ELSE 6
        END AS PRIORIDADE_ACESSO
    FROM BIG.V_REMOTEBANKING 
    WHERE DATA_REFERENCIA > ADD_MONTHS(TRUNC(SYSDATE), -7)
    	AND IND_PESSOA_FISCAL = 'F'
),
MINIMO_ACESSO AS (
    SELECT 
        COD_CLIENTE,
        MIN(PRIORIDADE_ACESSO) AS ULTIMO_ACESSO
    FROM acessos_priorizados
    GROUP BY COD_CLIENTE
)
SELECT 
    COD_CLIENTE, 
    CASE
        WHEN ULTIMO_ACESSO = 1 THEN 'Acessou ontem'
        WHEN ULTIMO_ACESSO = 2 THEN 'Acessou nos ultimos 7 dias'
        WHEN ULTIMO_ACESSO = 3 THEN 'Acessou nos ultimos 15 dias'
        WHEN ULTIMO_ACESSO = 4 THEN 'Acessou nos ultimos 30 dias'
        WHEN ULTIMO_ACESSO = 5 THEN 'Acessou nos ultimos 180 dias'
        ELSE 'Sem acesso nos ultimos 6 meses'
    END AS ACESSO_APP
FROM MINIMO_ACESSO