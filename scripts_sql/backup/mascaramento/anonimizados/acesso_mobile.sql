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
        ID_CUSTOMER,
        CASE 
            WHEN TRUNC(REF_DATE) = TRUNC(SYSDATE) - 1 THEN 1
            WHEN TRUNC(REF_DATE) >= TRUNC(SYSDATE) - 6 THEN 2
            WHEN TRUNC(REF_DATE) >= TRUNC(SYSDATE) - 14 THEN 3
            WHEN TRUNC(REF_DATE) >= TRUNC(SYSDATE) - 30 THEN 4
            WHEN TRUNC(REF_DATE) >= TRUNC(SYSDATE) - 180 THEN 5
            ELSE 6
        END AS PRIORIDADE_ACESSO
    FROM BIG.V_REMOTEBANKING 
    WHERE REF_DATE > ADD_MONTHS(TRUNC(SYSDATE), -7)
    	AND FLAG_PF = 'F'
),
MINIMO_ACESSO AS (
    SELECT 
        ID_CUSTOMER,
        MIN(PRIORIDADE_ACESSO) AS ULTIMO_ACESSO
    FROM acessos_priorizados
    GROUP BY ID_CUSTOMER
)
SELECT 
    ID_CUSTOMER, 
    CASE
        WHEN ULTIMO_ACESSO = 1 THEN 'Acessou ontem'
        WHEN ULTIMO_ACESSO = 2 THEN 'Acessou nos ultimos 7 dias'
        WHEN ULTIMO_ACESSO = 3 THEN 'Acessou nos ultimos 15 dias'
        WHEN ULTIMO_ACESSO = 4 THEN 'Acessou nos ultimos 30 dias'
        WHEN ULTIMO_ACESSO = 5 THEN 'Acessou nos ultimos 180 dias'
        ELSE 'Sem acesso nos ultimos 6 meses'
    END AS ACESSO_APP
FROM MINIMO_ACESSO