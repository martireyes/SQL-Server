SELECT a.[suc],a.[caja],a.[nro],a.[item],a.[tipo],a.[nrod],a.[entidad],a.[monto],a.[op],b.fecha
FROM [KronSA].[dbo].[caja_val] a
INNER JOIN [KronSA].[dbo].[caja_cab] b
ON a.suc=b.suc AND a.caja=b.caja AND a.nro=b.nro
WHERE fecha > '2024-01-31'
ORDER BY suc, fecha