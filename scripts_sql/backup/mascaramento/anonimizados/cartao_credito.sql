SELECT 
	ID_CUSTOMER,
	'S' USED_PRODUCT_C -- Indicador de cartão ativo
FROM DW.TB_CREDIT_CARD_HISTORY --JOIN DW.TB_CALENDAR ON HIST_CARTAO_CLIENTE_BSS.REF_DATE = DATA_MES_ATUAL 
WHERE FLAG_PF ='F'  
	AND VLR_LIMITE_CARTAO > 0
	AND TIPO_PLASTICO = '01' -- Buscando cartões físicos (OUTROS TIPOS: 02 = Virtual, 03 = Wearables [Pulseiras por exemplo])
	AND HIST_CARTAO_CLIENTE_BSS.REF_DATE = date'{data_pcd}' --Buscando o ultimo dia que foi feita a atualização dos dados diários
GROUP BY ID_CUSTOMER