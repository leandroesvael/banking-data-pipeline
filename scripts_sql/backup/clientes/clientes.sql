-- ------------------------------------------------------------------------------------------------------------
-- Gerencia de Analytics
-- Gestor Glaucio Muller
-- Criado em 01 fev 2025 -- Leandro Esvael
-- Utilizado no script
-- Alterado em --  -- por
-- Alteração..
-- ------------------------------------------------------------------------------------------------------------
SELECT
    c.COD_CLIENTE,
    SEQUENCIA_CLIENTE,
    NOME_CLIENTE,
    IND_CLI_ATIVO_BANRISUL,
    IDADE,    
    SEXO,
    CIDADE,
    UF,       
    IND_SITUACAO_CADASTRO,
	COD_NIVEL_ESCOLARIDADE,
	PERFIL_CLIENTE AS COD_PERFIL
FROM BIG.CLIENTE c LEFT JOIN BIG.RELACAO_CLIENTE RC ON c.COD_CLIENTE = RC.COD_CLIENTE	
WHERE
    C.IND_PESSOA_FISCAL = 'F'    
    AND SISTEMA_ORIGEM_REGISTO <> 'BIG' 
    AND IND_CLI_ATIVO_BANRISUL = 'S'
	
	
