unit DetalleCama_form;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, Vcl.ExtCtrls, Vcl.Buttons,
  REST.Types, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  Data.DB, FireDAC.Comp.DataSet, FireDAC.Comp.Client, REST.Response.Adapter,
  REST.Client, Data.Bind.Components, Data.Bind.ObjectScope, Vcl.Imaging.pngimage,
  Vcl.Grids, Vcl.DBGrids, Inifiles, Data.Win.ADODB, FireDAC.UI.Intf,
  FireDAC.Stan.Def, FireDAC.Stan.Pool, FireDAC.Stan.Async, FireDAC.Phys,
  FireDAC.Phys.MySQL, FireDAC.Phys.MySQLDef, FireDAC.VCLUI.Wait, System.UITypes,
  Vcl.Mask, Vcl.DBCtrls;

type
  Tform_DetalleCama = class(TForm)
    Panel1: TPanel;
    Label1: TLabel;
    lb_estado: TLabel;
    Label4: TLabel;
    lb_habitacion: TLabel;
    Label2: TLabel;
    lb_cama: TLabel;
    Label6: TLabel;
    lb_ubicacion: TLabel;
    Panel2: TPanel;
    Panel5: TPanel;
    lb_paciente: TLabel;
    lb_titulo_paciente: TLabel;
    lb_titulo_hc: TLabel;
    lb_hc: TLabel;
    lb_titulo_ingreso_inst: TLabel;
    lb_ingreso_institucion: TLabel;
    Panel7: TPanel;
    lb_titulo_cobertura: TLabel;
    lb_cobertura: TLabel;
    Panel4: TPanel;
    Panel3: TPanel;
    Panel8: TPanel;
    BitBtn3: TBitBtn;
    botonActualizar: TBitBtn;
    Label23: TLabel;
    lb_idcama: TLabel;
    contenedor: TScrollBox;
    Panel10: TPanel;
    Image1: TImage;
    Label3: TLabel;
    Label13: TLabel;
    Label16: TLabel;
    Panel11: TPanel;
    panelSeparador: TPanel;
    etiquetaEstado: TPanel;
    aislado: TLabel;
    conexion: TADOConnection;
    epi: TADOQuery;
    epicod_epicrisis: TAutoIncField;
    epicod_internacion: TIntegerField;
    epifecha_ingreso: TStringField;
    epifecha_alta: TStringField;
    epitipo_alta: TStringField;
    epicod_usuario: TIntegerField;
    epinombre_usuario: TStringField;
    epiultima_modificacion: TStringField;
    camas: TADOQuery;
    reservas: TADOQuery;
    reservasid_orden: TAutoIncField;
    reservashc: TIntegerField;
    reservasnombre_paciente: TWideStringField;
    reservascama: TWideStringField;
    reservasinicio: TDateTimeField;
    reservasfin: TDateTimeField;
    reservasquirofano: TWideStringField;
    reservaspractica: TWideStringField;
    reservasnro_medico: TIntegerField;
    reservasnombre_medico: TWideStringField;
    alertas: TADOQuery;
    tareas: TADOQuery;
    pac_aislados: TADOQuery;
    pac_aisladosid_registro: TAutoIncField;
    pac_aisladoshc: TIntegerField;
    pac_aisladosdesde: TDateTimeField;
    pac_aisladoshasta: TDateTimeField;
    pac_aisladosobservaciones: TMemoField;
    pac_aisladosnro_usuario: TIntegerField;
    pac_aisladosnombre_paciente: TWideStringField;
    pac_aisladosnombre_usuario: TWideStringField;
    funcionInternado: TADOQuery;
    funcionInternadointernado: TIntegerField;
    tc_altaQuirurgica_ver: TADOQuery;
    tc_altaQuirurgica_verid_alta_quirurgica: TAutoIncField;
    tc_altaQuirurgica_verhc: TIntegerField;
    tc_altaQuirurgica_vernombre_paciente: TWideStringField;
    tc_altaQuirurgica_verid_cama: TIntegerField;
    tc_altaQuirurgica_vercama: TStringField;
    tc_altaQuirurgica_verfecha: TDateTimeField;
    tc_altaQuirurgica_verid_tipo_alta: TIntegerField;
    tc_altaQuirurgica_vercod_usuario: TIntegerField;
    tc_altaQuirurgica_vernombre_usuario: TStringField;
    tc_altaQuirurgica_vermomento_alta: TDateTimeField;
    tc_altaQuirurgica_vertipo_alta: TStringField;
    botonReparacion: TBitBtn;
    botonEgreso: TBitBtn;
    lb_titulo_ingreso: TLabel;
    lb_ingreso_cama: TLabel;
    botonCambioCama: TBitBtn;
    botonHistorial: TSpeedButton;
    lb_titulo_idordenglobal: TLabel;
    lb_id_orden_global: TLabel;
    epicrisis: TADOStoredProc;
    tareasid_tarea: TAutoIncField;
    tareasfecha: TDateTimeField;
    tareasid_cama: TIntegerField;
    tareascama: TStringField;
    tareasid_estado: TIntegerField;
    tareascama_en_aislamiento: TIntegerField;
    tareasid_habitacion: TAutoIncField;
    tareashabitacion: TStringField;
    tareaspiso: TIntegerField;
    tareassolicitada_por: TIntegerField;
    tareassolicitada_por_nombre: TStringField;
    tareasiniciada: TDateTimeField;
    tareasiniciada_por: TIntegerField;
    tareasiniciada_por_nombre: TStringField;
    tareasfinalizada: TDateTimeField;
    tareasfinalizada_por: TIntegerField;
    tareasfinalizada_por_nombre: TStringField;
    tareasid_categoria: TIntegerField;
    tareascategoria: TStringField;
    tareasid_reparacion: TIntegerField;
    tareasreparacion: TStringField;
    tareasinhabilita_hab: TIntegerField;
    tareasbloquea_cama: TIntegerField;
    tareaslimpieza_posterior: TIntegerField;
    tareasafecta_habitacion: TIntegerField;
    tareasticket: TIntegerField;
    tareasid_servicio: TIntegerField;
    tareasnombreServicio: TStringField;
    tareasid_prioridad: TIntegerField;
    tareasprioridad: TStringField;
    tareascama_comp_libre: TIntegerField;
    tareastareas_bloquean_hab: TIntegerField;
    tareastareas_bloquean_cama: TIntegerField;
    tc_altaMedica_ver: TADOQuery;
    tc_altaMedica_vertipo: TIntegerField;
    tc_altaMedica_vernombre_tipo: TStringField;
    tc_altaMedica_verfecha_alta: TDateTimeField;
    tc_altaMedica_vertipo_alta: TStringField;
    tc_altaMedica_vermedico: TStringField;
    lb_altaMedica: TLabel;
    lb_titulo_altaMedica: TLabel;
    lb_idCamaUci_titulo: TLabel;
    lb_idCamaUCI: TLabel;
    botonReservar: TBitBtn;
    tc_camaReserva_ver: TADOQuery;
    tc_camaReserva_verid_reserva: TAutoIncField;
    tc_camaReserva_verid_cama: TIntegerField;
    tc_camaReserva_verfecha_reserva: TDateTimeField;
    tc_camaReserva_vermotivo: TStringField;
    tc_camaReserva_verreservada_por: TIntegerField;
    tc_camaReserva_verreservada_por_nombre: TStringField;
    tc_camaReserva_verhc: TIntegerField;
    tc_camaReserva_verreservada_para: TWideStringField;
    panel_camaAsignada: TPanel;
    Label5: TLabel;
    Panel6: TPanel;
    lb_cama_reservada: TLabel;
    camaAsignada: TADOQuery;
    camaAsignadaid_cama_destino: TIntegerField;
    camaAsignadacama_destino: TStringField;
    camaAsignadamotivo: TStringField;
    camaAsignadareservada_por: TIntegerField;
    camaAsignadareservada_por_nombre: TStringField;
    camaAsignadahc: TIntegerField;
    camaAsignadareservada_para: TWideStringField;
    lb_reservada_por: TLabel;
    alertasid_alerta: TAutoIncField;
    alertasid_tipo_alerta: TIntegerField;
    alertastipo_alerta: TStringField;
    alertasid_cama: TIntegerField;
    alertasfecha: TDateTimeField;
    alertasid_reserva_de_quirofano: TIntegerField;
    alertasid_tarea: TIntegerField;
    alertasid_paciente_aislado: TIntegerField;
    alertascod_epicrisis: TIntegerField;
    alertastipo_epicrisis: TIntegerField;
    alertasid_solicitudCambio: TIntegerField;
    alertasleida: TIntegerField;
    tc_camaCambio_solicitud_ver: TADOQuery;
    tc_camaCambio_solicitud_verid_solicitudCambio: TAutoIncField;
    tc_camaCambio_solicitud_verid_orden_global: TIntegerField;
    tc_camaCambio_solicitud_verhc: TIntegerField;
    tc_camaCambio_solicitud_verfecha: TDateTimeField;
    tc_camaCambio_solicitud_verid_cama: TIntegerField;
    tc_camaCambio_solicitud_vercama: TStringField;
    tc_camaCambio_solicitud_versolicitado_por: TIntegerField;
    tc_camaCambio_solicitud_versolicitado_por_nombre: TStringField;
    tc_camaCambio_solicitud_verrealizado: TDateTimeField;
    tc_camaCambio_solicitud_verrealizado_por: TIntegerField;
    tc_camaCambio_solicitud_verrealizado_por_nombre: TStringField;
    tc_camaCambio_solicitud_verid_cama_destino: TIntegerField;
    tc_camaCambio_solicitud_vercama_destino: TStringField;
    tc_camaCambio_solicitud_vercancelado: TDateTimeField;
    tc_camaCambio_solicitud_vercancelado_por: TIntegerField;
    tc_camaCambio_solicitud_vercancelado_por_1: TStringField;
    tc_camaCambio_solicitud_verautorizado: TIntegerField;
    tc_camaCambio_solicitud_verautorizado_fecha: TDateTimeField;
    tc_camaCambio_solicitud_verautorizado_por: TIntegerField;
    tc_camaCambio_solicitud_verautorizado_por_nombre: TStringField;
    tc_camaCambio_solicitud_verIdInternacionFallida: TIntegerField;
    botonCirugia: TBitBtn;
    lb_hora_alta: TLabel;
    lb_idcamaMarkey: TLabel;
    Label8: TLabel;
    hora: TADOQuery;
    horafecha_actual: TDateTimeField;
    botonAltaProbable: TBitBtn;
    camasid_cama: TIntegerField;
    camasid_habitacion: TIntegerField;
    camashabitacion: TStringField;
    camaspiso: TIntegerField;
    camaspiso_texto: TStringField;
    camascama: TStringField;
    camasid_estado: TIntegerField;
    camasestado: TStringField;
    camascolor: TStringField;
    camashc: TIntegerField;
    camasid_orden_global: TIntegerField;
    camasnombre_paciente: TWideStringField;
    camasid_obra_social: TSmallintField;
    camasnombre_os: TWideStringField;
    camassigla: TWideStringField;
    camasid_plan_os: TIntegerField;
    camasnombre_plan_os: TWideStringField;
    camasnro_afiliado: TWideStringField;
    camasaislado: TIntegerField;
    camasingreso_cama: TDateTimeField;
    camasingreso_institucion: TDateTimeField;
    camasvirtual: TIntegerField;
    camasid_tipo_internacion: TIntegerField;
    camassexo: TStringField;
    camasid_camaUCI: TIntegerField;
    camasid_markey: TIntegerField;
    camasalta_probable: TDateTimeField;
    camasid_tipo_alta_probable: TIntegerField;
    camastipo_alta_probable: TStringField;
    obtenerCamaCli: TRESTClient;
    obtenerCamaReq: TRESTRequest;
    obtenerCamaRes: TRESTResponse;
    obtenerCamaDSA: TRESTResponseDataSetAdapter;
    obtenerCama: TFDMemTable;
    obtenerCamaid_cama: TWideStringField;
    obtenerCamacama: TWideStringField;
    obtenerCamaid_habitacion: TWideStringField;
    obtenerCamahabitacion: TWideStringField;
    obtenerCamapiso: TWideStringField;
    obtenerCamapiso_texto: TWideStringField;
    obtenerCamatipocama: TWideStringField;
    obtenerCamaid_estado: TWideStringField;
    obtenerCamaestado: TWideStringField;
    obtenerCamacolor: TWideStringField;
    obtenerCamaId_Paciente: TWideStringField;
    obtenerCamanombre_paciente: TWideStringField;
    obtenerCamaapellido_paciente: TWideStringField;
    obtenerCamadni: TWideStringField;
    obtenerCamasexo: TWideStringField;
    obtenerCamafecha_ingreso_institucion: TWideStringField;
    obtenerCamafecha_ingreso_cama: TWideStringField;
    obtenerCamacobertura: TWideStringField;
    obtenerCamafantasia: TWideStringField;
    obtenerCamaplan: TWideStringField;
    obtenerCamanro_afiliado: TWideStringField;
    obtenerCamaid_aislado: TWideStringField;
    obtenerCamaaislado: TWideStringField;
    obtenerCamaid_internacion: TWideStringField;
    obtenerCamafecha_alta_medica: TWideStringField;
    obtenerCamaprofesional_alta: TWideStringField;
    obtenerCamacama_en_aislamiento: TWideStringField;
    obtenerCamaobservaciones: TWideStringField;
    obtenerCamafoto_paciente: TWideStringField;
    obtenerCamaprocedimientos_no_cumplidos: TWideStringField;
    obtenerCamamedicacion_no_programada: TWideStringField;
    obtenerCamamedicacion_no_aplicada: TWideStringField;
    obtenerCamaaislamiento_contacto: TWideStringField;
    obtenerCamaaislamiento_gota_contacto: TWideStringField;
    obtenerCamaaislamiento_aire_respiratorio: TWideStringField;
    obtenerCamaaislamiento_proteccion: TWideStringField;
    obtenerCamaaislamiento_gotas_contacto: TWideStringField;
    obtenerCamatipo_alta_medica: TWideStringField;
    obtenerCamaacompanante: TWideStringField;
    obtenerCamaobservaciones_acompanante: TWideStringField;
    sp_permisosModulo_usuario: TADOStoredProc;
    camassoloAltaMedica: TIntegerField;
    procedure BitBtn3Click(Sender: TObject);
    procedure botonActualizarClick(Sender: TObject);
    procedure actualizarCama(id_cama:string);
    procedure FormActivate(Sender: TObject);
    procedure ObtenerAlertas(id_cama:string);
    procedure FormCreate(Sender: TObject);
    procedure botonReparacionClick(Sender: TObject);
    procedure botonEgresoClick(Sender: TObject);
    procedure botonCambioCamaClick(Sender: TObject);
    procedure botonHistorialClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure botonReservarClick(Sender: TObject);
    procedure VerificarCamaAsignada(idCama:integer);
    procedure aisladoClick(Sender: TObject);
    procedure botonCirugiaClick(Sender: TObject);
    function textToDate(DateStr:string):TDateTime;
    procedure AltaDefinitiva;
    procedure botonAltaProbableClick(Sender: TObject);
    function permisosAltaProbable(cod_usuario: integer): boolean;
  private
    { Private declarations }
    procedure CMMouseWheel(var Message: TCMMouseWheel); message CM_MOUSEWHEEL;
    procedure clicAlerta(sender:TObject);
  public
    { Public declarations }
    id_cama,id_servicio,dias,id_depto_origen,id_usuario, id_depto_destino :integer;
    egreso_ok:integer;
    altaMedicaOK:integer;
    id_internacion_markey,id_paciente_markey:integer;
  end;

