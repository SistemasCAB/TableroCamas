SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Jorge Luis Rodríguez
-- Create date: 30-05-2019
-- Description:	Muestra todas las camas de un servicio.
-- @id_servicio null= todos los pisos
-- @orden = 0 o null= id_cama; 1= cama, 2= habitación, 3= estado, 4= piso
-- =============================================
CREATE PROCEDURE tc_CamasServicios_ver
	@id_servicio int = null,
	@orden int = null	
AS
BEGIN
	
	SET NOCOUNT ON;

    if(@id_servicio is null)
		begin
			-- TODOS LOS SERVICIOS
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
					from camas c 
							left join Habitaciones h on c.id_habitacion = h.id_habitacion
							left join tc_CamasEstados e on c.id_estado = e.id_estado
							inner join tc_CamasServicios s on c.id_cama = s.id_cama
					order by
						c.id_cama		
				end

			-- cama
			if(@orden = 1)
				begin
					select
						c.id_cama,
						c.id_habitacion,
						h.habitacion,
						h.piso,
						c.cama,
						c.id_estado,
						e.estado
					from camas c 
							left join Habitaciones h on c.id_habitacion = h.id_habitacion
							left join tc_CamasEstados e on c.id_estado = e.id_estado
							inner join tc_CamasServicios s on c.id_cama = s.id_cama
					order by
						c.cama
				end

			-- habitacion
			if(@orden = 2)
				begin
					select
						c.id_cama,
						c.id_habitacion,
						h.habitacion,
						h.piso,
						c.cama,
						c.id_estado,
						e.estado
					from camas c 
							left join Habitaciones h on c.id_habitacion = h.id_habitacion
							left join tc_CamasEstados e on c.id_estado = e.id_estado
							inner join tc_CamasServicios s on c.id_cama = s.id_cama
					order by
						h.habitacion, c.cama		
				end

			-- estado
			if(@orden = 3)
				begin
					select
						c.id_cama,
						c.id_habitacion,
						h.habitacion,
						h.piso,
						c.cama,
						c.id_estado,
						e.estado
					from camas c 
							left join Habitaciones h on c.id_habitacion = h.id_habitacion
							left join tc_CamasEstados e on c.id_estado = e.id_estado
							inner join tc_CamasServicios s on c.id_cama = s.id_cama
					order by
						c.id_estado, c.cama		
				end

			-- piso
			if(@orden = 4)
				begin
					select
						c.id_cama,
						c.id_habitacion,
						h.habitacion,
						h.piso,
						c.cama,
						c.id_estado,
						e.estado
					from camas c 
							left join Habitaciones h on c.id_habitacion = h.id_habitacion
							left join tc_CamasEstados e on c.id_estado = e.id_estado
							inner join tc_CamasServicios s on c.id_cama = s.id_cama
					order by
						h.piso, c.cama
				end
		end
	else
		begin
			-- Camas de un servicio específico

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
					from camas c 
							left join Habitaciones h on c.id_habitacion = h.id_habitacion
							left join tc_CamasEstados e on c.id_estado = e.id_estado
							inner join tc_CamasServicios s on c.id_cama = s.id_cama
					where
						s.id_servicio = @id_servicio
					order by
						c.id_cama		
				end

			-- cama
			if(@orden = 1)
				begin
					select
						c.id_cama,
						c.id_habitacion,
						h.habitacion,
						h.piso,
						c.cama,
						c.id_estado,
						e.estado
					from camas c 
							left join Habitaciones h on c.id_habitacion = h.id_habitacion
							left join tc_CamasEstados e on c.id_estado = e.id_estado
							inner join tc_CamasServicios s on c.id_cama = s.id_cama
					where
						s.id_servicio = @id_servicio
					order by
						c.cama
				end

			-- habitacion
			if(@orden = 2)
				begin
					select
						c.id_cama,
						c.id_habitacion,
						h.habitacion,
						h.piso,
						c.cama,
						c.id_estado,
						e.estado
					from camas c 
							left join Habitaciones h on c.id_habitacion = h.id_habitacion
							left join tc_CamasEstados e on c.id_estado = e.id_estado
							inner join tc_CamasServicios s on c.id_cama = s.id_cama
					where
						s.id_servicio = @id_servicio
					order by
						h.habitacion, c.cama		
				end

			-- estado
			if(@orden = 3)
				begin
					select
						c.id_cama,
						c.id_habitacion,
						h.habitacion,
						h.piso,
						c.cama,
						c.id_estado,
						e.estado
					from camas c 
							left join Habitaciones h on c.id_habitacion = h.id_habitacion
							left join tc_CamasEstados e on c.id_estado = e.id_estado
							inner join tc_CamasServicios s on c.id_cama = s.id_cama
					where
						s.id_servicio = @id_servicio
					order by
						c.id_estado, c.cama		
				end

			-- piso
			if(@orden = 4)
				begin
					select
						c.id_cama,
						c.id_habitacion,
						h.habitacion,
						h.piso,
						c.cama,
						c.id_estado,
						e.estado
					from camas c 
							left join Habitaciones h on c.id_habitacion = h.id_habitacion
							left join tc_CamasEstados e on c.id_estado = e.id_estado
							inner join tc_CamasServicios s on c.id_cama = s.id_cama
					where
						s.id_servicio = @id_servicio
					order by
						h.piso, c.cama
				end
		end

END
GO
