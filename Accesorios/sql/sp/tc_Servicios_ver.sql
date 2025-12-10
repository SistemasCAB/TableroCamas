SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Jorge Luis Rodríguez
-- Create date: 27-05-2019
-- Description:	Muestra todos los servicios
-- =============================================
ALTER PROCEDURE tc_Servicios_ver
	
AS
BEGIN
	SET NOCOUNT ON;

    select * from tc_Servicios order by nombreServicio
END
GO
