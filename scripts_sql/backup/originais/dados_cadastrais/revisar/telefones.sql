--telefones
SELECT 
    t.cod_cliente, tt.desc_tipo_telefone, (t.cod_area || t.numero_telefone) AS telefone,
    ROW_NUMBER() OVER (PARTITION BY t.cod_cliente ORDER BY t.cod_tipo_telefone, t.cod_telefone desc) AS ordem
FROM big.telefone_cliente_bal t  
	LEFT JOIN big.tipo_telefone_bal tt ON t.cod_tipo_telefone = tt.cod_tipo_telefone	
WHERE tt.desc_tipo_telefone IN ('CELULAR') AND DATA_REFERENCIA = date'{data_pcm}'--(SELECT MAX(DATA_REFERENCIA) FROM big.telefone_cliente_bal)
