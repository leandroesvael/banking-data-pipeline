-- ------------------------------------------------------------------------------------------------------------
-- Gerencia de Analytics
-- Gestor Glaucio Muller
-- Criado em 07 de  2025 -- Leandro Esvael
-- Utilizado no script
-- Alterado em 
-- Alteração..
-- ------------------------------------------------------------------------------------------------------------
	
SELECT 
	LPAD(MIOLO_CPF_CNPJ,14,'0') as COD_CLIENTE,
	SFN.*,
	MB.DESCR_MODALIDADE 
FROM big.OPERACAO_SFN_BMZ SFN	
	LEFT JOIN BIG.MODALIDADE_BMZ MB ON SFN.COD_MODALIDADE = MB.COD_MODALIDADE 
WHERE DATA_REFERENCIA = ADD_MONTHS(date'{data_pcm}',-1) 
 	AND IND_PESSOA_FISCAL ='F'