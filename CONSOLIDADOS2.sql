SELECT a.[suc],a.[caja],a.[nro],a.[tipo],a.[cantidad],a.[monto],a.[tit],b.fecha
FROM [KronSA].[dbo].[caja_cons] a
INNER JOIN [KronSA].[dbo].[caja_cab] b
ON a.suc=b.suc AND a.caja=b.caja AND a.nro=b.nro
WHERE fecha > '2024-01-31'
ORDER BY suc, fecha