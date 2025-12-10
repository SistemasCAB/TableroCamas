unit tc_CambioCama_UCI_form;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Data.DB, Data.Win.ADODB, Vcl.Grids,
  Vcl.DBGrids, Vcl.StdCtrls, Vcl.Buttons, Vcl.ExtCtrls, REST.Types,
  FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, REST.Response.Adapter, REST.Client,
  Data.Bind.Components, Data.Bind.ObjectScope, System.UITypes;

type
  Tform_tc_CambioCama_UCI = class(TForm)
    Bevel1: TBevel;
    Label1: TLabel;
    cama: TLabel;
    Label2: TLabel;
    nombre_paciente: TLabel;
    Label3: TLabel;
    hc: TLabel;
    Label4: TLabel;
    sexo: TLabel;
    Label5: TLabel;
    botonSalir: TBitBtn;
    botonAutorizar: TBitBtn;
    DBGrid1: TDBGrid;
    camasDisponibles: TADOQuery;
    DS_camasDisponibles: TDataSource;
    tc_CamasCambio_UCI: TADOStoredProc;
    tc_CamasCambio_Quirofano: TADOStoredProc;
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
    cambiarCamaCli: TRESTClient;
    cambiarCamaReq: TRESTRequest;
    cambiarCamaRes: TRESTResponse;
    cambiarCamaDSA: TRESTResponseDataSetAdapter;
    cambiarCama: TFDMemTable;
    camasDisponiblesid_cama: TIntegerField;
    camasDisponiblesid_habitacion: TIntegerField;
    camasDisponibleshabitacion: TStringField;
    camasDisponiblespiso: TIntegerField;
    camasDisponiblescama: TStringField;
    camasDisponiblesid_estado: TIntegerField;
    camasDisponiblescompartida: TStringField;
    camasDisponibleshab_compartida: TIntegerField;
    camasDisponiblesid_markey: TIntegerField;
    camasDisponiblessoloAltaMedica: TIntegerField;
    camasDisponiblestipo_cama: TStringField;
    CambioCamaClient: TRESTClient;
    CambioCamaRequest: TRESTRequest;
    CambioCamaResponse: TRESTResponse;
    CambioCamaDSA: TRESTResponseDataSetAdapter;
    CambioCama: TFDMemTable;
    CambioCamaInfo: TWideStringField;
    CambioCamaId: TWideStringField;
    CambioCamaIsSuccessful: TWideStringField;
    procedure FormActivate(Sender: TObject);
    procedure botonSalirClick(Sender: TObject);
    procedure Actualizar;
    procedure botonAutorizarClick(Sender: TObject);
    function Markey_cambioCama(id_camaorigen, id_camadestino:integer):boolean;
  private
    { Private declarations }
  public
    { Public declarations }
    id_orden_global:integer;
    llamado_por:string;
  end;

var
  form_tc_CambioCama_UCI: Tform_tc_CambioCama_UCI;

implementation

{$R *.dfm}

uses DetalleCama_form, Tablero_form;

procedure Tform_tc_CambioCama_UCI.Actualizar;
begin
  camasDisponibles.Active := false;
  camasDisponibles.SQL.Text := 'EXEC tc_camasDisponiblesServicio_ver_v2 @id_servicio = ' + inttostr(form_Tablero.servicio) + ' , @altaMedicaOk =  ' + form_DetalleCama.altaMedicaOK.ToString;
  camasDisponibles.Active := true;

  cama.Caption := form_DetalleCama.camascama.AsString;
  nombre_paciente.Caption := form_DetalleCama.camasnombre_paciente.AsString;
  hc.Caption := form_DetalleCama.camashc.AsString;
  sexo.Caption := form_DetalleCama.camassexo.AsString;
end;

