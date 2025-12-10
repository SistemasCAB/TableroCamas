select
	a.IdAislamiento as id_aislamiento,
	a.HistoriaClinica as hc,
	a.TipoDeAislamiento as id_tipo_aislamiento,
	t.TipoAislamiento as tipo_aislamiento,
	a.Observacion as observaciones,
	a.FechaDeInicioDelAislamiento as desde,
	a.FechaDeFinDeAislamiento as hasta,
	a.UsuarioDeAlta as usuario
from BIOCOM.dbo.PacienteAislamiento a
	left join BIOCOM.dbo.PacienteTipoDeAislamiento t on a.TipoDeAislamiento = t.IdTipoAislamiento
where 
	a.HistoriaClinica = 456
	and a.FechaDeFinDeAislamiento is null


select * from BIOCOM.dbo.PacienteAislamientoGermen

select
	p.*,
	c.Patología 
from BIOCOM.dbo.PacienteAislamientoPatologia p left join BIOCOM.dbo.[Clínica Patologías] c on p.IdPatologia = c.Código