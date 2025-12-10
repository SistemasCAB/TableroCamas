unit DetallesAlerta_form;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, Vcl.Buttons, Data.DB,
  Data.Win.ADODB, Vcl.Imaging.pngimage, Vcl.ExtCtrls, System.UITypes;

type
  Tform_DetallesAlerta = class(TForm)
    botonLeida: TBitBtn;
    alerta: TADOQuery;
    Label1: TLabel;
    Label2: TLabel;
    icono: TImage;
    lb_idAlerta: TLabel;
    lb_alerta: TLabel;
    pnEpicrisis: TPanel;
    Label18: TLabel;
    epi_tipoAlta: TLabel;
    Label5: TLabel;
    epi_ProfesionalAlta: TLabel;
    Label13: TLabel;
    epi_fechaAlta: TLabel;
    epi: TADOQuery;
    epicod_epicrisis: TAutoIncField;
    epicod_internacion: TIntegerField;
    epifecha_ingreso: TStringField;
    epifecha_alta: TStringField;
    epitipo_alta: TStringField;
    epicod_usuario: TIntegerField;
    epinombre_usuario: TStringField;
    epiultima_modificacion: TStringField;
    Label3: TLabel;
    epi_ultimaModificacion: TLabel;
    pnReservaQuirofano: TPanel;
    Label4: TLabel;
    rq_inicio: TLabel;
    Label7: TLabel;
    rq_practica: TLabel;
    Label9: TLabel;
    rq_fin: TLabel;
    Label11: TLabel;
    rq_cirujano: TLabel;
    Label6: TLabel;
    rq_quirofano: TLabel;
    pnPacienteAislado: TPanel;
    Label8: TLabel;
    pa_desde: TLabel;
    Label12: TLabel;
    pa_usuario: TLabel;
    Label15: TLabel;
    pa_hasta: TLabel;
    Label17: TLabel;
    pa_observaciones: TLabel;
    alertaid_alerta: TAutoIncField;
    alertaid_tipo_alerta: TIntegerField;
    alertaid_cama: TIntegerField;
    alertafecha: TDateTimeField;
    alertaid_reserva_de_quirofano: TIntegerField;
    alertaid_tarea: TIntegerField;
    alertaid_paciente_aislado: TIntegerField;
    alertacod_epicrisis: TIntegerField;
    alertatipo_epicrisis: TIntegerField;
    alertatipo_alerta: TStringField;
    pnSalida: TPanel;
    Label22: TLabel;
    lb_fechaSalidaPaciente: TLabel;
    pnLimpieza: TPanel;
    Label30: TLabel;
    lim_solicitada: TLabel;
    Label32: TLabel;
    lim_iniciada_por: TLabel;
    Label34: TLabel;
    lim_iniciada: TLabel;
    Label36: TLabel;
    lim_finalizada: TLabel;
    Label38: TLabel;
    lim_finalizada_por: TLabel;
    pnMantenimiento: TPanel;
    Label40: TLabel;
    man_categoria: TLabel;
    Label42: TLabel;
    man_prioridad: TLabel;
    Label44: TLabel;
    man_reparacion: TLabel;
    pnIngresoPaciente: TPanel;
    Label50: TLabel;
    ing_hc: TLabel;
    Label52: TLabel;
    ing_fecha_cab: TLabel;
    Label54: TLabel;
    ing_nombre: TLabel;
    Label23: TLabel;
    rq_idorden: TLabel;
    Label24: TLabel;
    lim_solicitada_el: TLabel;
    lb_Cobertura: TLabel;
    ing_cobertura: TLabel;
    Label16: TLabel;
    ing_plan: TLabel;
    Label20: TLabel;
    ing_aislado: TLabel;
    tc_alertasLog_nuevo: TADOStoredProc;
    Label10: TLabel;
    ing_fecha_cama: TLabel;
    man_ticket: TLabel;
    Label19: TLabel;
    pnCambioCama: TPanel;
    Label14: TLabel;
    cambioCama_fecha: TLabel;
    Label25: TLabel;
    cambioCama_autorizado: TLabel;
    Label27: TLabel;
    cambioCama_cama: TLabel;
    procedure botonLeidaClick(Sender: TObject);
    procedure ActualizarAlerta(id_alerta:integer);
    procedure IngresoDePaciente;
    procedure ReparacionSolicitada;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  form_DetallesAlerta: Tform_DetallesAlerta;

