SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Jorge Luis Rodríguez
-- Create date: 19-11-2019
-- Description:	Cambia la cama en la cual está internado el paciente. El cambio se produce dentro del quirófano, de una cama a otra del mismo servicio.
-- =============================================
CREATE PROCEDURE tc_CamasCambio_Quirofano
	@id_cama_actual int = null,
	@id_cama_destino int = null,
	@id_orden_global int = null,
	@cod_usuario int = null,
	@mensaje varchar(255) OUTPUT
AS
BEGIN
	SET NOCOUNT ON;

    if(@id_cama_actual is null) or (@id_cama_destino is null) or (@id_orden_global is null) or (@cod_usuario is null)
		begin
			select @mensaje = 'Faltan parámetros obligatorios'
			return 0
		end
	else
		begin
			declare 
				@men varchar(255),
				@cama_en_aislamiento int,
				@cama_virtual int,
				@estado_cambio int = null, --  0= no se realizó el cambio de cama; 1 = solo se liberó la cama actual; 2 = se cambió el paciente a la cama destino.
				@fec datetime,
				@id_hab_actual int,
				@hc int,
				@cama varchar(50) = null,
				@cama_destino varchar(50) = null,
				@nombre_paciente varchar(255) = null,
				@titulo varchar(255) = null,
				@texto varchar(255) = null

			set @estado_cambio = 0
			set @fec = GETDATE()
			select @cama_en_aislamiento = cama_en_aislamiento, @cama_virtual = virtual, @id_hab_actual = id_habitacion, @hc = hc, @cama = cama from camas where id_cama = @id_cama_actual
			select @nombre_paciente = Apellido + ', ' + Nombre from BIOCOM.dbo.Pacientes where [Nro Historia Clínica] = @hc

			--  ACTUALIZO LA CAMA ACTUAL
			-- si la cama es virtual, entonces pongo cama_en_aislamiento = 0
			if(@cama_virtual = 1)
				begin
					update camas set 
						id_orden_global = 0, 
						hc = NULL,
						id_estado = 1, -- tendrá este estado hasta que se actualize el estado de la cama con el procedimiento almacenado tc_ActualizarEstadoCamas
						limpia = 0,
						cama_en_aislamiento = 0
					where
						id_cama = @id_cama_actual
				end
			else
				begin
					update camas set 
						id_orden_global = 0, 
						hc = NULL,
						id_estado = 1, -- tendrá este estado hasta que se actualize el estado de la cama con el procedimiento almacenado tc_ActualizarEstadoCamas
						limpia = 0
					where
						id_cama = @id_cama_actual
				end

			if(@@ROWCOUNT = 1)
				begin
					set @estado_cambio = 1 -- cama actual liberada.

					-- Registro en la Bitácora de la cama actual la salida del paciente.
					EXEC tc_BitacoraCama_registrar
						@fecha = @fec,
						@id_cama = @id_cama_actual,
						@id_evento = 3,
						@cod_usuario = @cod_usuario,
						@id_orden_global = @id_orden_global,
						@mensaje = @men OUTPUT

					-- actualizo el estado de la cama actual
					EXEC tc_ActualizarEstadoCamas @id_hab = @id_hab_actual, @id_usuario = @cod_usuario	

					--  ACTUALIZO LA CAMA DESTINO
					update camas set 
						id_orden_global = @id_orden_global, 
						hc = @hc,
						id_estado = 2,
						limpia = 0,
						cama_en_aislamiento = @cama_en_aislamiento -- toma la condicion de aislamiento de la cama_actual
					where
						id_cama = @id_cama_destino

					if(@@ROWCOUNT = 1)
						begin
							set @estado_cambio = 2
							-- Actualizo el estado de la cama de destino de Biocom - La pongo Ocupada
							EXEC BIOCOM.dbo.EstadoDeCamaActualizar
								@IdCama = @id_cama_destino,
								@IDEstadoNoBiocom = 2

							-- Registro en la Bitácora de la cama de destino el ingreso del paciente.
							EXEC tc_BitacoraCama_registrar
								@fecha = @fec,
								@id_cama = @id_cama_destino,
								@id_evento = 4,
								@cod_usuario = @cod_usuario,
								@id_orden_global = @id_orden_global,
								@mensaje = @men OUTPUT

							-- Envío notificación a Admisión
							set @cama_destino = (select cama from camas where id_cama = @id_cama_destino)
							set @titulo = 'Cambio de cama realizado'
							set @texto = 'El paciente ' + @nombre_paciente + ' fue cambiado a la cama ' + @cama_destino
							insert into notificaciones2 (fecha,destinatario,titulo,texto,leida) values (GETDATE(),7,@titulo,@texto,0)
						end

					if(@estado_cambio = 0)
						begin
							select @mensaje = 'El paciente no fue cambiado de cama'
						end

					if(@estado_cambio = 1)
						begin
							select @mensaje = 'La cama '+ @cama +' fue liberada pero no fue posible ingresar al paciente en la cama ' + @cama_destino
						end

					if(@estado_cambio = 2)
						begin
							select @mensaje = 'El paciente fue cambiado correctamente de la cama '+@cama+' a la cama ' + @cama_destino
						end
					return @estado_cambio
				end
			else
				begin
					select @mensaje = 'El paciente no pudo ser cambiado de cama en el sistema Tablero de Camas'
					return 0
				end

		end
END
GO
