SELECT
	i.IDCama as id_cama,
	i.[Historia Clínica] as hc,
	p.Apellido + ', ' + p.Nombre as nombre_paciente,
	i.Ingreso	
FROM BIOCOM.dbo.[Internación Ficha] i left join BIOCOM.dbo.Pacientes p on i.[Historia Clínica] = p.[Nro Historia Clínica]
WHERE
	i.IDCama = 398
	and i.Egreso IS NULL
	and i.[situación de la cama] = 1
order by i.Cama