procedure Tform_tc_CambioCama_UCI.botonAutorizarClick(Sender: TObject);
begin
  CambioCamaClient.BaseURL := form_Tablero.urlApiInternacion + 'CambioDeCama';
  CambioCamaRequest.Params.ParameterByName('TokenAcceso').Value := form_Tablero.tokenInternacion;
  CambioCamaRequest.Params.ParameterByName('IdInternacionGlobal').Value := inttostr(id_orden_global);
  CambioCamaRequest.Params.ParameterByName('IdCamaDestino').Value := camasDisponiblesid_cama.AsString;
  CambioCamaRequest.Execute;

  if CambioCamaResponse.StatusCode = 200 then
    begin
      if llamado_por = 'uci' then
        begin
          // cambiar la cama en UCI y en CAB
          tc_CamasCambio_UCI.Parameters.ParamByName('id_cama_actual').Value := form_DetalleCama.camasid_cama.AsInteger;
          tc_CamasCambio_UCI.Parameters.ParamByName('id_cama_destino').Value := camasDisponiblesid_cama.AsInteger;
          tc_CamasCambio_UCI.Parameters.ParamByName('id_orden_global').Value := form_DetalleCama.camasid_orden_global.AsInteger;
          tc_CamasCambio_UCI.Parameters.ParamByName('cod_usuario').Value := form_Tablero.cod_usuario;
          tc_CamasCambio_UCI.ExecProc;

          if tc_CamasCambio_UCI.Parameters.ParamByName('RETURN_VALUE').Value = 2 then
            begin
              //  realizo el cambio de cama en MARKEY
              if Markey_cambioCama(form_DetalleCama.camasid_markey.AsInteger,camasDisponiblesid_markey.AsInteger) = false then
                MessageDlg('ERROR: el paciente no fue cambiado de cama en MARKEY.',mtError,[mbOk],0);

              MessageDlg(tc_CamasCambio_UCI.Parameters.ParamByName('mensaje').Value,mtInformation,[mbOk],0);
              Close;
            end
          else
            begin
              MessageDlg(tc_CamasCambio_UCI.Parameters.ParamByName('mensaje').Value,mtError,[mbOk],0);
            end;
        end
      else
        begin
          // cambio de cama en Quirófano
          tc_CamasCambio_Quirofano.Parameters.ParamByName('id_cama_actual').Value := form_DetalleCama.camasid_cama.AsInteger;
          tc_CamasCambio_Quirofano.Parameters.ParamByName('id_cama_destino').Value := camasDisponiblesid_cama.AsInteger;
          tc_CamasCambio_Quirofano.Parameters.ParamByName('id_orden_global').Value := form_DetalleCama.camasid_orden_global.AsInteger;
          tc_CamasCambio_Quirofano.Parameters.ParamByName('cod_usuario').Value := form_Tablero.cod_usuario;
          tc_CamasCambio_Quirofano.ExecProc;

          if tc_CamasCambio_Quirofano.Parameters.ParamByName('RETURN_VALUE').Value = 2 then
            begin
              //  realizo el cambio de cama en MARKEY
              if Markey_cambioCama(form_DetalleCama.camasid_markey.AsInteger,camasDisponiblesid_markey.AsInteger) = false then
                MessageDlg('ERROR: el paciente no fue cambiado de cama en MARKEY.',mtError,[mbOk],0);

              MessageDlg(tc_CamasCambio_Quirofano.Parameters.ParamByName('mensaje').Value,mtInformation,[mbOk],0);
              Close;
            end
          else
            begin
              //MessageDlg(tc_CamasCambio_Quirofano.Parameters.ParamByName('mensaje').Value,mtError,[mbOk],0);
              MessageDlg('ERROR',mtError,[mbOk],0);
            end;

        end;
    end
  else
    begin
      MessageDlg('No fue posible cambiar de cama al paciente',mtError,[mbOK],0);
    end;
end;

procedure Tform_tc_CambioCama_UCI.botonSalirClick(Sender: TObject);
begin
  Close;
end;

procedure Tform_tc_CambioCama_UCI.FormActivate(Sender: TObject);
begin
  Actualizar;
end;

function Tform_tc_CambioCama_UCI.Markey_cambioCama(id_camaorigen, id_camadestino: integer): boolean;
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
