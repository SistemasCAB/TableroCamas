SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Jorge Luis Rodríguez
-- Create date: 2705-2019
-- Description:	Ingresa una alerta
-- =============================================
CREATE PROCEDURE tc_Alertas_nueva
	@id_tipoAlerta int = null,
	@mensaje varchar(255) OUTPUT
AS
BEGIN
	SET NOCOUNT ON;

    if(@id_tipoAlerta is null)
		begin
			select @mensaje = 'Faltan parámetros obligatorios'
			return 0
		end
	else
		begin
			INSERT INTO tc_Alertas (id_tipoAlerta,fecha,leida) VALUES (@id_tipoAlerta,GETDATE(), 0)
			if(@@IDENTITY > 0)
				begin
					select @mensaje = 'Se agregó una alerta'
					return 1
				end
			else
				begin
					select @mensaje = 'Ha ocurrido un problema que impide que se agregue una alerta'
					return 0
				end

		end
END
GO