implementation

{$R *.dfm}

uses DetalleCama_form, Tablero_form;

procedure Tform_DetallesAlerta.ActualizarAlerta(id_alerta: integer);
var
  e:boolean;
begin
  alerta.Active := false;
  alerta.SQL.Text := 'EXEC tc_Alerta_verUna @id_alerta = ' + inttostr(id_alerta);
  alerta.Active := true;

  if(alerta.RecordCount = 1) then
    begin
      lb_idAlerta.Caption := alertaid_alerta.AsString;
      lb_alerta.Caption := alertatipo_alerta.AsString;
      case alertaid_tipo_alerta.AsInteger of
        1: begin //epicrisis
            icono.Picture.LoadFromFile('c:\tablerocamas\medico.png');
            pnEpicrisis.Left := 8;
            pnEpicrisis.Top := 72;
            pnEpicrisis.Visible := true;
            pnReservaQuirofano.Visible := false;
            pnSalida.Visible := false;
            pnMantenimiento.Visible := false;
            pnLimpieza.Visible := false;
            pnPacienteAislado.Visible := false;
            pnIngresoPaciente.Visible := false;
            pnCambioCama.Visible := false;
           end;

        2: begin //Salida de paciente
            icono.Picture.LoadFromFile('c:\tablerocamas\medico.png');
            pnSalida.Left := 8;
            pnSalida.Top := 72;
            pnReservaQuirofano.Visible := false;
            pnEpicrisis.Visible := false;
            pnSalida.Visible := true;
            pnMantenimiento.Visible := false;
            pnLimpieza.Visible := false;
            pnPacienteAislado.Visible := false;
            pnIngresoPaciente.Visible := false;
            pnCambioCama.Visible := false;
           end;

        3: begin //Reserva de quirófano
            icono.Picture.LoadFromFile('c:\tablerocamas\medico.png');
            pnReservaQuirofano.Left := 8;
            pnReservaQuirofano.Top := 72;
            pnReservaQuirofano.Visible := true;
            pnEpicrisis.Visible := false;
            pnSalida.Visible := false;
            pnMantenimiento.Visible := false;
            pnLimpieza.Visible := false;
            pnPacienteAislado.Visible := false;
            pnIngresoPaciente.Visible := false;
            pnCambioCama.Visible := false;
           end;

        4: begin //Reparación solicitada
            icono.Picture.LoadFromFile('c:\tablerocamas\mantenimiento.png');
            pnMantenimiento.Left := 8;
            pnMantenimiento.Top := 72;
            pnReservaQuirofano.Visible := false;
            pnEpicrisis.Visible := false;
            pnSalida.Visible := false;
            pnMantenimiento.Visible := true;
            pnLimpieza.Visible := false;
            pnPacienteAislado.Visible := false;
            pnIngresoPaciente.Visible := false;
            pnCambioCama.Visible := false;

            ReparacionSolicitada;
           end;

        5: begin //Limpieza solicitada
            icono.Picture.LoadFromFile('c:\tablerocamas\limpieza.png');
            pnLimpieza.Left := 8;
            pnLimpieza.Top := 72;
            pnReservaQuirofano.Visible := false;
            pnEpicrisis.Visible := false;
            pnSalida.Visible := false;
            pnMantenimiento.Visible := false;
            pnLimpieza.Visible := true;
            pnPacienteAislado.Visible := false;
            pnIngresoPaciente.Visible := false;
            pnCambioCama.Visible := false;
           end;

        6: begin //Paciente aislado
            icono.Picture.LoadFromFile('c:\tablerocamas\medico.png');
            pnPacienteAislado.Left := 8;
            pnPacienteAislado.Top := 72;
            pnReservaQuirofano.Visible := false;
            pnEpicrisis.Visible := false;
            pnSalida.Visible := false;
            pnMantenimiento.Visible := false;
            pnLimpieza.Visible := false;
            pnPacienteAislado.Visible := true;
            pnIngresoPaciente.Visible := false;
            pnCambioCama.Visible := false;
           end;

        7: begin //Ingreso de paciente
            icono.Picture.LoadFromFile('c:\tablerocamas\medico.png');
            pnIngresoPaciente.Left := 8;
            pnIngresoPaciente.Top := 72;
            pnReservaQuirofano.Visible := false;
            pnEpicrisis.Visible := false;
            pnSalida.Visible := false;
            pnMantenimiento.Visible := false;
            pnLimpieza.Visible := false;
            pnPacienteAislado.Visible := false;
            pnIngresoPaciente.Visible := true;
            pnCambioCama.Visible := false;

            IngresoDePaciente;
           end;

        8: begin // Reparacion finalizada
            icono.Picture.LoadFromFile('c:\tablerocamas\mantenimiento.png');
            pnMantenimiento.Left := 8;
            pnMantenimiento.Top := 72;
            pnReservaQuirofano.Visible := false;
            pnEpicrisis.Visible := false;
            pnSalida.Visible := false;
            pnMantenimiento.Visible := true;
            pnLimpieza.Visible := false;
            pnPacienteAislado.Visible := false;
            pnIngresoPaciente.Visible := false;
            pnCambioCama.Visible := false;
           end;

        9: begin //Limpieza finalizada
            icono.Picture.LoadFromFile('c:\tablerocamas\limpieza.png');
            pnLimpieza.Left := 8;
            pnLimpieza.Top := 72;
            pnReservaQuirofano.Visible := false;
            pnEpicrisis.Visible := false;
            pnSalida.Visible := false;
            pnMantenimiento.Visible := false;
            pnLimpieza.Visible := true;
            pnPacienteAislado.Visible := false;
            pnIngresoPaciente.Visible := false;
            pnCambioCama.Visible := false;
           end;

        14: begin // Orden de cambio de cama
            icono.Picture.LoadFromFile('c:\tablerocamas\medico.png');
            pnCambioCama.Left := 8;
            pnCambioCama.Top := 72;
            pnReservaQuirofano.Visible := false;
            pnEpicrisis.Visible := false;
            pnSalida.Visible := false;
            pnMantenimiento.Visible := false;
            pnLimpieza.Visible := false;
            pnPacienteAislado.Visible := false;
            pnIngresoPaciente.Visible := false;
            pnCambioCama.Visible := true;

            cambioCama_fecha.Caption := form_DetalleCama.tc_camaCambio_solicitud_verfecha.AsString;
            cambioCama_cama.Caption := form_DetalleCama.tc_camaCambio_solicitud_vercama.AsString;
            cambioCama_autorizado.Caption := form_DetalleCama.tc_camaCambio_solicitud_verautorizado_por_nombre.AsString;
           end;
      end;

      // Epicrisis
      if alertaid_tipo_alerta.AsInteger = 1 then
        begin
          // busco los datos de esta epicrisis
          if (alertatipo_epicrisis.AsInteger = 1) or (alertatipo_epicrisis.AsInteger = 2) then
            begin
              epi.Active := false;
              epi.SQL.Text := 'EXEC tc_epicrisis_ver @cod_epicrisis = '+ alertacod_epicrisis.AsString +', @tipo_epicrisis= ' + alertatipo_epicrisis.AsString;
              epi.Active := true;
              if(epi.RecordCount = 1) then
                begin
                  epi_tipoAlta.Caption            := epitipo_alta.AsString;
                  epi_fechaAlta.Caption           := epifecha_alta.AsString;
                  epi_ProfesionalAlta.Caption     := epinombre_usuario.AsString;
                  epi_ultimaModificacion.Caption  := epiultima_modificacion.AsString;
                end;
            end
          else
            begin
              // alta quirúrgica
              lb_alerta.Caption               := 'Alta Médica';
              Label13.Caption                 := 'Fecha de alta:';
              epi_tipoAlta.Caption            := form_DetalleCama.tc_altaQuirurgica_vertipo_alta.AsString;
              epi_fechaAlta.Caption           := form_DetalleCama.tc_altaQuirurgica_verfecha.AsString;
              Label5.Caption                  := 'Registrada por: ';
              epi_ProfesionalAlta.Caption     := form_DetalleCama.tc_altaQuirurgica_vernombre_usuario.AsString;
              epi_ultimaModificacion.Caption  := form_DetalleCama.tc_altaQuirurgica_vermomento_alta.AsString;
            end;
        end;

      // Salida de Paciente
      if alertaid_tipo_alerta.AsInteger = 2 then
        begin
          lb_fechaSalidaPaciente.Caption := alertafecha.AsString;
        end;

      // Reserva de quirófano
      if alertaid_tipo_alerta.AsInteger = 3 then
        begin
          rq_idorden.Caption := form_DetalleCama.reservasid_orden.AsString;
          rq_inicio.Caption   := form_DetalleCama.reservasinicio.AsString;
          rq_fin.Caption      := form_DetalleCama.reservasfin.AsString;
          rq_practica.Caption := form_DetalleCama.reservaspractica.AsString;
          rq_cirujano.Caption := form_DetalleCama.reservasnombre_medico.AsString + ' ('+ form_DetalleCama.reservasnro_medico.AsString +')';
          rq_quirofano.Caption := form_DetalleCama.reservasquirofano.AsString;

        end;

      // Limpieza solicitada
      if alertaid_tipo_alerta.AsInteger = 5 then
        begin
          e := form_DetalleCama.tareas.Locate('id_tarea',alertaid_tarea.AsInteger,[]);
          if e then
            begin
              lim_solicitada_el.Caption     := form_DetalleCama.tareasfecha.AsString;
              lim_solicitada.Caption    := form_DetalleCama.tareassolicitada_por_nombre.AsString;
              if form_DetalleCama.tareasiniciada.AsString <> '' then
                begin
                  lim_iniciada.Caption      := form_DetalleCama.tareasiniciada.AsString;
                  lim_iniciada_por.Caption  := form_DetalleCama.tareasiniciada_por_nombre.AsString;
                end
              else
                begin
                  lim_iniciada.Caption      := 'no iniciada';
                  lim_iniciada_por.Caption  := '';
                end;

              if form_DetalleCama.tareasfinalizada.AsString <> '' then
                begin
                  lim_finalizada.Caption := form_DetalleCama.tareasfinalizada.AsString;
                  lim_finalizada_por.Caption := form_DetalleCama.tareasfinalizada_por_nombre.AsString;
                end
              else
                begin
                  lim_finalizada.Caption := 'no finalizada';
                  lim_finalizada_por.Caption := '';
                end;
            end;
        end;

      // Paciente aislado
      if alertaid_tipo_alerta.AsInteger = 6 then
        begin
          e:= form_DetalleCama.pac_aislados.Locate('id_registro',alertaid_paciente_aislado.AsInteger,[]);

          pa_desde.Caption := form_DetalleCama.pac_aisladosdesde.AsString;
          pa_hasta.Caption := form_DetalleCama.pac_aisladoshasta.AsString;
          pa_usuario.Caption := form_DetalleCama.pac_aisladosnombre_usuario.AsString;
          pa_observaciones.Caption := form_DetalleCama.pac_aisladosobservaciones.AsString;
        end;


      // Reparación finalizada
      if alertaid_tipo_alerta.AsInteger = 8 then
        begin
        end;

      // Limpieza finalizada
      if alertaid_tipo_alerta.AsInteger = 9 then
        begin
          e := form_DetalleCama.tareas.Locate('id_tarea',alertaid_tarea.AsInteger,[]);
          if e then
            begin
              lim_solicitada_el.Caption := form_DetalleCama.tareasfecha.AsString;
              lim_solicitada.Caption    := form_DetalleCama.tareassolicitada_por_nombre.AsString;
              if form_DetalleCama.tareasiniciada.AsString <> '' then
                begin
                  lim_iniciada.Caption      := form_DetalleCama.tareasiniciada.AsString;
                  lim_iniciada_por.Caption  := form_DetalleCama.tareasiniciada_por_nombre.AsString;
                end
              else
                begin
                  lim_iniciada.Caption      := 'no iniciada';
                  lim_iniciada_por.Caption  := '';
                end;

              if form_DetalleCama.tareasfinalizada.AsString <> '' then
                begin
                  lim_finalizada.Caption := form_DetalleCama.tareasfinalizada.AsString;
                  lim_finalizada_por.Caption := form_DetalleCama.tareasfinalizada_por_nombre.AsString;
                end
              else
                begin
                  lim_finalizada.Caption := 'no finalizada';
                  lim_finalizada_por.Caption := '';
                end;
            end;
        end;
    end
  else
    begin
      Showmessage('No existe la alerta solicitada');
    end;
