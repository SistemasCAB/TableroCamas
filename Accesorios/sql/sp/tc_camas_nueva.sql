SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Jorge Luis Rodríguez
-- Create date: 29-05-2019
-- Description:	Agrega una cama
-- =============================================
CREATE PROCEDURE tc_camas_nueva
	@id_cama int = null, -- código de la cama en BD Biocom
	@id_habitación int = null,
	@cama varchar(50) = null,
	@id_estado int = null,
	@id_tipoInternacion int = null,
	@mensaje varchar(255) OUTPUT
AS
BEGIN
	SET NOCOUNT ON;

    if(@id_cama is null) or (@id_habitación is null) or (@cama is null) or (@id_estado is null) or (@id_tipoInternacion is null)
		begin
			select @mensaje = 'Faltan parámetros obligatorios'
			return 0
		end
	else
		begin
			if(exists(select * from camas where id_cama = @id_cama or cama = @cama))
				begin
					select @mensaje = 'CAMA DUPLICADA: Ya existe una cama con los datos ingresados.'
					return 0
				end
			else
				begin
					-- verifico que exista la habitación.
					if(exists(select * from habitaciones where id_habitacion = @id_habitación))
						begin
							-- verifico que exista el estado
							if(exists(select * from tc_CamasEstados where id_estado = @id_estado))
								begin
									-- verifico que exista el tipo de internación
									if(exists(select * from InternacionTipos where id_tipoInternacion = @id_tipoInternacion))
										begin
											insert into camas (id_cama, id_habitacion, cama, id_estado, id_tipo_internacion) values (@id_cama, @id_habitación, @cama, @id_estado, @id_tipoInternacion)
											if @@ROWCOUNT = 1
												begin
													select @mensaje = 'Se agregó una cama'
													return 1
												end
											else
												begin
													select @mensaje = 'Ha ocurrido un problema que impide que se agregue la cama'
													return 0
												end
										end
									else
										begin
											select @mensaje = 'No existe el tipo de internación ingresado.'
											return 0
										end
								end
							else
								begin
									select @mensaje = 'No existe el estado de cama ingresado.'
									return 0
								end
						end
					else
						begin
							select @mensaje = 'No existe la habitación ingresada.'
							return 0
						end
				end
		end
END
GO
