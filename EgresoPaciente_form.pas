unit EgresoPaciente_form;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, Vcl.Buttons, Vcl.ExtCtrls,
  Data.DB, Data.Win.ADODB, Vcl.DBCtrls, REST.Types, FireDAC.Stan.Intf,
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS,
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Comp.DataSet,
  FireDAC.Comp.Client, REST.Response.Adapter, REST.Client, Data.Bind.Components,
  Data.Bind.ObjectScope, System.UITypes;

type
  Tform_EgresoPaciente = class(TForm)
    Label1: TLabel;
    lb_cama: TLabel;
    botonCancelar: TBitBtn;
    botonAceptar: TBitBtn;
    lb_titulo_paciente: TLabel;
    lb_paciente: TLabel;
    lb_titulo_ingreso: TLabel;
    lb_ingreso_institucion: TLabel;
    lb_titulo_hc: TLabel;
    lb_hc: TLabel;
    aislado: TLabel;
    Label2: TLabel;
    DBLookupComboBox1: TDBLookupComboBox;
    grupoMedico: TGroupBox;
    Label8: TLabel;
    lb_nom_medico: TLabel;
    nro_medico: TEdit;
    BitBtn3: TBitBtn;
    tiposAltas: TADOQuery;
    tiposAltasid_tipo_alta: TAutoIncField;
    tiposAltastipo: TStringField;
    DS_tiposAltas: TDataSource;
    sp_medicos_buscar_por_nro: TADOQuery;
    sp_medicos_buscar_por_nronro_medico: TAutoIncField;
    sp_medicos_buscar_por_nronombre: TWideStringField;
    sp_medicos_buscar_por_nromatricula: TWideStringField;
    sp_medicos_buscar_por_nroespecialidad: TWideStringField;
    lb_id_orden_global: TLabel;
    Label4: TLabel;
    tc_EgresoPaciente: TADOStoredProc;
    EgresoClient: TRESTClient;
    EgresoRequest: TRESTRequest;
    EgresoResponse: TRESTResponse;
    EgresoDSA: TRESTResponseDataSetAdapter;
    Egreso: TFDMemTable;
    EgresoCodigoEstadoHTTP: TWideStringField;
    EgresoMessage: TWideStringField;
    tipoEpicrisis: TADOQuery;
    tipoEpicrisistipo_epicrisis: TIntegerField;
    lb_altaFueradeHorario: TLabel;
    tiposAltasuci: TIntegerField;
    tiposAltasinternacion_general: TIntegerField;
    tiposAltasbiocom: TIntegerField;
    tiposAltasid_tipoAltaMarkey: TIntegerField;
    AltaDefinitivaCli: TRESTClient;
    AltaDefinitivaReq: TRESTRequest;
    AltaDefinitivaRes: TRESTResponse;
    AltaDefinitivaDSA: TRESTResponseDataSetAdapter;
    AltaDefinitiva: TFDMemTable;
    horaSQL: TADOQuery;
    horaSQLhora: TDateTimeField;
    procedure actualizar;
    procedure actualizarTipoAlta;
    procedure FormActivate(Sender: TObject);
    procedure botonCancelarClick(Sender: TObject);
    procedure botonAceptarClick(Sender: TObject);
    procedure nro_medicoKeyPress(Sender: TObject; var Key: Char);
    procedure BitBtn3Click(Sender: TObject);
    function horaServidorSQL():string;
    procedure FormCreate(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    id_orden_global, id_cama, tipo_alta, tipo_epicrisis:integer;
    nroMed,idAlta:integer;
    altaAntesdeHora:boolean;
  end;

var
  form_EgresoPaciente: Tform_EgresoPaciente;

implementation

{$R *.dfm}

uses DetalleCama_form, Tablero_form, BuscarMedico_form;

procedure Tform_EgresoPaciente.actualizar;
begin
  lb_cama.Caption               := form_DetalleCama.camascama.AsString;
  lb_paciente.Caption           := form_DetalleCama.camasnombre_paciente.AsString;
  lb_hc.Caption                 := form_DetalleCama.camashc.AsString;
  lb_ingreso_institucion.Caption:= form_DetalleCama.camasingreso_institucion.AsString;
  lb_id_orden_global.Caption    := form_DetalleCama.camasid_orden_global.AsString;

  if form_DetalleCama.camasaislado.AsInteger = 0 then
    aislado.Caption := ''
  else
    aislado.Caption := 'AISLADO';
end;

procedure Tform_EgresoPaciente.actualizarTipoAlta;
begin
  // busco el tipo de alta que indicó el médico que hizo la epicrisis.

end;

procedure Tform_EgresoPaciente.botonCancelarClick(Sender: TObject);
begin
  Close;
end;

procedure Tform_EgresoPaciente.botonAceptarClick(Sender: TObject);
var
  fechaEgreso,fe:string;
  urlMarkey:string;
  okMarkey:integer;
  dd,mm,yy,hh:string;

begin
  {Si la cama en la que está el paciente es una cama soloAltaMedica (virtuales para alta médica), entonces la fecha de egreso
   debe ser la fecha en la que el paciente ingresó a la cama actual.
   Si es otra cama, la fecha de egreso ser la fecha y hora actual.
  }

  if form_DetalleCama.camassoloAltaMedica.AsInteger = 1 then
    begin
      fechaEgreso := form_DetalleCama.camasingreso_cama.AsString;
    end
  else
    begin
      fechaEgreso := horaServidorSQL();
    end;


  okMarkey := 0;
  // ALTA EN BIOCOM
  // ejecuto el servicio de Biocom que finaliza la internación (Alta)
  EgresoClient.BaseURL := form_Tablero.urlApiInternacion + 'EgresoDePaciente';
  EgresoRequest.Params.ParameterByName('IdMedico').Value := inttostr(nroMed);
  EgresoRequest.Params.ParameterByName('DestinoEgreso').Value := tiposAltasbiocom.AsString;
  //DateTimeToString(fechaEgreso,'yyyy-mm-dd hh:nn:ss',Now());


  dd := copy(fechaEgreso,0,2);
  mm := copy(fechaEgreso,4,2);
  yy := copy(fechaEgreso,7,4);

  hh := copy(fechaEgreso,12,8);

  fe := dd + '/' + mm + '/' + yy + ' ' + hh;
  //showmessage(fechaEgreso + #13 + fe);

  DateTimeToString(fechaEgreso,'yyyy-mm-dd hh:nn:ss',strtodatetime(fechaEgreso));

  EgresoRequest.Params.ParameterByName('FechaEgreso').Value := fechaEgreso;
  EgresoRequest.Params.ParameterByName('TipoEgreso').Value := '99'; // este campo no se usa, 99 indica que biocom no lo tendrá en cuenta
  EgresoRequest.Params.ParameterByName('IdInternacion').Value := inttostr(id_orden_global);


  EgresoRequest.Execute;
  //showmessage(EgresoResponse.StatusCode.ToString);

  if EgresoResponse.StatusCode = 200 then
    begin
      // ALTA EN MARKEY
      urlMarkey:= 'https://clinicaadventista.markey.com.ar/APIMarkeyCAB/api/altaDefinitiva?APIKey=d5e75bde-205b-4468-86ec-67e7160bad2e&Id_Paciente='+
                    form_DetalleCama.obtenerCamaId_Paciente.AsString +'&id_tipoAlta='+ tiposAltasid_tipoAltaMarkey.AsString +'&id_internacion=' +
                    form_DetalleCama.obtenerCamaid_internacion.AsString + '&fecha_hora_alta=' + fechaEgreso;
      altaDefinitivaCli.BaseURL := urlMarkey;
      altaDefinitivaReq.Execute;

      if altaDefinitivaRes.StatusCode = 200 then
        okMarkey := 1
      else
        okMarkey := 0;

      // fin de alta en Markey

      // ALTA EN CAB y actualizo el estado de todas las camas de la habitación
      tc_EgresoPaciente.Parameters.ParamByName('id_orden_global').Value := id_orden_global;
      tc_EgresoPaciente.Parameters.ParamByName('id_cama').Value := id_cama;
      tc_EgresoPaciente.Parameters.ParamByName('cod_usuario').Value := form_Tablero.cod_usuario;
      tc_EgresoPaciente.ExecProc;

      if tc_EgresoPaciente.Parameters.ParamByName('RETURN_VALUE').Value = 1 then
        begin
          if okMarkey = 1 then
            MessageDlg(tc_EgresoPaciente.Parameters.ParamByName('mensaje').Value,mtInformation,[mbOk],0)
          else
            MessageDlg(tc_EgresoPaciente.Parameters.ParamByName('mensaje').Value + #13 + 'El paciente no fue dado de alta en Markey - Informe esto a Sistemas.',mtInformation,[mbOk],0);

          form_DetalleCama.egreso_ok := 1;
        end
      else
        begin
          if okMarkey = 1 then
            MessageDlg(tc_EgresoPaciente.Parameters.ParamByName('mensaje').Value,mtError,[mbOk],0)
          else
            MessageDlg(tc_EgresoPaciente.Parameters.ParamByName('mensaje').Value + #13 + 'El paciente no fue dado de alta en Markey - Informe esto a Sistemas.',mtError,[mbOk],0);

          form_DetalleCama.egreso_ok := 0;
        end;
    end
  else
    begin
      MessageDlg('Status code: ' + inttostr(EgresoResponse.StatusCode),mtError,[mbOk],0);
    end;

  Close;
  form_DetalleCama.botonActualizar.Click;
end;

procedure Tform_EgresoPaciente.BitBtn3Click(Sender: TObject);
begin
  Application.CreateForm(Tform_BuscarMedico, form_BuscarMedico);
  form_BuscarMedico.llamado_por := 'altaPaciente';
  form_BuscarMedico.ShowModal;
end;

procedure Tform_EgresoPaciente.FormActivate(Sender: TObject);
begin
  actualizar;

  tiposAltas.Active := false;
  tiposAltas.Active := true;

  if altaAntesdeHora then
    begin
      lb_altaFueradeHorario.Visible := true;
//      tiposAltas.Filter := 'id_tipo_alta = 3 or id_tipo_alta = 6 or id_tipo_alta = 11';
//      tiposAltas.Filtered := true;
    end
  else
    begin
      lb_altaFueradeHorario.Visible := false;
      tiposAltas.Filtered := false;
    end;

end;

procedure Tform_EgresoPaciente.FormCreate(Sender: TObject);
begin
  form_EgresoPaciente.Constraints.MaxWidth := 443;
  form_EgresoPaciente.Constraints.MaxHeight := 455;
  form_EgresoPaciente.Position := poScreenCenter;
end;

function Tform_EgresoPaciente.horaServidorSQL: string;
begin
  horaSQL.Active := false;
  horaSQL.Active := true;
  horaServidorSQL := horaSQLhora.AsString;
end;

procedure Tform_EgresoPaciente.nro_medicoKeyPress(Sender: TObject; var Key: Char);
begin
  if key = #13 then
    begin
      sp_medicos_buscar_por_nro.Active := false;
      sp_medicos_buscar_por_nro.SQL.Text := 'EXEC sp_medicos_buscar_por_nro @nro_medico = :nro_medico';
      sp_medicos_buscar_por_nro.Parameters.ParamByName('nro_medico').Value := nro_medico.Text;
      sp_medicos_buscar_por_nro.Active := true;

      if sp_medicos_buscar_por_nro.RecordCount > 0 then
        begin
          lb_nom_medico.Caption := sp_medicos_buscar_por_nronro_medico.AsString + ' - ' + sp_medicos_buscar_por_nronombre.AsString;
          nroMed := sp_medicos_buscar_por_nronro_medico.AsInteger;
        end
      else
        begin
          nroMed := 0;
          lb_nom_medico.Caption := '';
          MessageDlg('No se encontró un médico con el número solicitado',mtError,[mbOk],0);
        end;
    end;
end;

end.
