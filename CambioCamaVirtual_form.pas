unit CambioCamaVirtual_form;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Data.DB, Vcl.StdCtrls, Vcl.Buttons,
  Vcl.Grids, Vcl.DBGrids, Data.Win.ADODB, REST.Types, FireDAC.Stan.Intf,
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS,
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Comp.DataSet,
  FireDAC.Comp.Client, REST.Response.Adapter, REST.Client, Data.Bind.Components,
  Data.Bind.ObjectScope, System.UITypes;

type
  Tform_CambioCamaVirtual = class(TForm)
    DBGrid1: TDBGrid;
    botonCancelar: TBitBtn;
    botonCambiar: TBitBtn;
    Label1: TLabel;
    camasDisponibles: TADOQuery;
    camasDisponiblesid_cama: TIntegerField;
    camasDisponiblesid_habitacion: TIntegerField;
    camasDisponiblescama: TStringField;
    camasDisponiblesid_estado: TIntegerField;
    camasDisponiblesid_tipo_internacion: TIntegerField;
    camasDisponiblescama_en_aislamiento: TIntegerField;
    camasDisponibleslimpia: TIntegerField;
    camasDisponibleshc: TIntegerField;
    camasDisponiblesid_orden_global: TIntegerField;
    camasDisponiblesvirtual: TIntegerField;
    camasDisponiblesid_camaUCI: TIntegerField;
    camasDisponiblesorden: TIntegerField;
    camasDisponiblesid_markey: TIntegerField;
    camasDisponiblessoloAltaMedica: TIntegerField;
    DS_camasDisponibles: TDataSource;
    CambioCamaClient: TRESTClient;
    CambioCamaRequest: TRESTRequest;
    CambioCamaResponse: TRESTResponse;
    CambioCamaDSA: TRESTResponseDataSetAdapter;
    CambioCama: TFDMemTable;
    CambioCamaInfo: TWideStringField;
    CambioCamaId: TWideStringField;
    CambioCamaIsSuccessful: TWideStringField;
    tc_CamasCambio_Virtual: TADOStoredProc;
    markey_cambiarCamaCli: TRESTClient;
    markey_cambiarCamaReq: TRESTRequest;
    markey_cambiarCamaRes: TRESTResponse;
    markey_cambiarCamaDSA: TRESTResponseDataSetAdapter;
    markey_cambiarCama: TFDMemTable;
    procedure FormCreate(Sender: TObject);
    procedure botonCancelarClick(Sender: TObject);
    procedure ActualizarCamasDisponibles;
    procedure FormActivate(Sender: TObject);
    procedure botonCambiarClick(Sender: TObject);
    function Markey_cambioCama(id_camaorigen,id_camadestino,id_internacion,id_paciente:integer): integer;
    function Biocom_cambioCama(tokenAcceso: string; idOrdenGlobal, idCamaDestino: integer): integer;
  private
    { Private declarations }
  public
    { Public declarations }
    id_servicio:string;
  end;

var
  form_CambioCamaVirtual: Tform_CambioCamaVirtual;

implementation

{$R *.dfm}

uses DetalleCama_form, Tablero_form;

procedure Tform_CambioCamaVirtual.ActualizarCamasDisponibles;
begin
  camasDisponibles.Active := false;
  camasDisponibles.SQL.Text := 'exec tc_camasAltaMedica_disponibles @id_servicio = ' + id_servicio;
  camasDisponibles.Active := true;

  if camasDisponibles.RecordCount > 0 then
    botonCambiar.Enabled := true
  else
    botonCambiar.Enabled := false;
end;

function Tform_CambioCamaVirtual.Biocom_cambioCama(tokenAcceso: string; idOrdenGlobal, idCamaDestino: integer): integer;
begin
  CambioCamaClient.BaseURL := form_Tablero.urlApiInternacion + 'CambioDeCama';
  CambioCamaRequest.Params.ParameterByName('TokenAcceso').Value := tokenAcceso;
  CambioCamaRequest.Params.ParameterByName('IdInternacionGlobal').Value := idOrdenGlobal.ToString;
  CambioCamaRequest.Params.ParameterByName('IdCamaDestino').Value := idCamaDestino.ToString;
  CambioCamaRequest.Execute;

  Biocom_cambioCama := CambioCamaResponse.StatusCode;
end;

procedure Tform_CambioCamaVirtual.botonCambiarClick(Sender: TObject);
var
  mensaje:string;
  statusCodeMarkey, statusCodeBiocom:integer;
