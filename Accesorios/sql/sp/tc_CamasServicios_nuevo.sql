SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Jorge Luis Rodríguez
-- Create date: 30-05-2019
-- Description:	Agrega una cama a un servicio
-- =============================================
CREATE PROCEDURE tc_CamasServicios_nuevo
	@id_servicio int = null,
	@id_cama int = null,
	@mensaje varchar(255) OUTPUT
AS
BEGIN
	SET NOCOUNT ON;

    if(@id_servicio is null) or (@id_cama is null)
		begin
			select @mensaje = 'Faltan parámetros obligatorios'
			return 0
		end
	else
		begin
			if(exists(select * from tc_CamasServicios where id_servicio = @id_servicio and id_cama = @id_cama))
				begin
					select @mensaje = 'Esta cama ya fue agregada a este servicio. No se realizó ninguna modificación'
					return 0
				end
			else
				begin
					insert into tc_CamasServicios (id_servicio, id_cama) values (@id_servicio, @id_cama)
					if(@@ROWCOUNT = 1)
						begin
							select @mensaje = 'Se agregró una cama al servicio indicado.'
							return 1
						end
					else
						begin
							select @mensaje = 'Ha ocurrido un problema que impide que se graben los datos.'
							return 0
						end
				end
		end
END
GO
