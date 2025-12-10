select
	q.id as id_orden,
	q.Historia as hc, 
	q.Apellido + ', ' + q.Nombre as nombre_paciente,
	q.Cama as cama,
	q.Comenzo,
	q.Termino,
	q.QuirofanoNombre,
	q.DescripcionOperatoria as practica,
	q.MedCir as nro_medico,
	q.txtmedicoNombre9 as nombre_medico

FROM BIOCOM.dbo.[Quirofanos_Estado] q
where 
	q.Historia in (select i.[Historia Clínica] as hc from BIOCOM.dbo.[Internación Ficha] i where i.Egreso IS NULL and i.[situación de la cama] = 1)
	and q.Comenzo >= GETDATE()