begin
  //realizo el cambio de cama en MARKEY
  statusCodeMarkey := Markey_cambioCama(form_DetalleCama.camasid_markey.AsInteger,camasDisponiblesid_markey.AsInteger, form_DetalleCama.id_internacion_markey,form_DetalleCama.id_paciente_markey);
  if statusCodeMarkey <> 200 then
    begin
      // ERROR - El paciente no fue cambiado de cama en markey
      mensaje := 'ERROR: el paciente no fue cambiado de cama en MARKEY,' +#13+'por lo tando todo el proceso de cambio de cama fue cancelado.';
      mensaje := mensaje + #13+#13+ 'Status code: ' + statusCodeMarkey.ToString + #13 + 'WS: https://clinicaadventista.markey.com.ar/APIMarkeyCAB/api/cambiarCama';
      mensaje := mensaje + #13+#13+ 'Reporte este error a Sistemas.';
      MessageDlg(mensaje,mtError,[mbOk],0);
    end
  else
    begin
      // El paciente fue cambiado en Markey

      // cambio de cama al paciente en Biocom.
      statusCodeBiocom := Biocom_cambioCama(form_Tablero.tokenInternacion,form_DetalleCama.camasid_orden_global.AsInteger,camasDisponiblesid_cama.AsInteger);
      if(statusCodeBiocom = 200) then
        begin
          // cambio de cama al paciente en el Tablero
          tc_CamasCambio_Virtual.Parameters.ParamByName('id_cama_actual').Value := form_DetalleCama.camasid_cama.AsInteger;
          tc_CamasCambio_Virtual.Parameters.ParamByName('id_cama_destino').Value := camasDisponiblesid_cama.AsInteger;
          tc_CamasCambio_Virtual.Parameters.ParamByName('id_orden_global').Value := form_DetalleCama.camasid_orden_global.AsInteger;
          tc_CamasCambio_Virtual.Parameters.ParamByName('cod_usuario').Value := form_Tablero.cod_usuario;
          tc_CamasCambio_Virtual.ExecProc;

          if tc_CamasCambio_Virtual.Parameters.ParamByName('RETURN_VALUE').Value = 2 then
            begin
              MessageDlg(tc_CamasCambio_Virtual.Parameters.ParamByName('mensaje').Value,mtInformation,[mbOk],0);
              Close;
            end
          else
            begin
              mensaje := 'ERROR' + #13 + tc_CamasCambio_Virtual.Parameters.ParamByName('mensaje').Value;
              mensaje := mensaje + #13 + 'Store procedure: tc_CamasCambio_Virtual';
              mensaje := mensaje + #13+#13+ 'Reporte este error a Sistemas.';
              MessageDlg(mensaje,mtError,[mbOk],0);
            end;
        end
      else
        begin
          mensaje := 'El paciente fue cambiado de cama en Markey, pero no fue posible cambiarlo de cama en BIOCOM.';
          mensaje := mensaje + #13 + 'Status code: ' + StatusCodeBiocom.ToString + #13 +'WS: ' + CambioCamaClient.BaseURL;
          mensaje := mensaje + #13+#13+ 'Reporte este error a Sistemas.';
          MessageDlg(mensaje + #13 + #13 + mensaje ,mtError,[mbOk],0);
        end;
    end;
end;

procedure Tform_CambioCamaVirtual.botonCancelarClick(Sender: TObject);
begin
  Close;
end;

procedure Tform_CambioCamaVirtual.FormActivate(Sender: TObject);
begin
  ActualizarCamasDisponibles;
end;

procedure Tform_CambioCamaVirtual.FormCreate(Sender: TObject);
begin
  form_CambioCamaVirtual.Constraints.MaxWidth := 358;
  form_CambioCamaVirtual.Constraints.MaxHeight := 361;
  form_CambioCamaVirtual.Position := poScreenCenter;
  botonCambiar.Caption := 'Registrar' + #13 + 'cambio';

  id_servicio := form_Tablero.servicio.ToString;
end;

function Tform_CambioCamaVirtual.Markey_cambioCama(id_camaorigen,id_camadestino,id_internacion,id_paciente:integer): integer;
begin
  // ejecuto el cambio de cama en Markey
  markey_cambiarCamaCli.BaseURL := 'https://clinicaadventista.markey.com.ar/APIMarkeyCAB/api/cambiarCama?APIKey=d5e75bde-205b-4468-86ec-67e7160bad2e&id_camaorigen='+ id_camaorigen.ToString +'&id_camadestino='+id_camadestino.ToString +'&id_internacion='+ id_internacion.ToString +'&Id_Paciente=' + id_paciente.ToString;
  markey_cambiarCamaReq.Execute;
  Markey_cambioCama := markey_cambiarCamaRes.StatusCode;
end;

end.
