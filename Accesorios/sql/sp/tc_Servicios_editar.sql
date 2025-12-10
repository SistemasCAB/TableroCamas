SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Jorge Luis Rodríguez
-- Create date: 27-05-2019
-- Description:	Modifica un servicio
-- =============================================
CREATE PROCEDURE tc_Servicios_editar
	@id_servicio int = null,
	@nombreServicio varchar(255) = null,
	@mensaje varchar(255) OUTPUT
AS
BEGIN

	SET NOCOUNT ON;

    if(@id_servicio is null) or (@nombreServicio is null)
		begin
			select @mensaje = 'Faltan parámetros obligatorios'
			return 0
		end
	else
		begin
			if(exists(select * from tc_Servicios where id_servicio <> @id_servicio and nombreServicio = @nombreServicio))
				begin
					select @mensaje = 'ERROR: Servicio duplicado. Ya existe un servicio con el nombre ' + @nombreServicio
					return 0
				end
			else
				begin
					update tc_Servicios set nombreServicio = @nombreServicio where id_servicio = @id_servicio
					if(@@ROWCOUNT = 1)
						begin
							select @mensaje = 'El servicio se modificó correctamente'
							return 1
						end
					else
						begin
							select @mensaje = 'ERROR: El servicio no pudo ser modificado'
							return 0
						end
				end
		end
END
GO
