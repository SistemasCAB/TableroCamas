SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Jorge Luis Rodríguez
-- Create date: 02-06-2019
-- Description:	Muestra las camas de un office de enfermería ordenas por número de cama.
-- =============================================
CREATE PROCEDURE tc_camasServicio_ver
	@id_servicio int = null
AS
BEGIN

SET NOCOUNT ON;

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
    
END
GO
