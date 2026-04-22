SELECT CONCAT('003-',[Suc]) AS sucursal,CAST([Fecha] AS DATE) AS fecha,[Cajero] AS cajero,[Cajero] AS nom_cajero,1AS ord,'VENTASISTEMA' AS tit,CAST(SUM(VentaTotal) AS INT) AS monto FROM [KronSA].[dbo].[Ventas] WHERE FECHA between '2024-02-01' AND '2024-02-25'
GROUP BY Suc, Fecha, Cajero
UNION ALL
SELECT CONCAT('004-',[Suc]) AS sucursal,CAST([Fecha] AS DATE) AS fecha,[Cajero] AS cajero,[Cajero] AS nom_cajero,1AS ord,'VENTASISTEMA' AS tit,CAST(SUM(VentaTotal) AS INT) AS monto FROM [10.1.1.2\SQLEXPRESS].[KronSA].[dbo].[Ventas] WHERE FECHA between '2024-02-01' AND '2024-02-25'
GROUP BY Suc, Fecha, Cajero
UNION ALL
SELECT CONCAT('002-',[Suc]) AS sucursal,CAST([Fecha] AS DATE) AS fecha,[Cajero] AS cajero,[Cajero] AS nom_cajero,1AS ord,'VENTASISTEMA' AS tit,CAST(SUM(VentaTotal) AS INT) AS monto FROM [10.1.2.2\SQLEXPRESS].[KronSA].[dbo].[Ventas] WHERE FECHA between '2024-02-01' AND '2024-02-25'
GROUP BY Suc, Fecha, Cajero
UNION ALL
SELECT CONCAT('001-',[Suc]) AS sucursal,CAST([Fecha] AS DATE) AS fecha,[Cajero] AS cajero,[Cajero] AS nom_cajero,1AS ord,'VENTASISTEMA' AS tit,CAST(SUM(VentaTotal) AS INT) AS monto FROM [10.1.3.2\SQLEXPRESS].[KronSA].[dbo].[Ventas] WHERE FECHA between '2024-02-01' AND '2024-02-25'
GROUP BY Suc, Fecha, Cajero
UNION ALL
SELECT CONCAT('006-',[Suc]) AS sucursal,CAST([Fecha] AS DATE) AS fecha,[Cajero] AS cajero,[Cajero] AS nom_cajero,1AS ord,'VENTASISTEMA' AS tit,CAST(SUM(VentaTotal) AS INT) AS monto FROM [10.1.4.2\SQLEXPRESS].[KronSA].[dbo].[Ventas] WHERE FECHA between '2024-02-01' AND '2024-02-25'
GROUP BY Suc, Fecha, Cajero
UNION ALL
SELECT CONCAT('007-',[Suc]) AS sucursal,CAST([Fecha] AS DATE) AS fecha,[Cajero] AS cajero,[Cajero] AS nom_cajero,1AS ord,'VENTASISTEMA' AS tit,CAST(SUM(VentaTotal) AS INT) AS monto FROM [10.1.5.2\SQLEXPRESS].[KronSA].[dbo].[Ventas] WHERE FECHA between '2024-02-01' AND '2024-02-25'
GROUP BY Suc, Fecha, Cajero
UNION ALL
SELECT CONCAT('008-',[Suc]) AS sucursal,CAST([Fecha] AS DATE) AS fecha,[Cajero] AS cajero,[Cajero] AS nom_cajero,1AS ord,'VENTASISTEMA' AS tit,CAST(SUM(VentaTotal) AS INT) AS monto FROM [10.1.6.2\SQLEXPRESS].[KronSA].[dbo].[Ventas] WHERE FECHA between '2024-02-01' AND '2024-02-25'
GROUP BY Suc, Fecha, Cajero
UNION ALL
SELECT CONCAT('009-',[Suc]) AS sucursal,CAST([Fecha] AS DATE) AS fecha,[Cajero] AS cajero,[Cajero] AS nom_cajero,1AS ord,'VENTASISTEMA' AS tit,CAST(SUM(VentaTotal) AS INT) AS monto FROM [10.1.7.2\SQLEXPRESS].[KronSA].[dbo].[Ventas] WHERE FECHA between '2024-02-01' AND '2024-02-25'
GROUP BY Suc, Fecha, Cajero
UNION ALL
SELECT CONCAT('010-',[Suc]) AS sucursal,CAST([Fecha] AS DATE) AS fecha,[Cajero] AS cajero,[Cajero] AS nom_cajero,1AS ord,'VENTASISTEMA' AS tit,CAST(SUM(VentaTotal) AS INT) AS monto FROM [10.1.8.2\SQLEXPRESS].[KronSA].[dbo].[Ventas] WHERE FECHA between '2024-02-01' AND '2024-02-25'
GROUP BY Suc, Fecha, Cajero
UNION ALL
SELECT CONCAT('011-',[Suc]) AS sucursal,CAST([Fecha] AS DATE) AS fecha,[Cajero] AS cajero,[Cajero] AS nom_cajero,1AS ord,'VENTASISTEMA' AS tit,CAST(SUM(VentaTotal) AS INT) AS monto FROM [10.1.9.8\SQLEXPRESS].[KronSA].[dbo].[Ventas] WHERE FECHA between '2024-02-01' AND '2024-02-25'
GROUP BY Suc, Fecha, Cajero
UNION ALL
SELECT CONCAT('013-',[Suc]) AS sucursal,CAST([Fecha] AS DATE) AS fecha,[Cajero] AS cajero,[Cajero] AS nom_cajero,1AS ord,'VENTASISTEMA' AS tit,CAST(SUM(VentaTotal) AS INT) AS monto FROM [10.1.12.2\SQLEXPRESS].[KronSA].[dbo].[Ventas] WHERE FECHA between '2024-02-01' AND '2024-02-25'
GROUP BY Suc, Fecha, Cajero
UNION ALL
SELECT CONCAT('015-',[Suc]) AS sucursal,CAST([Fecha] AS DATE) AS fecha,[Cajero] AS cajero,[Cajero] AS nom_cajero,1AS ord,'VENTASISTEMA' AS tit,CAST(SUM(VentaTotal) AS INT) AS monto FROM [10.1.13.2\SQLEXPRESS].[KronSA].[dbo].[Ventas] WHERE FECHA between '2024-02-01' AND '2024-02-25'
GROUP BY Suc, Fecha, Cajero
UNION ALL
SELECT CONCAT('016-',[Suc]) AS sucursal,CAST([Fecha] AS DATE) AS fecha,[Cajero] AS cajero,[Cajero] AS nom_cajero,1AS ord,'VENTASISTEMA' AS tit,CAST(SUM(VentaTotal) AS INT) AS monto FROM [10.1.14.2\SQLEXPRESS].[KronSA].[dbo].[Ventas] WHERE FECHA between '2024-02-01' AND '2024-02-25'
GROUP BY Suc,Fecha,Cajero
ORDER BY sucursal