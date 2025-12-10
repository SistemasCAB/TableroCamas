declare
	@id_hab int = null

set @id_hab = 42 -- hab 106

declare
	@id_cama int,
	@id_estado int,
	@aislado int,
	@limpia int,
	@nuevo_estado int -- estado a asignar a la cama luego del análisis de la misma.
	
DECLARE curCamas CURSOR FOR
	select id_cama, id_estado, aislado, limpia from camas where id_habitacion = @id_hab
OPEN curCamas
FETCH NEXT FROM curCamas INTO @id_cama, @id_estado, @aislado, @limpia
WHILE @@FETCH_STATUS = 0
	BEGIN
		-- verifico que la cama esté disponible, en reparación o en limpieza. Si la cama tiene otro estado no lo cambio
		if(@id_estado = 1) or (@id_estado = 3) or (@id_estado = 4)
			begin
				if(dbo.fn_HayTareasBloqueanHabitacion(@id_cama) = 1)
					begin
						set @nuevo_estado = 3 -- Reparación
					end
				else
					begin
						if(dbo.fn_HayTareasBloqueanCama(@id_cama) = 1)
							begin
								set @nuevo_estado = 3 -- Reparación
							end
						else
							begin
								if(@limpia = 1)
									begin
										set @nuevo_estado = 1 -- Disponible
									end
								else
									begin
										set @nuevo_estado = 4 -- Limpieza
									end
							end
					end

				-- grabo el cambio de estado.
				update camas set id_estado = @nuevo_estado where id_cama = @id_cama
			end

		FETCH NEXT FROM curCamas INTO @id_cama, @id_estado, @aislado, @limpia
	END
CLOSE curCamas
DEALLOCATE curCamas