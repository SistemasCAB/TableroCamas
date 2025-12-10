SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Jorge Luis Rodríguez
-- Create date: 20-11-2019
-- Description:	Cambia a un paciente a una cama de quirófano.
-- Si @reservar = 1, la cama actual será reservada para el paciente.
-- Si @reservar = 0, la cama actual será puesta en estado de limpieza o reparación según corresponda, luego de lo cual quedará disponible. 
-- =============================================
CREATE PROCEDURE tc_enviarPacienteAQuirofano
	@id_cama_actual int = null,
	@id_cama_destino int = null,
	@id_orden_global int = null,
	@reservar int = null,
	@cod_usuario int = null,
	@mensaje varchar(255) OUTPUT
AS
BEGIN
	SET NOCOUNT ON;

    if(@id_cama_actual is null) or (@id_cama_destino is null) or (@id_orden_global is null) or (@reservar is null) or (@cod_usuario is null)
		begin
			select @mensaje = 'Faltan parámetros obligatorios'
			return 0
		end
	else
		begin
			declare
				@hc int = null,
				@cama_en_aislamiento int,
				@estado_cambio int = null, --  0= no se realizó el cambio de cama; 1 = solo se liberó la cama actual; 2 = se cambió el paciente a la cama destino.
				@fec datetime,
				@id_hab_actual int,
				@cama varchar(50) = null,
				@cama_destino varchar(50) = null,
				@nombre_paciente varchar(255) = null,
				@titulo varchar(255) = null,
				@texto varchar(255) = null,
				@men varchar(255),
				@motivo varchar(255) = null

			set @estado_cambio = 0
			set @fec = GETDATE()

			select @cama_en_aislamiento = cama_en_aislamiento, @id_hab_actual = id_habitacion, @hc = hc, @cama = cama from camas where id_cama = @id_cama_actual
			select @nombre_paciente = Apellido + ', ' + Nombre from BIOCOM.dbo.Pacientes where [Nro Historia Clínica] = @hc

			-- ACTUALIZO LA CAMA ACTUAL
			if(@reservar = 0) or (@reservar is null)  -- no reservar
				begin
					update camas set 
						id_orden_global = 0, 
						hc = NULL,
						id_estado = 1, -- tendrá este estado hasta que se actualize el estado de la cama con el procedimiento almacenado tc_ActualizarEstadoCamas
						limpia = 0
					where
						id_cama = @id_cama_actual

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
							set @texto = 'El paciente ' + @nombre_paciente + ' fue enviado a Quirófano, a la cama ' + @cama_destino
							insert into notificaciones2 (fecha,destinatario,titulo,texto,leida) values (@fec,7,@titulo,@texto,0)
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
					-- hago la reserva
					set @motivo = 'Reservada para '+ @nombre_paciente +' que ingresó a quirófano.'
					insert into tc_camasReservas (id_cama, fecha_reserva, motivo, reservada_por,hc) values (@id_cama_actual,@fec,@motivo, @cod_usuario,@hc)
					if(@@IDENTITY > 0)

					-- cambio el estado de la cama a reservada. 6
					update camas set id_estado = 6 where id_cama = @id_cama_actual
					-- actualizo el estado en Biocom
					EXEC BIOCOM.dbo.EstadoDeCamaActualizar
						@IdCama = @id_cama_actual,
						@IDEstadoNoBiocom = 6 -- cama reservada

					-- registro la orden de cambio de cama (Asignación de la reserva)
					insert into tc_CamasCambios (id_orden_global,fecha,id_cama,solicitado_por,id_cama_destino, hc, autorizado, autorizado_fecha,autorizado_por) 
								values (@id_orden_global,@fec,@id_cama_destino,@cod_usuario, @id_cama_actual, @hc, 1, @fec,@cod_usuario)

					-- envio la alerta a enfermería de quirofano para avisar que se reservó la cama para el paciente.
					insert into tc_alertas (id_tipo_alerta,id_cama,fecha) values (20,@id_cama_destino,@fec)
															
					-- registro la reserva en la bitácora de la cama reservada.
					EXEC tc_BitacoraCama_registrar
						@fecha = @fec,
						@id_cama = @id_cama_actual,
						@id_evento = 19, -- cama reservada
						@cod_usuario = @cod_usuario,
						@observaciones = 'Estado anterior: Ocupada, Estado actual: Reservada.',
						@mensaje = @men OUTPUT

					-- registro en la bitácora de la cama destino, la orden de cambio de cama.
					EXEC tc_BitacoraCama_registrar
						@fecha = @fec,
						@id_cama = @id_cama_actual,
						@id_evento = 15, -- orden de cambio de cama
						@cod_usuario = @cod_usuario,
						@observaciones = 'Estado anterior: Disponible, Estado actual: Reservada.',
						@mensaje = @men OUTPUT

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
					set @texto = 'El paciente ' + @nombre_paciente + ' fue enviado a Quirófano, a la cama ' + @cama_destino
					insert into notificaciones2 (fecha,destinatario,titulo,texto,leida) values (@fec,7,@titulo,@texto,0)
				end
			

		end
END
GO
