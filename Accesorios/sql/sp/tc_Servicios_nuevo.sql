SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Jorge Luis Rodríguez
-- Create date: 27-05-2019
-- Description:	Ingresa un nuevo servicio
-- =============================================
CREATE PROCEDURE tc_Servicios_nuevo
	@nombreServicio varchar(255) = null,
	@mensaje varchar(255) OUTPUT
AS
BEGIN
	SET NOCOUNT ON;

	declare @idServicio int

    if(@nombreServicio is null)
		begin
			select @mensaje = 'Debe indicar el nombre del servicio'
			return 0
		end
	else
		begin
			if(exists(select * from tc_Servicios where nombreServicio = @nombreServicio))
				begin
					select @mensaje = 'ERROR: servicio duplicado. Ya existe un servicio con el nombre ' + @nombreServicio
					return 0
				end
			else
				begin
					insert into tc_Servicios (nombreServicio) values (@nombreServicio)
					set @idServicio = @@IDENTITY
					if(@idServicio > 0)
						begin
							select @mensaje = 'Se agregó el servicio ' + @nombreServicio
							return @idServicio
						end
					else
						begin
							select @mensaje = 'Ha ocurrido un problema que impide que se agregue este servicio'
							return 0
						end
				end
		end
END
GO
