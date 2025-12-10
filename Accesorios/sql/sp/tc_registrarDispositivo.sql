SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Jorge Luis Rodríguez
-- Create date: 10-06-2019
-- Description:	Registra un dispositivo para las notificaciones
-- =============================================
CREATE PROCEDURE tc_registrarDispositivo
	@nombre varchar(255) = null,
	@tipo varchar(50) = null,
	@token varchar(255) = null,
	@deviceid varchar(255) = null,
	@mensaje varchar(255) OUTPUT
AS
BEGIN
	SET NOCOUNT ON;

    if(@nombre is null) or (@tipo is null) or (@token is null) or (@deviceid is null)
		begin
			select @mensaje = 'Faltan parámetros obligatorios'
			return 0
		end
	else
		begin
			-- verifico que no esté duplicando un dispositivo.
			if(exists(select * from tc_dispositivos where token = @token and deviceid = @deviceid))
				begin
					select @mensaje = 'Dispositivo duplicado. Ya hay un dispositivo registrado con ese token y deviceid'
					return 0
				end
			else
				begin
					insert into tc_dispositivos (nombre, tipo, token, deviceid) values (@nombre, @tipo, @token, @deviceid)
					if(@@ROWCOUNT = 1)
						begin
							select @mensaje = 'El dispositivo se registró correctamente.'
							return 1
						end
					else
						begin
							select @mensaje = 'El dispositivo no se registró.'
							return 0
						end
				end
		end
END
GO
