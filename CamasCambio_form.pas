unit CamasCambio_form;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Data.DB, Data.Win.ADODB, Vcl.StdCtrls,
  Vcl.Buttons, Vcl.ExtCtrls, Vcl.Grids, Vcl.DBGrids, REST.Types,
  FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, REST.Response.Adapter, REST.Client,
  Data.Bind.Components, Data.Bind.ObjectScope, System.UITypes, Vcl.DBCtrls;

type
  Tform_CamasCambio = class(TForm)
    cambios: TADOQuery;
    tc_camasCambio_solicitud: TADOStoredProc;
    DS_cambios: TDataSource;
    Panel1: TPanel;
    botonSalir: TBitBtn;
    cambiosid_orden_global: TIntegerField;
    cambiosfecha_solicitado: TDateTimeField;
    cambiosid_cama: TIntegerField;
    cambiossolicitado_por: TIntegerField;
    cambiossolicitado_por_nombre: TStringField;
    cambiosrealizado: TDateTimeField;
    cambiosrealizado_por: TIntegerField;
    cambiosrealizado_por_nombre: TStringField;
    cambiosid_cama_destino: TIntegerField;
    cambioscama: TStringField;
    cambioshc: TIntegerField;
    cambioscancelado: TDateTimeField;
    cambioscancelado_por: TIntegerField;
    cambioscancelado_por_nombre: TStringField;
    cambiosautorizado: TIntegerField;
    cambiosestado: TStringField;
    cambiosautorizado_fecha: TDateTimeField;
    cambiosautorizado_por: TIntegerField;
    cambiosautorizado_por_nombre: TStringField;
    botonActualizar: TBitBtn;
    cambiosid_solicitudCambio: TAutoIncField;
    cambiar: TADOStoredProc;
    cancelar: TADOStoredProc;
    panelSolicitud: TPanel;
    lb_autorizado_por: TLabel;
    Label4: TLabel;
    Label3: TLabel;
    lb_estado: TLabel;
    Label2: TLabel;
    lb_solicitado_por: TLabel;
    lb_solicitado_fecha: TLabel;
    Label1: TLabel;
    Label6: TLabel;
    lb_cama: TLabel;
    lb_tit_fecha: TLabel;
    lb_fecha_estado: TLabel;
    botonCambiar: TBitBtn;
    botonEliminar: TBitBtn;
    panelSolicitar: TPanel;
    Label8: TLabel;
    botonSolicitar: TBitBtn;
    Label9: TLabel;
    DBGrid1: TDBGrid;
    DBText1: TDBText;
    motivos: TADOQuery;
    motivosid_solicitudCambio: TIntegerField;
    motivosid_motivo: TIntegerField;
    motivosmotivo: TStringField;
    DS_motivos: TDataSource;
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
    cambiosid_markey: TIntegerField;
    cambiarCamaCli: TRESTClient;
    cambiarCamaReq: TRESTRequest;
    cambiarCamaRes: TRESTResponse;
    cambiarCamaDSA: TRESTResponseDataSetAdapter;
    cambiarCama: TFDMemTable;
    panelCambioVirtual: TPanel;
    Bevel1: TBevel;
    Label7: TLabel;
    Label5: TLabel;
    botonCambioVirtual: TBitBtn;
    cambioDeCamaCli: TRESTClient;
    cambioDeCamaReq: TRESTRequest;
    cambioDeCamaRes: TRESTResponse;
    cambioDeCamaDSA: TRESTResponseDataSetAdapter;
    cambioDeCama: TFDMemTable;
    cambioDeCamaCodigoEstadoHTTP: TFloatField;
    cambioDeCamaMessage: TWideStringField;
    procedure FormCreate(Sender: TObject);
    procedure botonSalirClick(Sender: TObject);
    procedure botonSolicitarClick(Sender: TObject);
    procedure Actualizar;
    procedure DS_cambiosDataChange(Sender: TObject; Field: TField);
    procedure botonActualizarClick(Sender: TObject);
    procedure FormActivate(Sender: TObject);
    procedure EstadoBotonCambiar;
    procedure botonCambiarClick(Sender: TObject);
    procedure botonEliminarClick(Sender: TObject);
    procedure DBGrid1DblClick(Sender: TObject);
    function Markey_cambioCama(id_camaorigen, id_camadestino:integer):boolean;
    procedure botonCambioVirtualClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
   form_CamasCambio: Tform_CamasCambio;

