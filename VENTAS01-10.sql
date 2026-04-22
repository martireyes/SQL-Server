SELECT '003-Villa Morra' AS sucursal,CAST([DOB] AS DATE) AS fecha,[Cajero] AS cajero,[Cajero] AS nom_cajero,1AS ord,'VENTASISTEMA' AS tit,SUM(VentaTotal) AS monto FROM DBFISCAL.DBO.HINVOICE
WHERE DOB = '2023-10-01'
GROUP BY DOB, Cajero
ORDER BY Fecha