var
  form_DetalleCama: Tform_DetalleCama;

implementation

{$R *.dfm}

uses Tablero_form, DetallesAlerta_form, AltaQuirurgica_form,
  TareasMantenimiento_form, EgresoPaciente_form, CamasCambio_form,
  HistorialCama_form, tc_CambioCama_form, tc_CambioCama_UCI_form,
  tc_ReservarCama_form, AislamientosDetalles_form, TipoCambioCama_form,
  tc_EnviarAQuirofano_form, CambioCama_Admision_form, AlertaAlta_form,
  AltaProbable_form;

procedure Tform_DetalleCama.actualizarCama(id_cama: string);
var
  fechaAlta:string;
begin
  if(egreso_ok = 0) then // si el paciente no fue egresado
    begin
      // obtiene los datos de una cama
      camas.Active := false;
      camas.SQL.Text := 'EXEC tc_Camas_verUna @id_cama = ' + id_cama;
      camas.Active := true;

      if camas.RecordCount > 0 then
        begin
          lb_cama.Caption             := camascama.AsString;
          lb_habitacion.Caption       := camashabitacion.AsString;
          lb_ubicacion.Caption        := camaspiso_texto.AsString;
          lb_estado.Caption           := camasestado.AsString;
          lb_idcama.Caption           := camasid_cama.AsString;

          if camasid_tipo_internacion.AsInteger = 2 then
            begin
              lb_idCamaUci_titulo.Visible := true;
              lb_idCamaUCI.Visible        := true;
              lb_idCamaUCI.Caption        := camasid_camaUCI.AsString;
            end
          else
            begin
              lb_idCamaUci_titulo.Visible := false;
              lb_idCamaUCI.Visible        := false;
            end;

          lb_idcamaMarkey.Caption         := camasid_markey.AsString;

          etiquetaEstado.Color      := form_Tablero.ConvertirHexToColor(camascolor.AsString);

          if form_Tablero.servicio = 1 then
            botonReservar.Enabled := true
          else
            botonReservar.Enabled := false;

          // si la cama está ocupada
          if camasid_estado.AsInteger = 2 then
            begin
              // verifico si hay una reserva asignada a este paciente.
              VerificarCamaAsignada(camasid_cama.AsInteger);


              // verifico si tiene el alta médica
              obtenerCamaCli.BaseURL := 'https://clinicaadventista.markey.com.ar/APIMarkeyCAB/api/camas/obtenerCama';
              obtenerCamaReq.Params.ParameterByName('APIKey').Value := 'd5e75bde-205b-4468-86ec-67e7160bad2e';
              obtenerCamaReq.Params.ParameterByName('id_cama').Value := camasid_markey.AsString;
              obtenerCamaReq.Execute;
              if(obtenerCamaRes.StatusCode = 200)then
                begin
                  // guardo el id_internacion y Id_Paciente para usarlo en otros formularios que llamo desde esta pantalla.
                  id_internacion_markey := obtenerCamaid_internacion.AsInteger;
                  id_paciente_markey := obtenerCamaId_Paciente.AsInteger;

                  if obtenerCamafecha_alta_medica.AsString <> '' then
                    begin
                      // Tiene alta médica
                      lb_titulo_AltaMedica.Caption := 'Alta médica';
                      lb_altaMedica.Caption := obtenerCamatipo_alta_medica.AsString;
                      fechaAlta := copy(obtenerCamafecha_alta_medica.AsString,9,2) + '-' + copy(obtenerCamafecha_alta_medica.AsString,6,2) +'-' +copy(obtenerCamafecha_alta_medica.AsString,0,4);
                      fechaAlta := fechaAlta + ' a las ' + copy(obtenerCamafecha_alta_medica.AsString,11,6) + ' hs.';


                      lb_hora_alta.Caption := 'el ' + fechaAlta;
                      altaMedicaOk := 1;
                      botonAltaProbable.Enabled := false;
                    end
                  else
                    begin
                      // No tiene alta médica
                      botonAltaProbable.Enabled := true;

                      // verifico si tiene alta probable.
                      if camasalta_probable.AsString <> '' then
                        begin
                          lb_titulo_AltaMedica.Caption := 'Alta probable';
                          lb_altaMedica.Caption := camastipo_alta_probable.AsString;
                          lb_hora_alta.Caption := camasalta_probable.AsString;
                        end
                      else
                        begin
                          lb_titulo_AltaMedica.Caption := 'Alta médica';
                          lb_altaMedica.Caption := '';
                          lb_hora_alta.Caption := '';
                        end;
                      altaMedicaOk := 0;
                    end
                end
              else
                begin
                    lb_altaMedica.Caption := '';
                    lb_hora_alta.Caption := '';
                    altaMedicaOk := 0;
                    botonAltaProbable.Enabled := true;
                end;


              lb_titulo_paciente.Visible      := true;
              lb_paciente.Visible             := true;
              lb_titulo_hc.Visible            := true;
              lb_hc.Visible                   := true;
              lb_titulo_ingreso.Visible       := true;
              lb_ingreso_cama.Visible         := true;
              lb_titulo_ingreso_inst.Visible  := true;
              lb_ingreso_institucion.Visible  := true;
              lb_titulo_idordenglobal.Visible := true;
              lb_id_orden_global.Visible      := true;
              lb_titulo_cobertura.Visible     := true;
              lb_cobertura.Visible            := true;
              aislado.Visible                 := true;
              lb_titulo_altaMedica.Visible    := true;
              lb_altaMedica.Visible           := true;

              // habilito el boton Alta Probable según los permisos del usuario.
              if permisosAltaProbable(form_Tablero.cod_usuario) then
                botonAltaProbable.Visible   := true
              else
                botonAltaProbable.Visible   := false;

              // habilito los botones según el servicio donde se ejecuta el tablero.
              botonReservar.Enabled       := false;
              botonReparacion.Enabled     := false;
              botonCambioCama.Enabled     := false;
              botonCirugia.Enabled        := false;
              //botonAltaQuirurgica.Enabled := false;
              botonEgreso.Enabled         := false;
              botonHistorial.Enabled      := false;
              //botonAltaProbable.Visible   := false;


              case form_Tablero.servicio of
                1:begin // Admision
                  botonReservar.Enabled   := true;
                  //botonReparacion.Enabled := true;
                  botonCambioCama.Enabled := true;
                  botonHistorial.Enabled  := true;
                  //botonAltaProbable.Visible := true;
                end;

                2:begin // Enfermería - Office 1º piso
                  // si la cama es virtual, deshabilito el botonReparacion
                  if camasvirtual.AsInteger = 1 then
                    botonReparacion.Enabled := false
                  else
                    botonReparacion.Enabled := true;
                  botonCambioCama.Enabled     := true;
                  botonCirugia.Enabled        := true;
                  //botonAltaQuirurgica.Enabled := true;
                  botonEgreso.Enabled         := true;
                  botonHistorial.Enabled      := true;
                end;

                3:begin // Enfermería UCI
                  // si la cama es virtual, deshabilito el botonReparacion
                  if camasvirtual.AsInteger = 1 then
                    botonReparacion.Enabled := false
                  else
                    botonReparacion.Enabled := true;
                  botonCambioCama.Enabled     := true;
                  botonCirugia.Enabled        := true;
                  //botonAltaQuirurgica.Enabled := true;
                  botonEgreso.Enabled         := true;
                  botonHistorial.Enabled      := true;
                end;

                4:begin // Enfermería - Office 3º piso
                  // si la cama es virtual, deshabilito el botonReparacion
                  if camasvirtual.AsInteger = 1 then
                    botonReparacion.Enabled := false
                  else
                    botonReparacion.Enabled := true;
                  botonCambioCama.Enabled     := true;
                  botonCirugia.Enabled        := true;
                  //botonAltaQuirurgica.Enabled := true;
                  botonEgreso.Enabled         := true;
                  botonHistorial.Enabled      := true;
                end;

                5:begin // Mantenimiento
                  // si la cama es virtual, deshabilito el botonReparacion
                  if camasvirtual.AsInteger = 1 then
                    botonReparacion.Enabled := false
                  else
                    botonReparacion.Enabled := true;
                end;

                6:begin // Limpieza
                  // si la cama es virtual, deshabilito el botonReparacion
                  if camasvirtual.AsInteger = 1 then
                    botonReparacion.Enabled := false
                  else
                    botonReparacion.Enabled := true;
                end;

                7:begin // Quirófanos
                  // si la cama es virtual, deshabilito el botonReparacion
                  if camasvirtual.AsInteger = 1 then
                    botonReparacion.Enabled := false
                  else
                    botonReparacion.Enabled := true;
                  botonCambioCama.Enabled     := true;
                  //botonAltaQuirurgica.Enabled := true;
                  botonEgreso.Enabled         := true;
                  botonHistorial.Enabled      := true;
                end;

                8:begin // Emergencia Virrey del Pino
                  // si la cama es virtual, deshabilito el botonReparacion
                  if camasvirtual.AsInteger = 1 then
                    botonReparacion.Enabled := false
                  else
                    botonReparacion.Enabled := true;
                  botonCambioCama.Enabled     := true;
                  //botonAltaQuirurgica.Enabled := true;
                  botonEgreso.Enabled         := true;
                  botonHistorial.Enabled      := true;
                  botonCirugia.Enabled        := true;
                end;

                9:begin // Supervisión de Enfermería
                  // si la cama es virtual, deshabilito el botonReparacion
                  if camasvirtual.AsInteger = 1 then
                    botonReparacion.Enabled := false
                  else
                    botonReparacion.Enabled := true;

                  botonCambioCama.Enabled     := true;
                  botonEgreso.Enabled         := true;
                  botonHistorial.Enabled      := true;
                end;


                12:begin // Emergencia Estomba
                  // si la cama es virtual, deshabilito el botonReparacion
                  if camasvirtual.AsInteger = 1 then
                    botonReparacion.Enabled := false
                  else
                    botonReparacion.Enabled := true;
                  botonCambioCama.Enabled     := true;
                  //botonAltaQuirurgica.Enabled := true;
                  botonEgreso.Enabled         := true;
                  botonHistorial.Enabled      := true;
                  botonCirugia.Enabled        := true;
                end;

                10:begin // Prueba de sistemas
                  // si la cama es virtual, deshabilito el botonReparacion
                  if camasvirtual.AsInteger = 1 then
                    botonReparacion.Enabled := false
                  else
                    botonReparacion.Enabled := true;
                  botonCambioCama.Enabled     := true;
                  botonCirugia.Enabled        := true;
                  //botonAltaQuirurgica.Enabled := true;
                  botonEgreso.Enabled         := true;
                  botonHistorial.Enabled      := true;
                end;

                14:begin // Auditoría Médica
                  botonReparacion.Enabled := false;
                  botonCambioCama.Enabled := true;



                end;
              end;

              lb_paciente.Caption             := camasnombre_paciente.AsString;
              lb_hc.Caption                   := camashc.AsString;
              lb_ingreso_institucion.Caption  := camasingreso_institucion.AsString;
              lb_id_orden_global.Caption      := camasid_orden_global.AsString;
              lb_ingreso_cama.Caption         := camasingreso_cama.AsString;
              lb_cobertura.Caption            := camassigla.AsString + ' - Plan: '+camasnombre_plan_os.AsString;
              if camasaislado.AsInteger = 0 then
                aislado.Caption               := ''
              else
                aislado.Caption               := 'AISLADO';
            end
          else
            begin
              if form_Tablero.servicio = 15  then // farmacia
                botonReparacion.Enabled := false;

              // la cama no está ocupada.
              if camasid_estado.AsInteger = 6 then // si está reservada
                begin
                   lb_titulo_paciente.Visible      := true;
                   lb_paciente.Visible             := true;
                   lb_titulo_hc.Visible            := true;
                   lb_hc.Visible                   := true;
                   lb_titulo_ingreso.Visible       := false;
                   lb_ingreso_cama.Visible         := false;
                   lb_titulo_ingreso_inst.Visible  := false;
                   lb_ingreso_institucion.Visible  := false;
                   lb_titulo_idordenglobal.Visible := false;
                   lb_id_orden_global.Visible      := false;
                   lb_titulo_cobertura.Visible     := true;
                   lb_cobertura.Visible            := true;
                   aislado.Visible                 := false;
                   botonEgreso.Enabled             := false;
                   //botonAltaQuirurgica.Enabled     := false;
                   botonCambioCama.Enabled         := false;
                   lb_titulo_altaMedica.Visible    := false;
                   lb_altaMedica.Visible           := false;
                   lb_hora_alta.Visible            := false;
                   botonCirugia.Enabled            := false;



                   // busco los datos de la reserva
                   tc_camaReserva_ver.Active := false;
                   tc_camaReserva_ver.SQL.Text := 'exec tc_camaReserva_ver @id_cama = ' + camasid_cama.AsString;
                   tc_camaReserva_ver.Active := true;

                   if tc_camaReserva_ver.RecordCount > 0 then
                    begin
                      if tc_camaReserva_verhc.AsInteger > 0 then
                        begin
                          // hay una reserva y está asignada a un paciente.
                          lb_titulo_paciente.Caption := 'Reservada para:';
                          lb_paciente.Caption := tc_camaReserva_verreservada_para.AsString;
                          lb_hc.Caption := tc_camaReserva_verhc.AsString;
                          lb_titulo_cobertura.Caption := 'Motivo de la reserva';
                          lb_cobertura.Caption := tc_camaReserva_vermotivo.AsString;
                        end
                      else
                        begin
                          // hay una reserva, pero la cama no fue asignada a ningún paciente
                          lb_titulo_paciente.Caption := 'Reservada para:';
                          lb_paciente.Caption := '';
                          lb_titulo_hc.Visible := false;
                          lb_hc.Visible := false;
                          lb_titulo_cobertura.Caption := 'Motivo de la reserva';
                          lb_cobertura.Caption := tc_camaReserva_vermotivo.AsString;
                        end;
                    end
                   else
                    begin
                      // no hay una reserva
                    end;
                end
              else
                begin
                  lb_titulo_paciente.Visible      := false;
                  lb_paciente.Visible             := false;
                  lb_titulo_hc.Visible            := false;
                  lb_hc.Visible                   := false;
                  lb_titulo_ingreso.Visible       := false;
                  lb_ingreso_cama.Visible         := false;
                  lb_titulo_ingreso_inst.Visible  := false;
                  lb_ingreso_institucion.Visible  := false;
                  lb_titulo_idordenglobal.Visible := false;
                  lb_id_orden_global.Visible      := false;
                  lb_titulo_cobertura.Visible     := false;
                  lb_cobertura.Visible            := false;
                  aislado.Visible                 := false;
                  botonEgreso.Enabled             := false;
                  botonCambioCama.Enabled         := false;
                  lb_titulo_altaMedica.Visible    := false;
                  lb_altaMedica.Visible           := false;
                  lb_hora_alta.Visible            := false;
                  botonCirugia.Enabled            := false;
                  botonAltaProbable.Visible       := false;
                end;
            end;

          lb_cama.Caption             := camascama.AsString;
          lb_habitacion.Caption       := camashabitacion.AsString;
          lb_ubicacion.Caption        := camaspiso_texto.AsString;
          lb_estado.Caption           := camasestado.AsString;
          lb_idcama.Caption           := camasid_cama.AsString;

          etiquetaEstado.Color      := form_Tablero.ConvertirHexToColor(camascolor.AsString);
        end
      else
        begin
          showmessage('Cama no encontrada');
        end;
    end
  else
    begin
      Close;
    end;
