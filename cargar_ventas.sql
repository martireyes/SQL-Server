USE [CAJAS]
GO

DECLARE	@return_value int

EXEC	@return_value = [dbo].[Ventas_Carga]
		@inicio = '2024-03-30',
		@fin = '2024-03-31'

SELECT	'Return Value' = @return_value

GO
