program TableroCamas;

uses
  Vcl.Forms,
  Windows,
  Vcl.Dialogs,
  System.UITypes,
  Tablero_form in 'Tablero_form.pas' {form_Tablero},
  Alertas_form in 'Alertas_form.pas' {formAlertas},
  login_form in 'login_form.pas' {formLogin},
  DetalleCama_form in 'DetalleCama_form.pas' {form_DetalleCama},
  DetallesAlerta_form in 'DetallesAlerta_form.pas' {form_DetallesAlerta},
  TareasMantenimiento_form in 'TareasMantenimiento_form.pas' {form_TareasMantenimiento},
  AltaQuirurgica_form in 'AltaQuirurgica_form.pas' {form_AltaQuirurgica},
  NuevaTareaMantenimiento_form in 'NuevaTareaMantenimiento_form.pas' {form_NuevaTareaMantenimiento},
  NuevoTicket_form in 'NuevoTicket_form.pas' {form_NuevoTicket},
  TareaDetalle_form in 'TareaDetalle_form.pas' {form_TareaDetalle},
  EgresoPaciente_form in 'EgresoPaciente_form.pas' {form_EgresoPaciente},
  CamasCambio_form in 'CamasCambio_form.pas' {form_CamasCambio},
  HistorialCama_form in 'HistorialCama_form.pas' {form_historialCama},
  BuscarMedico_form in 'BuscarMedico_form.pas' {form_BuscarMedico},
  tc_CambioCama_form in 'tc_CambioCama_form.pas' {form_tc_CambioCama},
  tc_CambioCama_Autorizar_form in 'tc_CambioCama_Autorizar_form.pas' {form_tc_CambioCama_Autorizar},
  tc_CambioCama_nuevaSolicitud_form in 'tc_CambioCama_nuevaSolicitud_form.pas' {form_tc_CambioCama_nuevaSolicitud},
  tc_InternacionesPendientes_form in 'tc_InternacionesPendientes_form.pas' {form_tc_InternacionesPendientes},
  cambiarClave_form in 'cambiarClave_form.pas' {cambiarClave},
  atencion_form in 'atencion_form.pas' {atencion},
  tc_CambioCama_UCI_form in 'tc_CambioCama_UCI_form.pas' {form_tc_CambioCama_UCI},
  tc_ReservarCama_form in 'tc_ReservarCama_form.pas' {form_tc_ReservarCama},
  AislamientosDetalles_form in 'AislamientosDetalles_form.pas' {form_AislamientosDetalles},
  TipoCambioCama_form in 'TipoCambioCama_form.pas' {form_TipoCambioCama},
  tc_EnviarAQuirofano_form in 'tc_EnviarAQuirofano_form.pas' {form_tc_EnviarAQuirofano},
  tc_CambioCamaMotivo_form in 'tc_CambioCamaMotivo_form.pas' {form_tc_CambioCamaMotivo},
  CambioCama_Admision_form in 'CambioCama_Admision_form.pas' {form_CambioCama_Admision},
  tc_CambiarServicio_form in 'tc_CambiarServicio_form.pas' {form_tc_CambiarServicio},
  tc_CamasEstados_form in 'tc_CamasEstados_form.pas' {form_tc_CamasEstados},
  tc_ReservasQuirofano_form in 'tc_ReservasQuirofano_form.pas' {form_ReservasQuirofano},
  internacionEstado_form in 'internacionEstado_form.pas' {form_internacionEstado},
  PacientesAislados_form in 'PacientesAislados_form.pas' {form_PacientesAislados},
  AlertaAlta_form in 'AlertaAlta_form.pas' {form_AlertaAlta},
  AltaProbable_form in 'AltaProbable_form.pas' {form_AltaProbable},
  CambioCamaVirtual_form in 'CambioCamaVirtual_form.pas' {form_CambioCamaVirtual};

{$R *.res}

begin
  // Evitar ejecuciones simultánes. Para que funcione debe estar declaradas en uses Windows y Vcl.Dialogs
  CreateMutex(nil, False, 'TC30500974016');
  if GetLastError <> 0 then
    begin
      MessageDlg('La aplicación Tablero de Camas ya está en ejecución.' + #13 + #13 + 'Verifique la barra de tareas, que seguramente la aplicación está minimizada.' + #13 + #13 + 'Gracias',mtError,[mbOk],0);
      Exit;
    end;
  // fin Evitar ejecuciones simultánes

  Application.Initialize;
  Application.MainFormOnTaskbar := True;
  Application.CreateForm(Tform_Tablero, form_Tablero);
  Application.CreateForm(Tform_tc_CambioCama_nuevaSolicitud, form_tc_CambioCama_nuevaSolicitud);
  Application.CreateForm(TcambiarClave, cambiarClave);
  Application.CreateForm(Tatencion, atencion);
  //Application.CreateForm(Tform_NuevoTicket, form_NuevoTicket);
  Application.Run;
end.