end;

procedure Tform_DetalleCama.botonReparacionClick(Sender: TObject);
begin
  Application.CreateForm(Tform_TareasMantenimiento, form_TareasMantenimiento);
  form_TareasMantenimiento.id_cama := id_cama;
  form_TareasMantenimiento.ShowModal;
end;

procedure Tform_DetalleCama.botonReservarClick(Sender: TObject);
begin
  if camasid_estado.AsInteger <> 2 then
    begin
      tc_camaReserva_ver.Active := false;
      tc_camaReserva_ver.SQL.Text := 'exec tc_camaReserva_ver @id_cama = ' + camasid_cama.AsString;
      tc_camaReserva_ver.Active := true;
      Application.CreateForm(Tform_tc_ReservarCama, form_tc_ReservarCama);
      form_tc_ReservarCama.id_cama := camasid_cama.AsInteger;

      if tc_camaReserva_ver.RecordCount > 0 then
        form_tc_ReservarCama.id_reserva := tc_camaReserva_verid_reserva.AsInteger
      else
        form_tc_ReservarCama.id_reserva := 0;

      form_tc_ReservarCama.ShowModal;
    end
  else
    begin
      MessageDlg('Esta cama no puede ser reservada porque está ocupada',mtError,[mbOk],0);
    end;