end;

procedure Tform_DetallesAlerta.botonLeidaClick(Sender: TObject);
begin
  tc_alertasLog_nuevo.Parameters.ParamByName('id_alerta').Value   := alertaid_alerta.AsInteger;
  tc_alertasLog_nuevo.Parameters.ParamByName('cod_usuario').Value := form_Tablero.cod_usuario;

  tc_alertasLog_nuevo.ExecProc;

  if tc_alertasLog_nuevo.Parameters.ParamByName('RETURN_VALUE').Value = 1 then
    begin
      // ejecuto el procedimiento ObtenerAlertas para actualizar la alerta como leida.
      form_DetalleCama.ObtenerAlertas(alertaid_cama.AsString);
    end
  else
    begin
      MessageDlg(tc_alertasLog_nuevo.Parameters.ParamByName('cod_usuario').Value,mtError,[mbOk],0);
    end;

  Close;
end;

procedure Tform_DetallesAlerta.IngresoDePaciente;
begin
  ing_hc.Caption := form_DetalleCama.camashc.AsString;
  ing_nombre.Caption := form_DetalleCama.camasnombre_paciente.AsString;
  ing_fecha_cab.Caption := form_DetalleCama.camasingreso_institucion.AsString;
  ing_fecha_cama.Caption := form_DetalleCama.camasingreso_cama.AsString;
  ing_cobertura.Caption := form_DetalleCama.camassigla.AsString;
  ing_plan.Caption := form_DetalleCama.camasnombre_plan_os.AsString;
  if form_DetalleCama.camasaislado.AsInteger = 0 then
    begin
      ing_aislado.Caption := 'No aislado';
      ing_aislado.Font.Color := clBlack;
    end
  else
    begin
      ing_aislado.Caption := 'AISLADO';
      ing_aislado.Font.Color := clRed;
    end;
end;

procedure Tform_DetallesAlerta.ReparacionSolicitada;
begin
  man_categoria.Caption := form_DetalleCama.tareascategoria.AsString;
  man_reparacion.Caption := form_DetalleCama.tareasreparacion.AsString;
  man_prioridad.Caption := form_DetalleCama.tareasprioridad.AsString;
  man_ticket.Caption := form_DetalleCama.tareasticket.AsString;
end;

end.
