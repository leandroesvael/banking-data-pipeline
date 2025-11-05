SELECT
	cod_cliente, 
	ID_USER,
	ID_AD 
FROM 
	big.mov_evento_btw btw 
INNER JOIN 
	big.cad_carteira_virtual_bae cvirt ON 
		LPAD(btw .ID_USER, 15, '0') = LPAD(cvirt.ID_CARTAO_VIRTUAL, 15, '0') -- lpad faz o preenchimento a esquerda com '0'
WHERE btw.data_referencia > date'2024-08-01'
	and IND_PESSOA_FISCAL = 'F'
	GROUP BY cod_cliente, ID_USER, ID_AD	
	
    