end;

procedure Tform_DetalleCama.botonAltaProbableClick(Sender: TObject);
begin
  Application.CreateForm(Tform_AltaProbable, form_AltaProbable);
  form_AltaProbable.lb_cama.Caption := camascama.AsString;
  form_AltaProbable.lb_paciente.Caption := camasnombre_paciente.AsString;
  form_AltaProbable.idOrdenGlobal := camasid_orden_global.AsInteger;
  form_AltaProbable.tipos_altas.Active := false;

  form_AltaProbable.tipos_altas.Active := true;

  if(camasalta_probable.AsString <> '') then
    begin
      form_AltaProbable.fechaAlta.Date := camasalta_probable.AsDateTime;
      form_AltaProbable.horaAlta.Time := camasalta_probable.AsDateTime;
      form_AltaProbable.tipos_altas.Locate('id_tipo_alta',camasid_tipo_alta_probable.AsInteger,[]) ;
      form_AltaProbable.botonBorrar.Visible := true;
    end
  else
    begin
      //form_AltaProbable.horaAlta.Time := strtotime(form_AltaProbable.horahoraServidor.AsString);
      //form_AltaProbable.horaAlta.Time := form_AltaProbable.horahoraServidor.AsDateTime;
      form_AltaProbable.fechaAlta.Date := Now;
      form_AltaProbable.botonBorrar.Visible := false;
    end;
  form_AltaProbable.ShowModal;
end;

procedure Tform_DetalleCama.botonCambioCamaClick(Sender: TObject);
begin
  if (form_Tablero.servicio = 1) or (form_Tablero.servicio = 10) then // 1 = Admisión
    begin
      // para admisión
      Application.CreateForm(Tform_CambioCama_Admision, form_CambioCama_Admision);
      // cambio de cama en Admisión
      form_CambioCama_Admision.ShowModal;
    end
  else
    begin
      if (form_Tablero.servicio = 3) or (form_Tablero.servicio = 7) or (form_Tablero.servicio = 8) or (form_Tablero.servicio = 12) then  // UCI, Quirófano y Guardia
        begin
          // cambio de cama en áreas cerradas
          Application.CreateForm(Tform_TipoCambioCama, form_TipoCambioCama);
          form_TipoCambioCama.ShowModal;
        end
      else
        begin
          // cambio de cama en áreas no cerradas
          Application.CreateForm(Tform_CamasCambio, form_CamasCambio);
          form_CamasCambio.ShowModal;
        end;
    end;

  botonActualizar.Click;
end;

procedure Tform_DetalleCama.botonCirugiaClick(Sender: TObject);
begin
  Application.CreateForm(Tform_tc_EnviarAQuirofano, form_tc_EnviarAQuirofano);
  form_tc_EnviarAQuirofano.ShowModal;
end;

procedure Tform_DetalleCama.botonEgresoClick(Sender: TObject);
var
  horaAlta:TDateTime;
