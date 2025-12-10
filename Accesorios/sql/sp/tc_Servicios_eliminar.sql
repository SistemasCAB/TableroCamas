SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Jorge Luis Rodríguez
-- Create date: 27-05-2019
-- Description:	Elimina un servicio
-- =============================================
CREATE PROCEDURE tc_Servicios_eliminar
	@id_servicio int = null,
	@mensaje varchar(255) OUTPUT
AS
BEGIN
	SET NOCOUNT ON;

    if(@id_servicio is null)
		begin
			select @mensaje = 'Faltan parámetros obligatorios'
			return 0
		end
	else
		begin
			-- verifico que no haya alertas pendientes para este servicio.
			if(exists(select * from tc_Alertas where 	leida = 0 and id_tipoAlerta in (select id_tipoAlerta from tc_ServiciosTiposAlertas where id_servicio = @id_servicio)))
				begin
					select @mensaje = 'ERROR: No puede eliminar el servicio porque tienen alertas pendientes'
					return 0
				end
			else
				begin
					delete from tc_Servicios where id_servicio = @id_servicio
					if(@@ROWCOUNT = 1)
						begin
							select @mensaje = 'El servicio fue eliminado'
							return 1
						end
					else
						begin
							select @mensaje = 'Ha ocurrido unproblema que impide que el servicio sea eliminado'
							return 0
						end
				end
		end
END
GO
