-- ------------------------------------------------------------------------------------------------------------
-- Gerencia de Analytics
-- Gestor Glaucio Muller
-- Criado em 
-- Utilizado no script
-- Alterado em 03 jul 2025 
-- Alteração..
-- ------------------------------------------------------------------------------------------------------------

SELECT 
	T0.DATA_REFERENCIA, 
    T1.SEQUENCIA_CLIENTE, 
	MIN(T0.IND_PESSOA_FISCAL) AS IND_PESSOA_FISCAL,
    SUM(T0.SALDO) AS SALDO_MEDIO_CREDOR
FROM BIG.SERVICO_CLI_MES T0,
	 BIG.RELACAO_CLIENTE T1
 WHERE (T0.DATA_REFERENCIA >= add_months(TO_DATE('{inicio_safra}','YYYYMMDD'), -5) AND
        T0.DATA_REFERENCIA <= TO_DATE('{fim_safra}','YYYYMMDD')) AND
        T0.IND_PESSOA_FISCAL = 'F' AND
        (T0.COD_CONTA_BIB = '16000025' OR T0.COD_CONTA_BIB = '16000000') AND
        T0.COD_CLIENTE = T1.COD_CLIENTE AND
        T0.IND_PESSOA_FISCAL = T1.TIPO_PESSOA_FISCAL
GROUP BY SEQUENCIA_CLIENTE, DATA_REFERENCIA
ORDER BY SEQUENCIA_CLIENTE, DATA_REFERENCIA


/*(WHERE (T0.DATA_REFERENCIA >= add_months(TO_DATE('{inicio_safra}','YYYYMMDD'), -5) AND
        T0.DATA_REFERENCIA <= TO_DATE('{fim_safra}','YYYYMMDD')) AND
        T0.IND_PESSOA_FISCAL = 'F' AND
        (T0.COD_CONTA_BIB = '16000025' OR T0.COD_CONTA_BIB = '16000000') AND
        T0.COD_CLIENTE = T1.COD_CLIENTE AND
        T0.IND_PESSOA_FISCAL = T1.TIPO_PESSOA_FISCAL
*/