-- ------------------------------------------------------------------------------------------------------------
-- Gerencia de Analytics
-- Gestor Glaucio Muller
-- Criado em 01 fev 2025 -- Leandro Esvael
-- Utilizado no script
-- Alterado em --  -- por
-- Alteração..
-- ------------------------------------------------------------------------------------------------------------

SELECT
    COD_CLIENTE,
    MAX(
        CASE  
            WHEN SITUACAO_PEDIDO_CARTAO_VIRTUAL IN ('P','A')
                 AND TIPO_PERFIL_CARTAO_VIRTUAL = 'C'
                 AND COD_TIPO_TOKEN_CARTAO_VIRTUAL IN ('0211', '0212', '0215', '0214', '0111')
            THEN 'S'
            ELSE 'N'
        END
    ) AS IND_CARTAO_VIRTUAL
FROM BIG.CAD_CARTEIRA_VIRTUAL_BAE 
GROUP BY COD_CLIENTE
