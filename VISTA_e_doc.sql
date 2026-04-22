USE [bd_vienesa]
GO

/****** Object:  View [dbo].[e_doc]    Script Date: 30/9/2023 04:41:06 ******/
SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO

CREATE VIEW [dbo].[e_doc]
AS
SELECT        TOP (100) a.CODIGOPK, a.FISCAL, a.TIPO, a.FECHA, a.HORA, a.CHECKNUMB, a.CHECKID, a.CLIERUC, a.CLIENOM, a.CODSUC, a.TIMBRADO, a.CAJERO, a.TURNO, a.CAJA, a.CODMONEDA, a.MONTO, a.PDTO, a.ITEMS, a.ESTADO, a.CDC, a.EDOC_ID,
b.ReferenceInvoiceNo, c.CDC as cdcf 
FROM            dbo.CabeceraVenta AS a
left join (select * from [DBFISCAL].[dbo].[Invoice] where DOB >'2023-09-27' union all select * from [DBFISCAL].[dbo].[hInvoice] where DOB >'2023-09-27') as b on a.CHECKID=b.CheckID 
left join (select * from dbo.CabeceraVenta where TIPO=1 and fecha>'2023-09-27') as c on b.ReferenceInvoiceNo=c.FISCAL 
WHERE    (a.ITEMS = (select count(*) from dbo.DetalleVenta where FK_CabeceraVenta=a.CODIGOPK)) and    (a.ESTADO = 'V') AND (ISNULL(a.FISCAL, N'X') <> 'X') AND (a.FECHA > '2023-09-27') AND (LEN(a.FISCAL) > 0) AND (ISNULL(a.CDC, N'X') = 'X')

GO