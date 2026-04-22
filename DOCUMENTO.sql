USE [E-FACTURY]
GO
ALTER VIEW [dbo].[DOCUMENTO_ELECTRONICO]
AS
SELECT --ROW_NUMBER() OVER (ORDER BY a.CODIGOPK) AS id,
       CODIGOPK AS id,
       'FE' AS dInfoEmi,
       CASE WHEN a.TIPO = '1' THEN '1' WHEN a.TIPO = '4' THEN '5' END AS iTiDE,
       CASE WHEN a.TIPO = '1' THEN 'FACTURA ELECTRONICA' WHEN a.TIPO = '4' THEN 'NOTA DE CREDITO ELECTRONICA' END AS dDesTiDE,
       '16210454' AS dNumTim,
       CAST(LEFT(a.FISCAL, 3) AS varchar) AS dEst,
       CAST(SUBSTRING(a.FISCAL, 5, 3) AS varchar)AS dPunExp,
       CAST(SUBSTRING(a.FISCAL, 9, 7) AS varchar) AS dNumDoc,
       'AA' AS dSerieNum,
       '2023-03-01' AS dFeIniT,
       CONCAT(a.FECHA, +'T' + a.HORA) AS dFeEmiDE,
       CASE WHEN c.CODFP = '16' THEN '12' ELSE '1' END AS iTipTra,
       CASE WHEN c.CODFP = '16' THEN 'VENTA DE CREDITO FISCAL' ELSE 'VENTA DE MERCADERIA' END AS dDesTipTra,
       '1' AS iTImp,
       'IVA' AS dDesTImp,
       'PYG' AS cMoneOpe,
       'GUARANI' AS dDesMoneOpe,
       '1' AS iCondAnt,
       'ANTICIPO GLOBAL' AS dDesCondAnt,
       CASE WHEN SUBSTRING(RIGHT(a.CLIERUC, 2), 1, 1) = '-' THEN '1' ELSE '2' END AS iNatRec,
       'B2C' AS iTiOpe,
       '' AS iTiContRec,
	   'PRY' AS cPaisRec,
	   'Paraguay' AS dDesPaisRe,
       CASE WHEN a.CLIERUC <> 'XXX' THEN SUBSTRING(a.CLIERUC, 0, CHARINDEX('-', a.CLIERUC)) ELSE '2' END AS dRucRec,
       CASE WHEN a.CLIERUC <> 'XXX' THEN SUBSTRING(a.CLIERUC, LEN(a.CLIERUC), 1) ELSE '2' END AS dDVRec,
       '' AS iTipIDRec,
       '' AS dDTipIDRec,
       '' AS dNumIDRec,
       a.CLIENOM AS dNomRec,
       '' AS dCelRec,
       '' AS dEmailRec,
       a.CLIERUC AS dCodCliente,
       '6' AS iIndPres,
       'OPERACION CICLICA' AS dDesIndPres,
       '1' AS iMotEmi,
       'DEVOLUCION' AS dDesMotEmi,
       '1' AS iCondOpe,
       'CONTADO' AS dDCondOpe,
       a.MONTO AS dTotGralOpe,
	   SUM(CASE WHEN b.CODIVA = '2' THEN CAST (a.MONTO AS INT) / 21 ELSE '0' END) AS dIVA5,
	   SUM(CASE WHEN b.CODIVA = '1' THEN CAST (a.MONTO AS INT) / 11 ELSE '0' END) AS dIVA10,
	   SUM(CASE WHEN b.CODIVA = '0' THEN '0' ELSE IIF (b.CODIVA = '1', CAST (a.MONTO AS INT) / 11, CAST (a.MONTO AS INT) / 21) END) AS dTotIVA,
	   SUM(CASE WHEN b.CODIVA = '2' THEN CAST (CAST (a.MONTO AS INT) / 1.05 AS INT) ELSE '0' END) AS dBaseGrav5,
	   SUM(CASE WHEN b.CODIVA = '1' THEN CAST (CAST (a.MONTO AS INT) / 1.1 AS INT) ELSE '0' END) AS dBaseGrav10,
	   SUM(CASE WHEN b.CODIVA = '0' THEN '0' ELSE IIF (b.CODIVA = '1', CAST (CAST (a.MONTO AS INT) / 1.1 AS INT), CAST (CAST (a.MONTO AS INT) / 1.05 AS INT)) END) AS dTBasGraIVA,
       SUM(CAST(a.MONTO AS INT)) AS dTotalGs
FROM   [bd_vienesa].[dbo].[CabeceraVenta] AS a
	   INNER JOIN
	   [bd_vienesa].[dbo].[DetalleVenta] AS b
       ON a.CODIGOPK = b.FK_CabeceraVenta
	   INNER JOIN
	   [bd_vienesa].[dbo].[FormaPago] AS c
       ON b.FK_CabeceraVenta = c.FK_CabeceraVenta
--WHERE a.FECHA >= '2023-03-01';
GROUP BY CODIGOPK, TIPO, FISCAL, FECHA, HORA, CODFP, CLIERUC, CLIENOM, MONTO, CODIVA
GO