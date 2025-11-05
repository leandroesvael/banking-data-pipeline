SELECT DISTINCT
	COD_CLIENTE,
	'S' AS IND_FOLHA_INSS
	
FROM BIG.FOLHA_INSS  
WHERE
    TIPO_BENEFICIO = 'P'
    AND ESPECIE_BENEFICIO IN (
        '087', '088', '001', '002', '003', '004', '005', '006', '007', '008',
        '019', '020', '021', '022', '023', '024', '026', '027', '028', '029',
        '033', '034', '037', '038', '041', '042', '043', '044', '045', '046',
        '049', '051', '052', '054', '055', '056', '057', '058', '059', '060',
        '072', '078', '081', '082', '083', '084', '089', '092', '093', '096'
    )
    AND VALOR_PAGO > 0       
    AND COD_CLIENTE <> '00000000000000'
    AND DATA_REFERENCIA =  date'{data_pcm}'