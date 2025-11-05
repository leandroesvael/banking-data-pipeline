SELECT 
	COD_CLIENTE,
	'S' IND_CARTAO_CREDITO -- Indicador de cartão ativo
FROM BIG.HIST_CARTAO_CLIENTE_BSS --JOIN BIG.CALENDARIO ON HIST_CARTAO_CLIENTE_BSS.DATA_REFERENCIA = DATA_MES_ATUAL 
WHERE IND_PESSOA_FISCAL ='F'  
	AND VLR_LIMITE_CARTAO > 0
	AND TIPO_PLASTICO = '01' -- Buscando cartões físicos (OUTROS TIPOS: 02 = Virtual, 03 = Wearables [Pulseiras por exemplo])
	AND HIST_CARTAO_CLIENTE_BSS.DATA_REFERENCIA = date'{data_pcd}' --Buscando o ultimo dia que foi feita a atualização dos dados diários
GROUP BY COD_CLIENTE