begin
  //Application.CreateForm(Tform_AlertaAlta, form_AlertaAlta);
  //form_AlertaAlta.ShowModal;

  botonActualizar.Click;

  // si el médico indicó el alta médica, puedo hacer el alta definitiva.
  if (obtenerCamafecha_alta_medica.AsString <> '')  or  (form_Tablero.permitirAlta = 1)  then
    begin
      // obtengo la hora actual del servidor sql
      hora.Active := false;
      hora.Active := true;

      if form_Tablero.permitirAlta = 1 then
        begin
          Application.CreateForm(Tform_EgresoPaciente, form_EgresoPaciente);
          form_EgresoPaciente.id_orden_global := camasid_orden_global.AsInteger;
          form_EgresoPaciente.id_cama := id_cama;
          form_EgresoPaciente.altaAntesdeHora := false;
          form_EgresoPaciente.ShowModal;
        end
      else
        begin
          horaAlta := textToDate(obtenerCamafecha_alta_medica.AsString);

          if horafecha_actual.AsDateTime < horaAlta then
            begin
              if(MessageDlg('No puede dar el alta definitiva a este paciente antes de la hora indicada por el médico.' + #13 + #13 + '¿Desea continuar de todos modos?',mtWarning,[mbNo, mbYes],0)) = mrYes then
                begin
                  Application.CreateForm(Tform_EgresoPaciente, form_EgresoPaciente);
                  form_EgresoPaciente.id_orden_global := camasid_orden_global.AsInteger;
                  form_EgresoPaciente.id_cama := id_cama;
                  form_EgresoPaciente.altaAntesdeHora := true;
                  form_EgresoPaciente.ShowModal;
                end;
            end
          else
            begin
              Application.CreateForm(Tform_EgresoPaciente, form_EgresoPaciente);
              form_EgresoPaciente.id_orden_global := camasid_orden_global.AsInteger;
              form_EgresoPaciente.id_cama := id_cama;
              form_EgresoPaciente.altaAntesdeHora := false;
              form_EgresoPaciente.ShowModal;
            end;
        end;
    end
  else
    begin
      MessageDlg('El médico aún no realizó la epicrisis de esta internación en MARKEY.'+#13+#13+'No puede dar el alta definitiva a este paciente.',mtError,[mbOK],0);
    end;
end;

procedure Tform_DetalleCama.aisladoClick(Sender: TObject);
begin
  // esta funcionalidad no está disponible para Admisión, Mantenimiento, Limpieza, Cocina y Farmacia.
  if (form_Tablero.servicio <> 5) and (form_Tablero.servicio <> 6) and (form_Tablero.servicio <> 11) and (form_Tablero.servicio <> 15)then
    begin
      Application.CreateForm(Tform_AislamientosDetalles, form_AislamientosDetalles);
      form_AislamientosDetalles.lb_paciente.Caption := lb_paciente.Caption;
      form_AislamientosDetalles.lb_hc.Caption := lb_hc.Caption;
      form_AislamientosDetalles.hc := camashc.AsString;
      form_AislamientosDetalles.ShowModal;

      botonActualizar.Click;
    end
  else
    begin
      MessageDlg('ACCESO DENEGADO' + #13+#13+ 'No estás autorizado a acceder a los aislamientos del paciente',mtError,[mbOk],0);
    end;
end;

procedure Tform_DetalleCama.AltaDefinitiva;
var
  horaAlta:TDateTime;
begin
  botonActualizar.Click;

  // si el médico indicó el alta médica, puedo hacer el alta definitiva.
  if (obtenerCamafecha_alta_medica.AsString <> '')  or  (form_Tablero.permitirAlta = 1)  then
    begin
      // obtengo la hora actual del servidor sql
      hora.Active := false;
      hora.Active := true;

      if form_Tablero.permitirAlta = 1 then
        begin
          Application.CreateForm(Tform_EgresoPaciente, form_EgresoPaciente);
          form_EgresoPaciente.id_orden_global := camasid_orden_global.AsInteger;
          form_EgresoPaciente.id_cama := id_cama;
          form_EgresoPaciente.altaAntesdeHora := false;
          form_EgresoPaciente.ShowModal;
        end
      else
        begin
          horaAlta := textToDate(obtenerCamafecha_alta_medica.AsString);

          if horafecha_actual.AsDateTime < horaAlta then
            begin
              if(MessageDlg('No puede dar el alta definitiva a este paciente antes de la hora indicada por el médico.' + #13 + #13 + '¿Desea continuar de todos modos?',mtWarning,[mbNo, mbYes],0)) = mrYes then
                begin
                  Application.CreateForm(Tform_EgresoPaciente, form_EgresoPaciente);
                  form_EgresoPaciente.id_orden_global := camasid_orden_global.AsInteger;
                  form_EgresoPaciente.id_cama := id_cama;
                  form_EgresoPaciente.altaAntesdeHora := true;
                  form_EgresoPaciente.ShowModal;
                end;
            end
          else
            begin
              Application.CreateForm(Tform_EgresoPaciente, form_EgresoPaciente);
              form_EgresoPaciente.id_orden_global := camasid_orden_global.AsInteger;
              form_EgresoPaciente.id_cama := id_cama;
              form_EgresoPaciente.altaAntesdeHora := false;
              form_EgresoPaciente.ShowModal;
            end;
        end;
    end
  else
    begin
      MessageDlg('El médico aún no realizó la epicrisis de esta internación en MARKEY.'+#13+#13+'No puede dar el alta definitiva a este paciente.',mtError,[mbOK],0);
    end;
end;

procedure Tform_DetalleCama.BitBtn3Click(Sender: TObject);
begin
  Close;
//  form_Tablero.ConsultarCambios;
end;

procedure Tform_DetalleCama.botonActualizarClick(Sender: TObject);
begin
  actualizarCama(inttostr(id_cama));
  ObtenerAlertas(camasid_cama.AsString);
end;

procedure Tform_DetalleCama.clicAlerta(sender: TObject);
var
  id_alerta:integer;
begin
  id_alerta := strtoint(copy((sender as TSpeedButton).Name,12, length((sender as TSpeedButton).Name) -11));
  Application.CreateForm(Tform_DetallesAlerta, form_DetallesAlerta);
  form_DetallesAlerta.ActualizarAlerta(id_alerta);
  form_DetallesAlerta.Showmodal;
end;

procedure Tform_DetalleCama.CMMouseWheel(var Message: TCMMouseWheel);
begin
  contenedor.VertScrollBar.Position := contenedor.VertScrollBar.Position - (message.wheelDelta div 2);
  contenedor.Refresh;
end;

procedure Tform_DetalleCama.FormActivate(Sender: TObject);
begin
  actualizarCama(inttostr(id_cama));
  ObtenerAlertas(inttostr(id_cama));
end;

procedure Tform_DetalleCama.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  form_Tablero.ConsultarCambios;
end;

procedure Tform_DetalleCama.FormCreate(Sender: TObject);
var
  archivo :TInifile;
  dbhost,dbbase,dbuser,dbpass:string;
begin
  archivo := TIniFile.Create('c:\tablerocamas\config.ini');
  dbhost  := archivo.ReadString('SQL','servidor','10.99.8.105');
  dbbase  := archivo.ReadString('SQL','base','CAB');
  dbuser  := archivo.ReadString('SQL','usuario','superusr_cab');

  // CONTRASEÑA DE ACCESO A SQL SERVER //

  dbpass  := '8125.5b2a1c8';

  //**********************************//


  id_servicio := archivo.ReadInteger('TABLERO','servicio',1);
  dias := archivo.ReadInteger('TABLERO','dias',1);

  id_depto_origen   := archivo.ReadInteger('TICKET','id_depto_origen',17);
  id_usuario        := archivo.ReadInteger('TICKET','id_usuario',108);
  id_depto_destino  := archivo.ReadInteger('TICKET','id_depto_destino',2);

  //CONEXION CAB
  try
    conexion.Connected  := false;
    conexion.ConnectionString := 'Provider=SQLOLEDB.1;Password=' + dbpass +';Persist Security Info=True;User ID='+ dbuser +';Initial Catalog='+ dbbase +';Data Source=' + dbhost;
    conexion.Connected := true;
  Except
    on E: Exception do
      begin
        showmessage('Error en conexión a base de datos.');
      end;

  end;

  botonReparacion.Caption := 'Tareas de' + #13 + 'Reparación';
  botonCambioCama.Caption := 'Cambios' + #13 + 'de Cama';
  botonAltaProbable.Caption := 'Alta' + #13 + 'Probable';
  botonEgreso.Caption := 'Alta' + #13 + 'Definitiva';
  botonCirugia.Caption := 'Enviar a' + #13 + 'Quirófano';

  botonAltaProbable.Enabled := false;

  egreso_ok := 0; // usada para indicar que el paciente fue egresado = 1. (formulario form_EgresoPaciente)

  if (form_Tablero.servicio = 5)then
    begin
      botonEgreso.Enabled := false;
    end
  else
    begin
      botonEgreso.Enabled := true;
    end;
end;

procedure Tform_DetalleCama.ObtenerAlertas(id_cama:string);
var
  panel,psep:TPanel;
begin
  // obtiene las alertas de la cama
  alertas.Active := false;
  alertas.SQL.Text := 'EXEC tc_AlertasCama_ver @id_cama= '+id_cama+', @id_servicio = '+ inttostr(form_Tablero.servicio) +', @cod_usuario = '+ inttostr(form_Tablero.cod_usuario) +', @dias = '+ inttostr(form_Tablero.dias);
  alertas.Active := true;

  contenedor.DestroyComponents; // borro todos los componenetes que hay en el Scrollbox

  if alertas.RecordCount > 0 then
    begin
      alertas.First;
      repeat
        // panel principal
        panel := TPanel.Create(contenedor);
        panel.Parent := contenedor;
        panel.Name := 'panelAlerta'+alertasid_alerta.AsString;
        panel.Align := alTop;
        panel.Height := 55;
        panel.Caption := '';
        panel.ParentBackground := False;
        if alertasleida.AsInteger = 1 then
          panel.Color := clCream
        else
          panel.Color := clRed;

        // icono del tipo de alerta
        with TImage.Create(panel) do
          begin
            Parent := panel;
            Align := alLeft;
            width := 56;
            Stretch := true;
            Proportional := true;
            Center := true;
            Name := 'icono'+ alertasid_alerta.AsString;
            case alertasid_tipo_alerta.AsInteger of
              1:Picture.LoadFromFile('c:\tablerocamas\medico.png');
              2:Picture.LoadFromFile('c:\tablerocamas\medico.png');
              3:Picture.LoadFromFile('c:\tablerocamas\medico.png');
              4:Picture.LoadFromFile('c:\tablerocamas\mantenimiento.png');
              5:Picture.LoadFromFile('c:\tablerocamas\limpieza.png');
              6:Picture.LoadFromFile('c:\tablerocamas\medico.png');
              7:Picture.LoadFromFile('c:\tablerocamas\medico.png');
              8:Picture.LoadFromFile('c:\tablerocamas\mantenimiento.png');
              9:Picture.LoadFromFile('c:\tablerocamas\limpieza.png');
              //10:Picture.LoadFromFile('c:\tablerocamas\limpieza.png');
              14:Picture.LoadFromFile('c:\tablerocamas\medico.png'); // orden de cambio de cama
            end;
          end;

        // etiqueta tipo de alerta
        with TLabel.Create(panel) do
          begin
            Parent := panel;
            Name := 'lb_tipoAlerta'+ alertasid_alerta.AsString;
            Align := alNone;
            Top := 5;
            Left := 74;
            Caption := alertastipo_alerta.AsString;
            Font.Style := [fsBold];
            Font.Size := 10;
          end;


        // TIPOS DE ALERTAS
        case alertasid_tipo_alerta.AsInteger of
          // Epicrisis
          1:begin
            // etiqueta titulo Fecha de alerta
            with TLabel.Create(panel) do
              begin
                Parent := panel;
                Name := 'lb_tituloFecha'+ alertasid_alerta.AsString;
                Align := alNone;
                Top := 32;
                Left := 74;
                Caption := 'Fecha: ';
                Font.Size := 8;
              end;
            // busco los datos de la epicrisis.
            if (alertastipo_epicrisis.AsInteger = 0) or (alertastipo_epicrisis.AsInteger = 1) then // uci e internacion
              begin
                  epi.Active := false;
                  epi.SQL.Text := 'EXEC tc_epicrisis_ver @cod_epicrisis = '+ alertascod_epicrisis.AsString +',@tipo_epicrisis= ' + alertastipo_epicrisis.AsString;
                  epi.Active := true;
                  if epi.RecordCount > 0 then
                    begin
                      // etiqueta fecha de la epicrisis
                      with TLabel.Create(panel) do
                        begin
                          Parent := panel;
                          Name := 'lb_fechaAlerta'+ alertasid_alerta.AsString;
                          Align := alNone;
                          Top := 31;
                          Left := 121;
                          Caption := epifecha_alta.AsString;
                          Font.Style := [fsBold];
                          Font.Size := 10;
                        end;

                      with TLabel.Create(panel) do
                        begin
                          Parent:= panel;
                          Name := 'lb_titulo_tipoAlta' + epicod_epicrisis.AsString;
                          top := 6;
                          Left := 279;
                          caption := 'Tipo de alta';
                        end;

                      with TLabel.Create(panel) do
                        begin
                          Parent:= panel;
                          Name := 'lb_tipoAlta' + epicod_epicrisis.AsString;
                          top := 5;
                          Left := 345;
                          caption := epitipo_alta.AsString;
                          Font.Style := [fsBold];
                          Font.Size := 10;
                        end;

                      with TLabel.Create(panel) do
                        begin
                          Parent:= panel;
                          Name := 'lb_titulo_prof' + epicod_epicrisis.AsString;
                          top := 32;
                          Left := 282;
                          caption := 'Profesional:';
                        end;

                      with TLabel.Create(panel) do
                        begin
                          Parent:= panel;
                          Name := 'lb_prof' + epicod_epicrisis.AsString;
                          top := 31;
                          Left := 348;
                          caption := epinombre_usuario.AsString;
                          Font.Style := [fsBold];
                          Font.Size := 10;
                        end;
                    end;
              end;


            if alertastipo_epicrisis.AsInteger = 3 then // alta quirurgica
              begin
                tc_altaQuirurgica_ver.Active := false;
                tc_altaQuirurgica_ver.SQL.Text := 'EXEC tc_altaQuirurgica_ver @id_alta_quirurgica = ' + alertascod_epicrisis.AsString;
                tc_altaQuirurgica_ver.Active := true;

                if tc_altaQuirurgica_ver.RecordCount = 1 then
                  begin
                    with contenedor do
                      begin
                        with (FindComponent('panelAlerta'+ alertasid_alerta.AsString) as TPanel) do
                          begin
                            (FindComponent('lb_tipoAlerta'+ alertasid_alerta.AsString) as TLabel).Caption := 'Alta Médica';
                          end;
                      end;

                    // etiqueta fecha del Alta quirúrgica
                    with TLabel.Create(panel) do
                      begin
                        Parent := panel;
                        Name := 'lb_fechaAlerta'+ tc_altaQuirurgica_verid_alta_quirurgica.AsString;
                        Align := alNone;
                        Top := 31;
                        Left := 121;
                        Caption := tc_altaQuirurgica_verfecha.AsString;
                        Font.Style := [fsBold];
                        Font.Size := 10;
                      end;

                    with TLabel.Create(panel) do
                      begin
                        Parent:= panel;
                        Name := 'lb_titulo_tipoAlta' + tc_altaQuirurgica_verid_alta_quirurgica.AsString;
                        top := 6;
                        Left := 279;
                        caption := 'Tipo de alta';
                      end;

                    with TLabel.Create(panel) do
                      begin
                        Parent:= panel;
                        Name := 'lb_tipoAlta' + tc_altaQuirurgica_verid_alta_quirurgica.AsString;
                        top := 5;
                        Left := 345;
                        caption := tc_altaQuirurgica_vertipo_alta.AsString;
                        Font.Style := [fsBold];
                        Font.Size := 10;
                      end;

                    with TLabel.Create(panel) do
                      begin
                        Parent:= panel;
                        Name := 'lb_titulo_prof' + tc_altaQuirurgica_verid_alta_quirurgica.AsString;
                        top := 32;
                        Left := 282;
                        caption := 'Registrada por:';
                      end;

                    with TLabel.Create(panel) do
                      begin
                        Parent:= panel;
                        Name := 'lb_prof' + tc_altaQuirurgica_verid_alta_quirurgica.AsString;
                        top := 31;
                        Left := 368;
                        caption := tc_altaQuirurgica_vernombre_usuario.AsString + ' el ' + tc_altaQuirurgica_vermomento_alta.AsString;
                        Font.Style := [fsBold];
                        Font.Size := 10;
                      end;

                  end;
              end;
          end;

          //Salida del Paciente
          2:begin
            // etiqueta titulo Fecha de alerta
            with TLabel.Create(panel) do
              begin
                Parent := panel;
                Name := 'lb_tituloFecha'+ alertasid_alerta.AsString;
                Align := alNone;
                Top := 32;
                Left := 74;
                Caption := 'Fecha: ';
                Font.Size := 8;
              end;

            // etiqueta fecha de la alerta
            with TLabel.Create(panel) do
              begin
                Parent := panel;
                Name := 'lb_fechaAlerta'+ alertasid_alerta.AsString;
                Align := alNone;
                Top := 31;
                Left := 121;
                Caption := alertasfecha.AsString;
                Font.Style := [fsBold];
                Font.Size := 10;
              end;

          end;

          // Reserva de Quirófano
          3:begin
            // busco los datos de la cirugía.

            if alertasid_reserva_de_quirofano.AsInteger > 0 then
              begin
                reservas.Active := false;
                reservas.SQL.Text := 'EXEC tc_ReservaQuirofano_ver @id = '+ alertasid_reserva_de_quirofano.AsString;
                reservas.Active := true;
              end;

            if reservas.RecordCount = 1 then
              begin
                // etiqueta titulo Fecha de alerta
                with TLabel.Create(panel) do
                  begin
                    Parent := panel;
                    Name := 'lb_tituloFecha'+ alertasid_alerta.AsString;
                    Align := alNone;
                    Top := 32;
                    Left := 74;
                    Caption := 'Fecha: ';
                    Font.Size := 8;
                  end;

                // etiqueta fecha de la cirugía
                with TLabel.Create(panel) do
                  begin
                    Parent := panel;
                    Name := 'lb_fechaAlerta'+ reservasid_orden.AsString;
                    Align := alNone;
                    Top := 31;
                    Left := 121;
                    Caption := reservasinicio.AsString;
                    Font.Style := [fsBold];
                    Font.Size := 10;
                  end;

                with TLabel.Create(panel) do
                  begin
                    Parent:= panel;
                    Name := 'lb_titulo_practica' + reservasid_orden.AsString;
                    top := 6;
                    Left := 279;
                    caption := 'Práctica:';
                  end;

                with TLabel.Create(panel) do
                  begin
                    Parent:= panel;
                    Name := 'lb_practica' + reservasid_orden.AsString;
                    top := 5;
                    Left := 345;
                    caption := reservaspractica.AsString;
                    Font.Style := [fsBold];
                    Font.Size := 10;
                  end;

                with TLabel.Create(panel) do
                  begin
                    Parent:= panel;
                    Name := 'lb_titulo_prof' + reservasid_orden.AsString;
                    top := 32;
                    Left := 282;
                    caption := 'Cirujano:';
                  end;

                with TLabel.Create(panel) do
                  begin
                    Parent:= panel;
                    Name := 'lb_prof' + reservasid_orden.AsString;
                    top := 31;
                    Left := 348;
                    caption := reservasnombre_medico.AsString + ' ('+ reservasnro_medico.AsString +')';;
                    Font.Style := [fsBold];
                    Font.Size := 10;
                  end;
              end;
          end;

          //Reparación solicitada
          4:begin
            // busco los datos de la tarea de reparación asociada por el id_tarea

            if alertasid_tarea.AsInteger > 0 then
              begin
                tareas.Active := false;
                tareas.SQL.Text := 'exec tc_tareas_verUna @id_tarea = ' + alertasid_tarea.AsString;
                tareas.Active := true;
              end;

            if tareas.RecordCount = 1 then
              begin
                // etiqueta fecha solicitada
                with TLabel.Create(panel) do
                  begin
                    Parent := panel;
                    Name := 'lb_tituloFecha'+ alertasid_alerta.AsString;
                    Align := alNone;
                    Top := 23;
                    Left := 74;
                    Caption := 'Solicitada el: ';
                    Font.Size := 8;
                  end;

                // etiqueta fecha de la tarea
                with TLabel.Create(panel) do
                  begin
                    Parent := panel;
                    Name := 'lb_fechaSolicitada'+ tareasid_tarea.AsString;
                    Align := alNone;
                    Top := 23;
                    Left := 145;
                    Caption := tareasfecha.AsString;
                    Font.Style := [fsBold];
                    Font.Size := 8;
                  end;

                // etiqueta solicitada_por
                with TLabel.Create(panel) do
                  begin
                    Parent := panel;
                    Name := 'lb_solicitada_por'+ alertasid_alerta.AsString;
                    Align := alNone;
                    Top := 38;
                    Left := 74;
                    Caption := 'Solicitada por: ';
                    Font.Size := 8;
                  end;

                // etiqueta solicitada_por_nombre
                with TLabel.Create(panel) do
                  begin
                    Parent := panel;
                    Name := 'lb_solicitada_por_nombre'+ tareasid_tarea.AsString;
                    Align := alNone;
                    Top := 38;
                    Left := 145;
                    Caption := tareassolicitada_por_nombre.AsString;
                    Font.Style := [fsBold];
                    Font.Size := 8;
                  end;

                with TLabel.Create(panel) do
                  begin
                    Parent:= panel;
                    Name := 'lb_iniciadaTitulo'+ tareasid_tarea.AsString;
                    top := 6;
                    Left := 407;
                    caption := 'Tarea iniciada el: ';
                  end;

                with TLabel.Create(panel) do
                  begin
                    Parent:= panel;
                    Name := 'lb_iniciada' + tareasid_tarea.AsString;
                    top := 6;
                    Left := 500;
                    if tareasiniciada.AsString <> '' then
                      caption := tareasiniciada.AsString + ' por ' + tareasiniciada_por_nombre.AsString
                    else
                      caption := 'No iniciada';
                    Font.Style := [fsBold];
                    Font.Size := 8;
                  end;

                with TLabel.Create(panel) do
                  begin
                    Parent:= panel;
                    Name := 'lb_finalizadaTitulo'+ tareasid_tarea.AsString;
                    top := 32;
                    Left := 407;
                    caption := 'Tarea finalizada el: ';
                  end;

                with TLabel.Create(panel) do
                  begin
                    Parent:= panel;
                    Name := 'lb_finalizada' + tareasid_tarea.AsString;
                    top := 32;
                    Left := 500;
                    if tareasfinalizada.AsString <> '' then
                      caption := tareasfinalizada.AsString + ' por ' + tareasfinalizada_por_nombre.AsString
                    else
                      caption := 'No finalizada';
                    Font.Style := [fsBold];
                    Font.Size := 8;
                  end;
              end;

          end;

          //Limpieza solicitada
          5:begin
            // busco los datos de la tarea de limpieza asociada por el id_tarea

            if alertasid_tarea.AsInteger > 0 then
              begin
                tareas.Active := false;
                tareas.SQL.Text := 'exec tc_tareas_verUna @id_tarea = ' + alertasid_tarea.AsString;
                tareas.Active := true;
              end;

            if tareas.RecordCount = 1 then
              begin
                // etiqueta fecha solicitada
                with TLabel.Create(panel) do
                  begin
                    Parent := panel;
                    Name := 'lb_tituloFecha'+ alertasid_alerta.AsString;
                    Align := alNone;
                    Top := 23;
                    Left := 74;
                    Caption := 'Solicitada el: ';
                    Font.Size := 8;
                  end;

                // etiqueta fecha de la tarea
                with TLabel.Create(panel) do
                  begin
                    Parent := panel;
                    Name := 'lb_fechaSolicitada'+ tareasid_tarea.AsString;
                    Align := alNone;
                    Top := 23;
                    Left := 145;
                    Caption := tareasfecha.AsString;
                    Font.Style := [fsBold];
                    Font.Size := 8;
                  end;

                // etiqueta solicitada_por
                with TLabel.Create(panel) do
                  begin
                    Parent := panel;
                    Name := 'lb_solicitada_por'+ alertasid_alerta.AsString;
                    Align := alNone;
                    Top := 38;
                    Left := 74;
                    Caption := 'Solicitada por: ';
                    Font.Size := 8;
                  end;

                // etiqueta solicitada_por_nombre
                with TLabel.Create(panel) do
                  begin
                    Parent := panel;
                    Name := 'lb_solicitada_por_nombre'+ tareasid_tarea.AsString;
                    Align := alNone;
                    Top := 38;
                    Left := 145;
                    Caption := tareassolicitada_por_nombre.AsString;
                    Font.Style := [fsBold];
                    Font.Size := 8;
                  end;

                with TLabel.Create(panel) do
                  begin
                    Parent:= panel;
                    Name := 'lb_iniciadaTitulo'+ tareasid_tarea.AsString;
                    top := 6;
                    Left := 407;
                    caption := 'Tarea iniciada el: ';
                  end;

                with TLabel.Create(panel) do
                  begin
                    Parent:= panel;
                    Name := 'lb_iniciada' + tareasid_tarea.AsString;
                    top := 6;
                    Left := 500;
                    if tareasiniciada.AsString <> '' then
                      caption := tareasiniciada.AsString + ' por ' + tareasiniciada_por_nombre.AsString
                    else
                      caption := 'No iniciada';
                    Font.Style := [fsBold];
                    Font.Size := 8;
                  end;

                with TLabel.Create(panel) do
                  begin
                    Parent:= panel;
                    Name := 'lb_finalizadaTitulo'+ tareasid_tarea.AsString;
                    top := 32;
                    Left := 407;
                    caption := 'Tarea finalizada el: ';
                  end;

                with TLabel.Create(panel) do
                  begin
                    Parent:= panel;
                    Name := 'lb_finalizada' + tareasid_tarea.AsString;
                    top := 32;
                    Left := 500;
                    if tareasfinalizada.AsString <> '' then
                      caption := tareasfinalizada.AsString + ' por ' + tareasfinalizada_por_nombre.AsString
                    else
                      caption := 'No finalizada';
                    Font.Style := [fsBold];
                    Font.Size := 8;
                  end;
              end;
          end;

          // Paciente aislado
          6:begin
            // busco los datos del paciente aislado.

            if alertasid_paciente_aislado.AsInteger > 0 then
              begin
                pac_aislados.Active := false;
                pac_aislados.SQL.Text := 'EXEC tc_pacienteAislado_ver @id = ' + alertasid_paciente_aislado.AsString;
                pac_aislados.Active := true;
              end;

            if pac_aislados.RecordCount = 1 then
              begin
                // etiqueta fecha desde
                with TLabel.Create(panel) do
                  begin
                    Parent := panel;
                    Name := 'lb_tituloDesde'+ pac_aisladosid_registro.AsString;
                    Align := alNone;
                    Top := 23;
                    Left := 74;
                    Caption := 'Desde: ';
                    Font.Size := 8;
                  end;

                // fecha desde
                with TLabel.Create(panel) do
                  begin
                    Parent := panel;
                    Name := 'lb_desde'+ pac_aisladosid_registro.AsString;
                    Align := alNone;
                    Top := 23;
                    Left := 145;
                    Caption := pac_aisladosdesde.AsString;
                    Font.Style := [fsBold];
                    Font.Size := 8;
                  end;

                // etiqueta fecha hasta
                with TLabel.Create(panel) do
                  begin
                    Parent := panel;
                    Name := 'lb_hasta_tit'+ pac_aisladosid_registro.AsString;
                    Align := alNone;
                    Top := 38;
                    Left := 74;
                    Caption := 'Hasta: ';
                    Font.Size := 8;
                  end;

                // fecha hasta
                with TLabel.Create(panel) do
                  begin
                    Parent := panel;
                    Name := 'lb_hasta'+ pac_aisladosid_registro.AsString;
                    Align := alNone;
                    Top := 38;
                    Left := 145;
                    Caption := pac_aisladoshasta.AsString;
                    Font.Style := [fsBold];
                    Font.Size := 8;
                  end;

                with TLabel.Create(panel) do
                  begin
                    Parent:= panel;
                    Name := 'lb_detalles_tit'+ pac_aisladosid_registro.AsString;;
                    top := 6;
                    Left := 407;
                    caption := 'Detalles: ';
                  end;

                with TLabel.Create(panel) do
                  begin
                    Parent:= panel;
                    Name := 'lb_detalles' + pac_aisladosid_registro.AsString;
                    top := 21;
                    Left := 407;
                    caption := pac_aisladosobservaciones.AsString;
                    Font.Style := [fsBold];
                    Font.Size := 8;
                  end;
              end;
          end;

          // ingreso de paciente
          7:begin
            // etiqueta fecha
            with TLabel.Create(panel) do
              begin
                Parent := panel;
                Name := 'lb_titulofecha'+ alertasid_alerta.AsString;
                Align := alNone;
                Top := 31;
                Left := 74;
                Caption := 'Fecha: ';
                Font.Size := 8;
              end;

            // fecha
            with TLabel.Create(panel) do
              begin
                Parent := panel;
                Name := 'lb_desde'+ alertasid_alerta.AsString;
                Align := alNone;
                Top := 30;
                Left := 113;
                Caption := alertasfecha.AsString;
                Font.Style := [fsBold];
                Font.Size := 8;
              end;
          end;

          //Reparación finalizada
          8:begin
            // etiqueta fecha
            with TLabel.Create(panel) do
              begin
                Parent := panel;
                Name := 'lb_titulofecha'+ alertasid_alerta.AsString;
                Align := alNone;
                Top := 31;
                Left := 74;
                Caption := 'Fecha: ';
                Font.Size := 8;
              end;

            // fecha
            with TLabel.Create(panel) do
              begin
                Parent := panel;
                Name := 'lb_desde'+ alertasid_alerta.AsString;
                Align := alNone;
                Top := 30;
                Left := 113;
                Caption := alertasfecha.AsString;
                Font.Style := [fsBold];
                Font.Size := 8;
              end;

          end;

          // limpieza finalizada
          9:begin
            // etiqueta fecha
            with TLabel.Create(panel) do
              begin
                Parent := panel;
                Name := 'lb_titulofecha'+ alertasid_alerta.AsString;
                Align := alNone;
                Top := 31;
                Left := 74;
                Caption := 'Fecha: ';
                Font.Size := 8;
              end;

            // fecha
            with TLabel.Create(panel) do
              begin
                Parent := panel;
                Name := 'lb_desde'+ alertasid_alerta.AsString;
                Align := alNone;
                Top := 30;
                Left := 113;
                Caption := alertasfecha.AsString;
                Font.Style := [fsBold];
                Font.Size := 8;
              end;
          end;

          //Reserva de Cama
          20:begin
            // busco los datos de la reserva
            camaAsignada.Active := false;
            camaAsignada.SQL.Text := 'EXEC tc_CamaAsignadaAlFinalizarCirugia @id_cama = ' + camasid_cama.AsString;
            camaAsignada.Active := true;

            if camaAsignada.RecordCount = 1 then
              begin
                // etiqueta titulo cama reservada
                with TLabel.Create(panel) do
                  begin
                    Parent := panel;
                    Name := 'lb_titulocamaReservadaXX';
                    Align := alNone;
                    Top := 31;
                    Left := 74;
                    Caption := 'Cama reservada: ';
                    Font.Size := 8;
                  end;

                // etiqueta cama reservada
                with TLabel.Create(panel) do
                  begin
                    Parent := panel;
                    Name := 'lb_camaReservadaXX';
                    Align := alNone;
                    Top := 31;
                    Left := 170;
                    Caption := camaAsignadacama_destino.AsString;
                    Font.Style := [fsBold];
                    Font.Size := 8;
                  end;

                // etiqueta reservada por
                with TLabel.Create(panel) do
                  begin
                    Parent := panel;
                    Name := 'lb_camareservada_porXX';
                    Align := alNone;
                    Top := 31;
                    Left := 300;
                    Caption := 'Reservada por: ' + camaAsignadareservada_por_nombre.AsString;
                    Font.Size := 8;
                  end;
              end;
          end;

          //Cambio de cama autorizacion
          12:begin
            // busco los datos de la solicitud de cambio de cama
            tc_camaCambio_solicitud_ver.Active := false;
            tc_camaCambio_solicitud_ver.SQL.Text := 'EXEC tc_camaCambio_solicitud_ver @id_solicitudCambio = ' + alertasid_solicitudCambio.AsString;
            tc_camaCambio_solicitud_ver.Active := true;

            if tc_camaCambio_solicitud_ver.RecordCount = 1 then
              begin
                // etiqueta titulo estado
                with TLabel.Create(panel) do
                  begin
                    Parent := panel;
                    Name := 'lb_tit_etiquetaestado' + tc_camaCambio_solicitud_verid_solicitudCambio.AsString;
                    Align := alNone;
                    Top := 24;
                    Left := 74;
                    Caption := 'Estado de la solicitud:';
                    Font.Size := 8;
                  end;

                // verifico si el cambio de cama fue autorizado o no.
                if tc_camaCambio_solicitud_verautorizado.AsInteger = 1 then
                  begin
                    // etiqueta estado
                    with TLabel.Create(panel) do
                      begin
                        Parent := panel;
                        Name := 'lb_estado'+ tc_camaCambio_solicitud_verid_solicitudCambio.AsString;
                        Align := alNone;
                        Top := 24;
                        Left := 190;
                        Caption := 'Cambio de cama autorizado';
                        Font.Style := [fsBold];
                        Font.Size := 8;
                      end;

                    // etiqueta cama destino
                    with TLabel.Create(panel) do
                      begin
                        Parent := panel;
                        Name := 'lb_tit_camadestino'+ tc_camaCambio_solicitud_verid_solicitudCambio.AsString;
                        Align := alNone;
                        Top := 40;
                        Left := 74;
                        Caption := 'Cambiar a la cama:';
                        Font.Size := 8;
                      end;

                    // etiqueta cama destino
                    with TLabel.Create(panel) do
                      begin
                        Parent := panel;
                        Name := 'lb_camadestino'+ tc_camaCambio_solicitud_verid_solicitudCambio.AsString;
                        Align := alNone;
                        Top := 40;
                        Left := 170;
                        Caption := tc_camaCambio_solicitud_vercama_destino.AsString;
                        Font.Style := [fsBold];
                        Font.Size := 8;
                      end;
                  end
                else
                  begin
                    // etiqueta estado
                    with TLabel.Create(panel) do
                      begin
                        Parent := panel;
                        Name := 'lb_estado'+ tc_camaCambio_solicitud_verid_solicitudCambio.AsString;
                        Align := alNone;
                        Top := 31;
                        Left := 170;
                        Caption := 'Cambio de cama no autorizado';
                        Font.Style := [fsBold];
                        Font.Size := 8;
                      end;
                  end;

              end;
          end;

          //Orden de cambio de cama
          14:begin
            // busco los datos de la solicitud de cambio de cama
            tc_camaCambio_solicitud_ver.Active := false;
            tc_camaCambio_solicitud_ver.SQL.Text := 'EXEC tc_camaCambio_solicitud_ver @id_solicitudCambio = ' + alertasid_solicitudCambio.AsString;
            tc_camaCambio_solicitud_ver.Active := true;

            // etiqueta cama destino
            with TLabel.Create(panel) do
              begin
                Parent := panel;
                Name := 'lb_tit_camadestino'+ tc_camaCambio_solicitud_verid_solicitudCambio.AsString;
                Align := alNone;
                Top := 30;
                Left := 74;
                Caption := 'Admisión ordena cambiar el paciente a la cama:';
                Font.Size := 8;
              end;

            // etiqueta cama destino
            with TLabel.Create(panel) do
              begin
                Parent := panel;
                Name := 'lb_camadestino'+ tc_camaCambio_solicitud_verid_solicitudCambio.AsString;
                Align := alNone;
                Top := 30;
                Left := 305;
                Caption := tc_camaCambio_solicitud_vercama_destino.AsString;
                Font.Style := [fsBold];
                Font.Size := 8;
              end;
          end;
        end;

        // BOTON DE LA ALERTA
        with TSpeedButton.Create(panel) do
          begin
            parent := panel;
            Name := 'botonAlerta'+ alertasid_alerta.AsString;
            Align := alClient;
            Flat := true;
            OnClick := clicAlerta;
            Cursor := crHandPoint;
          end;

        // panel separador
        psep := TPanel.Create(contenedor);
        psep.Parent := contenedor;
        psep.Name := 'separador'+alertasid_alerta.AsString;
        psep.Align := alTop;
        psep.Height := 10;
        psep.Caption := '';
        psep.BevelOuter := bvNone;


        alertas.Next;
      until alertas.Eof;
    end;
end;

function Tform_DetalleCama.permisosAltaProbable(cod_usuario: integer): boolean;
var
  res:boolean;
begin
  // busco si el usuario tiene permisos para ver el botón Alta probable.
  sp_permisosModulo_usuario.Parameters.ParamByName('cod_modulo').Value := 45;
  sp_permisosModulo_usuario.Parameters.ParamByName('cod_usuario').Value := cod_usuario;
  sp_permisosModulo_usuario.ExecProc;

  if sp_permisosModulo_usuario.Parameters.ParamByName('RETURN_VALUE').Value = 1  then
    res := true
  else
    res := false;

  permisosAltaProbable := res;
end;

function Tform_DetalleCama.textToDate(DateStr: string): TDateTime;
var
  fs: TFormatSettings;
begin
  FillChar(fs,SizeOf(fs),0);
  GetLocaleFormatSettings(LOCALE_SYSTEM_DEFAULT,fs);
  fs.ShortDateFormat :='yyyy-mm-dd';
  fs.ShortTimeFormat :='hh:mm:ss';
  fs.DateSeparator := '-';
  fs.TimeSeparator := ':';

  textToDate := StrToDateTime(DateStr,fs);
end;

procedure Tform_DetalleCama.botonHistorialClick(Sender: TObject);
begin
  Application.CreateForm(Tform_historialCama, form_historialCama);
  form_historialCama.ShowModal;
end;

procedure Tform_DetalleCama.VerificarCamaAsignada(idCama: integer);
begin
  camaAsignada.Active := false;
  camaAsignada.SQL.Text := 'EXEC tc_CamaAsignadaAlFinalizarCirugia @id_cama = ' + inttostr(idCama);
  camaAsignada.Active := true;

  if camaAsignada.RecordCount > 0 then
    begin
      panel_camaAsignada.Visible := true;
      lb_cama_reservada.Caption := camaAsignadacama_destino.AsString;
      lb_reservada_por.Caption := 'Reservada por: ' + camaAsignadareservada_por_nombre.AsString;
    end
  else
    begin
      panel_camaAsignada.Visible := false;
      lb_cama_reservada.Caption := '';
      lb_reservada_por.Caption := '';
    end;
end;

end.
