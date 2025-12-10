SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Jorge Luis Rodríguez
-- Create date: 28-05-2019
-- Description:	Muestra todas las camas de un piso
-- @piso null= todos los pisos
-- @orden = 0 o null= id_cama; 1= cama, 2= habitación, 3= estado, 4= piso
-- =============================================
CREATE PROCEDURE tc_CamasPiso_ver
	@piso int = null,
	@orden int = null
AS
BEGIN
	SET NOCOUNT ON;

    if(@piso is null)
		begin
			-- TODOS LOS PISOS
			-- id_cama
			if(@orden = 0) or (@orden is null)
				begin
					select
						c.id_cama,
						c.id_habitacion,
						h.habitacion,
						h.piso,
						c.cama,
						c.id_estado,
						e.estado
					from tc_Camas c 
							left join tc_Habitaciones h on c.id_habitacion = h.id_habitacion
							left join tc_CamasEstados e on c.id_estado = e.id_estado
					order by
						c.id_cama		
				end

			-- cama
			if(@orden = 0) or (@orden is null)
				begin
					select
						c.id_cama,
						c.id_habitacion,
						h.habitacion,
						h.piso,
						c.cama,
						c.id_estado,
						e.estado
					from tc_Camas c 
							left join tc_Habitaciones h on c.id_habitacion = h.id_habitacion
							left join tc_CamasEstados e on c.id_estado = e.id_estado
					order by
						c.cama
				end

			-- habitacion
			if(@orden = 0) or (@orden is null)
				begin
					select
						c.id_cama,
						c.id_habitacion,
						h.habitacion,
						h.piso,
						c.cama,
						c.id_estado,
						e.estado
					from tc_Camas c 
							left join tc_Habitaciones h on c.id_habitacion = h.id_habitacion
							left join tc_CamasEstados e on c.id_estado = e.id_estado
					order by
						h.habitacion, c.cama		
				end

			-- estado
			if(@orden = 0) or (@orden is null)
				begin
					select
						c.id_cama,
						c.id_habitacion,
						h.habitacion,
						h.piso,
						c.cama,
						c.id_estado,
						e.estado
					from tc_Camas c 
							left join tc_Habitaciones h on c.id_habitacion = h.id_habitacion
							left join tc_CamasEstados e on c.id_estado = e.id_estado
					order by
						c.id_estado, c.cama		
				end

			-- piso
			if(@orden = 0) or (@orden is null)
				begin
					select
						c.id_cama,
						c.id_habitacion,
						h.habitacion,
						h.piso,
						c.cama,
						c.id_estado,
						e.estado
					from tc_Camas c 
							left join tc_Habitaciones h on c.id_habitacion = h.id_habitacion
							left join tc_CamasEstados e on c.id_estado = e.id_estado
					order by
						h.piso, c.cama
				end
		end
	else
		begin
			-- Camas de un piso específico

			-- id_cama
			if(@orden = 0) or (@orden is null)
				begin
					select
						c.id_cama,
						c.id_habitacion,
						h.habitacion,
						h.piso,
						c.cama,
						c.id_estado,
						e.estado
					from tc_Camas c 
							left join tc_Habitaciones h on c.id_habitacion = h.id_habitacion
							left join tc_CamasEstados e on c.id_estado = e.id_estado
					where
						c.id_habitacion in (select id_habitacion from tc_Habitaciones where piso = @piso)
					order by
						c.id_cama		
				end

			-- cama
			if(@orden = 0) or (@orden is null)
				begin
					select
						c.id_cama,
						c.id_habitacion,
						h.habitacion,
						h.piso,
						c.cama,
						c.id_estado,
						e.estado
					from tc_Camas c 
							left join tc_Habitaciones h on c.id_habitacion = h.id_habitacion
							left join tc_CamasEstados e on c.id_estado = e.id_estado
					where
						c.id_habitacion in (select id_habitacion from tc_Habitaciones where piso = @piso)
					order by
						c.cama
				end

			-- habitacion
			if(@orden = 0) or (@orden is null)
				begin
					select
						c.id_cama,
						c.id_habitacion,
						h.habitacion,
						h.piso,
						c.cama,
						c.id_estado,
						e.estado
					from tc_Camas c 
							left join tc_Habitaciones h on c.id_habitacion = h.id_habitacion
							left join tc_CamasEstados e on c.id_estado = e.id_estado
					where
						c.id_habitacion in (select id_habitacion from tc_Habitaciones where piso = @piso)
					order by
						h.habitacion, c.cama		
				end

			-- estado
			if(@orden = 0) or (@orden is null)
				begin
					select
						c.id_cama,
						c.id_habitacion,
						h.habitacion,
						h.piso,
						c.cama,
						c.id_estado,
						e.estado
					from tc_Camas c 
							left join tc_Habitaciones h on c.id_habitacion = h.id_habitacion
							left join tc_CamasEstados e on c.id_estado = e.id_estado
					where
						c.id_habitacion in (select id_habitacion from tc_Habitaciones where piso = @piso)
					order by
						c.id_estado, c.cama		
				end

			-- piso
			if(@orden = 0) or (@orden is null)
				begin
					select
						c.id_cama,
						c.id_habitacion,
						h.habitacion,
						h.piso,
						c.cama,
						c.id_estado,
						e.estado
					from tc_Camas c 
							left join tc_Habitaciones h on c.id_habitacion = h.id_habitacion
							left join tc_CamasEstados e on c.id_estado = e.id_estado
					where
						c.id_habitacion in (select id_habitacion from tc_Habitaciones where piso = @piso)
					order by
						h.piso, c.cama
				end
		end
END
GO
