SELECT [suc],[nsuc],[caja],[nro],[fecha],[cajero],[turno],[tc_dolar],[tc_euro],[tc_real]
,[tc_peso],[tot_venta],[tot_rec],[tot_manual],[tot_pago],cajero AS nom_cajero
FROM [KronSA].[dbo].[caja_cab]
WHERE fecha > '2024-01-31'
ORDER BY suc,fecha