implementation

{$R *.dfm}

uses DetalleCama_form, Tablero_form, tc_CambioCamaMotivo_form,
  CambioCamaVirtual_form;

procedure Tform_CamasCambio.Actualizar;
begin
  cambios.Active := false;
  cambios.SQL.Text := 'EXEC tc_camasCambio_solicitudes_ver @id_cama = :id_cama, @id_orden_global = :id_orden_global';
  cambios.Parameters.ParamByName('id_cama').Value := form_DetalleCama.camasid_cama.AsInteger;
  cambios.Parameters.ParamByName('id_orden_global').Value := form_DetalleCama.camasid_orden_global.AsInteger;
  cambios.Active := true;

  if cambios.RecordCount > 0 then
    begin
      panelSolicitud.Visible := true;
      botonEliminar.Enabled := true;

      lb_solicitado_fecha.Caption := cambiosfecha_solicitado.AsString;
      lb_solicitado_por.Caption := cambiossolicitado_por_nombre.AsString;
      lb_estado.Caption := cambiosestado.AsString;
      lb_autorizado_por.Caption := cambiosautorizado_por_nombre.AsString;
      lb_fecha_estado.Caption := cambiosautorizado_fecha.AsString;
      lb_cama.Caption := cambioscama.AsString;

      // motivos
      motivos.Active := false;
      motivos.SQL.Text := 'EXEC tc_solicitudCambio_Motivos_ver @id_solicitudCambio = ' +  cambiosid_solicitudCambio.AsString;
      motivos.Active := true;

      EstadoBotonCambiar;
    end
  else
    begin
      panelSolicitud.Visible := false;
      botonEliminar.Enabled := false;
      botonCambiar.Enabled  := false;

      if form_DetalleCama.altaMedicaOK = 1 then // tiene el alta médica
        panelCambioVirtual.Visible := true
      else
        panelCambioVirtual.Visible := false;
    end;
end;

procedure Tform_CamasCambio.botonActualizarClick(Sender: TObject);
begin
  Actualizar;
end;

procedure Tform_CamasCambio.botonCambiarClick(Sender: TObject);
var
  mensaje:string;
begin
  // realizar el cambio en Biocom
  cambioDeCamaCli.BaseURL := form_Tablero.urlApiInternacion + 'CambioDeCama';
  cambioDeCamaReq.Params[0].Value := form_Tablero.tokenInternacion;
  cambioDeCamaReq.Params[1].Value := cambiosid_orden_global.AsString;
  cambioDeCamaReq.Params[2].Value := cambiosid_cama_destino.AsString;
  cambioDeCamaReq.Execute;

  if(cambioDeCamaRes.StatusCode = 200)then
    begin
      cambiar.Parameters.ParamByName('id_solicitudCambio').Value :=  cambiosid_solicitudCambio.AsInteger;
      cambiar.Parameters.ParamByName('cod_usuario').Value := form_Tablero.cod_usuario;
      cambiar.ExecProc;
      if cambiar.Parameters.ParamByName('RETURN_VALUE').Value = 2 then
        begin
          //  realizo el cambio de cama en MARKEY
          if Markey_cambioCama(form_DetalleCama.camasid_markey.AsInteger,cambiosid_markey.AsInteger) = false then
            MessageDlg('ERROR: el paciente no fue cambiado de cama en MARKEY.',mtError,[mbOk],0);


          MessageDlg(cambiar.Parameters.ParamByName('mensaje').Value,mtInformation,[mbOk],0);
          Close;
        end
      else
        begin
          MessageDlg(cambiar.Parameters.ParamByName('mensaje').Value,mtError,[mbOk],0);
        end;
    end
  else
    begin
      cambioDeCamaRes.RootElement := 'Info';
      mensaje := cambioDeCamaMessage.AsString + #13+#13 +'Verifique con el supervisor de enfermería si hay alguna condición de aislamiento que debe ser autorizada para poder realizar el cambio de cama.';
      MessageDlg(mensaje,mtError,[mbOk],0);
    end;

  Actualizar;
end;

procedure Tform_CamasCambio.botonCambioVirtualClick(Sender: TObject);
begin
  Application.CreateForm(Tform_CambioCamaVirtual, form_CambioCamaVirtual);
  form_CambioCamaVirtual.ShowModal;
end;

