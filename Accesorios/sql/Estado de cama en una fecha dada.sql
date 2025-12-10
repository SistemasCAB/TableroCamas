select
	c.id_cama,
	cama,
	l.id_estado,
	l.idlog
from camas c
	left join tc_LogCamasEstados l on c.id_cama = l.id_cama
	--and l.id_estado in (select top(1) id_estado from tc_LogCamasEstados where id_cama = c.id_cama and fecha < '2020-03-17 16:59:25.860' order by fecha desc)

order by c.cama