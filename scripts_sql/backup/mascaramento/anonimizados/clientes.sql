-- ------------------------------------------------------------------------------------------------------------
-- Gerencia de Analytics
-- Gestor Glaucio Muller
-- Criado em 01 fev 2025 -- Leandro Esvael
-- Utilizado no script
-- Alterado em --  -- por
-- Alteração..
-- ------------------------------------------------------------------------------------------------------------
SELECT
    c.ID_CUSTOMER,
    SEQUENCIA_CLIENTE,
    NAME_CUSTOMER,
    FLAG_ACTIVE,
    IDADE,    
    SEXO,
    CIDADE,
    UF,       
    IND_SITUACAO_CADASTRO,
	ID_EDUCATION_LEVEL,
	CUSTOMER_PROFILE AS COD_PERFIL
FROM DW.TB_CUSTOMERS c LEFT JOIN DW.TB_CUSTOMER_RELATION RC ON c.ID_CUSTOMER = RC.ID_CUSTOMER	
WHERE
    C.FLAG_PF = 'F'    
    AND SYSTEM_ORIGIN <> 'BIG' 
    AND FLAG_ACTIVE = 'S'
	
	