procedure Tform_CamasCambio.botonEliminarClick(Sender: TObject);
begin
  if MessageDlg('¿Está seguro que desea cancelar esta solicitud de cambio de cama? Esta acción no puede deshacerse.',mtConfirmation,[mbNo,mbYes],0) = mrYes then
    begin
      cancelar.Parameters.ParamByName('id_solicitudCambio').Value := cambiosid_solicitudCambio.AsInteger;
      cancelar.Parameters.ParamByName('cod_usuario').Value := form_Tablero.cod_usuario;
      cancelar.ExecProc;

      if(cancelar.Parameters.ParamByName('RETURN_VALUE').Value = 1) then
        begin
          MessageDlg(cancelar.Parameters.ParamByName('mensaje').Value,mtInformation,[mbOk],0);
          Close;
        end
      else
        begin
          MessageDlg(cancelar.Parameters.ParamByName('mensaje').Value,mtError,[mbOk],0);
        end;

      Actualizar;
    end;
end;

procedure Tform_CamasCambio.botonSalirClick(Sender: TObject);
begin
  Close;
end;

procedure Tform_CamasCambio.botonSolicitarClick(Sender: TObject);
begin
  if cambios.RecordCount = 0 then
    begin
      Application.CreateForm(Tform_tc_CambioCamaMotivo, form_tc_CambioCamaMotivo);
      form_tc_CambioCamaMotivo.ShowModal;
      Actualizar;
    end
  else
    begin
      MessageDlg('Ya hay una solicitud de cambio de cama para este paciente.' + #13 + 'No podrá hacer nuevas solicitudes hasta que esta sea procesada o cancelada.',mtError,[mbOk],0);
    end;
end;

procedure Tform_CamasCambio.DBGrid1DblClick(Sender: TObject);
begin
  if cambios.RecordCount > 0 then
    begin
      if cambiosautorizado.AsInteger = 1 then
        botonCambiar.Click;
    end
end;

procedure Tform_CamasCambio.DS_cambiosDataChange(Sender: TObject;
  Field: TField);
begin
  EstadoBotonCambiar;
end;

procedure Tform_CamasCambio.EstadoBotonCambiar;
begin
  if cambios.RecordCount > 0 then
    begin
      if cambiosautorizado.AsInteger = 1 then
        botonCambiar.Enabled := true
      else
        botonCambiar.Enabled := false;
    end;
end;

procedure Tform_CamasCambio.FormActivate(Sender: TObject);
begin
  Actualizar;
end;

procedure Tform_CamasCambio.FormCreate(Sender: TObject);
begin
  botonSolicitar.Caption  := 'Solicitar' + #13 + 'Autorización';
  botonCambiar.Caption    := 'Registrar' + #13 + 'Cambio';
  botonEliminar.Caption   := 'Cancelar' + #13 + 'Solicitud';
  botonCambioVirtual.Caption := 'Cambio' + #13 + 'Virtual';
end;

function Tform_CamasCambio.Markey_cambioCama(id_camaorigen, id_camadestino:integer):boolean;
var
  id_internacion, id_paciente:string;
begin
  // busco el id_internacion y el id_Paciente, a partir de la cama de origen
  obtenerCamaCli.BaseURL := 'https://clinicaadventista.markey.com.ar/APIMarkeyCAB/api/camas/obtenerCama?APIKey=d5e75bde-205b-4468-86ec-67e7160bad2e&id_cama=' + inttostr(id_camaorigen);
  obtenerCamaReq.Execute;
  if(obtenerCamaRes.StatusCode = 200)then
    begin
      // realizo el cambio de cama
      id_internacion := obtenerCamaid_internacion.AsString;
      id_paciente := obtenerCamaId_Paciente.AsString;

      // ejecuto el cambio de cama en Markey
      cambiarCamaCli.BaseURL := 'https://clinicaadventista.markey.com.ar/APIMarkeyCAB/api/cambiarCama?APIKey=d5e75bde-205b-4468-86ec-67e7160bad2e&id_camaorigen='+ id_camaorigen.ToString +'&id_camadestino='+id_camadestino.ToString +'&id_internacion='+ id_internacion +'&Id_Paciente=' + id_paciente;
      cambiarCamaReq.Execute;
      if(cambiarCamaRes.StatusCode <> 200)then
        Markey_cambioCama := false
      else
        Markey_cambioCama := true;
    end
  else
    begin
      MessageDlg('ERROR: el paciente no fue cambiado de cama en MARKEY.',mtError,[mbOk],0);
      Markey_cambioCama := false;
    end;
end;

end.
