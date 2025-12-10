SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Jorge Luis Rodríguez
-- Create date: 31-05-2019
-- Description:	Muestra un servicio específico
-- =============================================
CREATE PROCEDURE tc_Servicios_verUno
	@id_servicio int = null
AS
BEGIN
	SET NOCOUNT ON;

    select * from tc_Servicios where id_servicio =@id_servicio
END
GO
