unit tc_InternacionesPendientes_form;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, Vcl.Buttons, Vcl.ExtCtrls,
  Data.DB, Vcl.Grids, Vcl.DBGrids, Data.Win.ADODB,Inifiles, REST.Types,
  FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, REST.Response.Adapter, REST.Client,
  Data.Bind.Components, Data.Bind.ObjectScope, Vcl.DBCtrls, System.UiTypes;

type
  Tform_tc_InternacionesPendientes = class(TForm)
    Panel1: TPanel;
    botonAutorizar: TBitBtn;
    botonSalir: TBitBtn;
    botonNoAutorizar: TBitBtn;
    botonActualizar: TBitBtn;
    DBGrid1: TDBGrid;
    autorizarClient: TRESTClient;
    autorizarRequest: TRESTRequest;
    autorizarResponse: TRESTResponse;
    autorizarDSA: TRESTResponseDataSetAdapter;
    autorizar: TFDMemTable;
    Panel2: TPanel;
    autorizarCodigoEstadoHTTP: TWideStringField;
    autorizarMessage: TWideStringField;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    DBMemo1: TDBMemo;
    DBText1: TDBText;
    DBText2: TDBText;
    DBText3: TDBText;
    DBText4: TDBText;
    notificacion: TADOStoredProc;
    conexion: TADOConnection;
    internaciones: TADOQuery;
    ver_todas: TCheckBox;
    internacionesid_internacion_fallida: TAutoIncField;
    internacioneshc: TIntegerField;
    internacionesnombrePaciente: TWideStringField;
    internacionesdni: TWideStringField;
    internacionesid_cama: TIntegerField;
    internacionescama: TWideStringField;
    internacionesnombre_medico: TWideStringField;
    internacionesoperador_alta: TWideStringField;
    internacionesfecha_alta: TDateTimeField;
    internacionesoperador_modifico: TWideStringField;
    internacionesfecha_modificacion: TDateTimeField;
    internacionesestado: TStringField;
    internacionesmensaje: TMemoField;
    internacionesestado_internacion: TIntegerField;
    DS_internaciones: TDataSource;
    Label6: TLabel;
    autorizacion_para: TLabel;
    procedure botonSalirClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure botonActualizarClick(Sender: TObject);
    procedure FormActivate(Sender: TObject);
    procedure AutorizarInternacion(autorizacion:boolean);
    procedure botonAutorizarClick(Sender: TObject);
    procedure botonNoAutorizarClick(Sender: TObject);
    procedure ver_todasClick(Sender: TObject);
    procedure DS_internacionesDataChange(Sender: TObject; Field: TField);
  private
    { Private declarations }
  public
    { Public declarations }
    urlApiInternacion, tokenInternacion:string;
    horas:integer;
  end;

var
  form_tc_InternacionesPendientes: Tform_tc_InternacionesPendientes;

implementation

{$R *.dfm}

uses Tablero_form;

procedure Tform_tc_InternacionesPendientes.AutorizarInternacion(autorizacion: boolean);
var
  titulo, mensaje:string;
begin
  autorizarClient.BaseURL := urlApiInternacion + '/InternacionLogCambioEstado';
  autorizarRequest.Params.ParameterByName('TokenAcceso').Value := tokenInternacion;
  autorizarRequest.Params.ParameterByName('IdInternacionFallida').Value := internacionesid_internacion_fallida.AsString;
  autorizarRequest.Params.ParameterByName('UsuarioActivo').Value := inttostr(form_Tablero.usuario_biocom);
  if(autorizacion) then
    autorizarRequest.Params.ParameterByName('EstadoDeInternacionEnSuspenso').Value := '1' // AUTORIZADO
  else
    autorizarRequest.Params.ParameterByName('EstadoDeInternacionEnSuspenso').Value := '2'; // RECHAZADO
  autorizarRequest.Execute;

  if autorizarResponse.StatusCode = 200 then
    begin
      if(autorizacion) then
        begin
          if internacionesnombre_medico.AsString <> ''   then
            begin
              MessageDlg('La internación fue autorizada',mtInformation,[mbOK],0);
              titulo := 'INTERNACIÓN AUTORIZADA';
              mensaje := 'La internación del paciente ' + internacionesnombrePaciente.AsString + ' fue autorizada por Enfermería';
            end
          else
            begin
              MessageDlg('El cambio de cama fue autorizado',mtInformation,[mbOK],0);
              titulo := 'CAMBIO DE CAMA AUTORIZADO';
              mensaje := 'El cambio de cama del paciente ' + internacionesnombrePaciente.AsString + ' fue autorizado por Enfermería';
            end;
        end
      else
        begin
          if internacionesnombre_medico.AsString <> ''   then
            begin
              MessageDlg('La internación fue rechazada',mtInformation,[mbOK],0);
              titulo := 'INTERNACIÓN NO AUTORIZADA';
              mensaje := 'La internación del paciente ' + internacionesnombrePaciente.AsString + ' NO fue autorizada por Enfermería';
            end
          else
            begin
              MessageDlg('El cambio de cama no fue autorizado',mtInformation,[mbOK],0);
              titulo := 'CAMBIO DE CAMA NO AUTORIZADO';
              mensaje := 'El cambio de cama del paciente ' + internacionesnombrePaciente.AsString + ' NO fue autorizado por Enfermería';
            end;
        end;

      // enviar notificación a admisión
      notificacion.Parameters.ParamByName('destinatario').Value := 7;
      notificacion.Parameters.ParamByName('titulo').Value := titulo;
      notificacion.Parameters.ParamByName('texto').Value := mensaje;
      notificacion.ExecProc;
    end
  else
    begin
      if autorizarResponse.StatusCode = 404 then
        begin
          MessageDlg('ERROR 404: Recurso no encontrado.',mtError,[mbOK],0);
        end;
    end;
end;

procedure Tform_tc_InternacionesPendientes.botonActualizarClick(
  Sender: TObject);
begin
  internaciones.Active    := false;
  if ver_todas.Checked then
    internaciones.SQL.Text  := 'EXEC tc_InternacionesParaAutorizar @horas = '+ inttostr(horas) +', @verTodos = 1'
  else
    internaciones.SQL.Text  := 'EXEC tc_InternacionesParaAutorizar @horas = '+ inttostr(horas) +', @verTodos = 0';
  internaciones.Active    := true;

  if internaciones.RecordCount = 0 then
    begin
      botonAutorizar.Enabled    := false;
      botonNoAutorizar.Enabled  := false;
      autorizacion_para.Caption := '';

//      case internacionesestado_internacion.AsInteger of
//        1: begin // autorizado
//            botonAutorizar.Enabled := false;
//            botonNoAutorizar.Enabled := true;
//           end;
//        2: begin // rechazado
//            botonAutorizar.Enabled := true;
//            botonNoAutorizar.Enabled := false;
//           end;
//        else
//          begin // pendiente
//            botonAutorizar.Enabled := true;
//            botonNoAutorizar.Enabled := true;
//           end;
//      end;
//
//      if internacionesnombre_medico.AsString <> ''   then
//        autorizacion_para.Caption := 'Nueva Internación'
//      else
//        autorizacion_para.Caption := 'Cambio de Cama';
    end;
end;

procedure Tform_tc_InternacionesPendientes.botonAutorizarClick(Sender: TObject);
begin
  AutorizarInternacion(true);
  botonActualizar.Click;
end;

procedure Tform_tc_InternacionesPendientes.botonNoAutorizarClick(
  Sender: TObject);
begin
  AutorizarInternacion(false);
  botonActualizar.Click;
end;

procedure Tform_tc_InternacionesPendientes.botonSalirClick(Sender: TObject);
begin
  Close;
end;

procedure Tform_tc_InternacionesPendientes.DS_internacionesDataChange(
  Sender: TObject; Field: TField);
begin
  if internaciones.RecordCount > 0 then
    begin
      case internacionesestado_internacion.AsInteger of
        1: begin // autorizado
            botonAutorizar.Enabled := false;
            botonNoAutorizar.Enabled := true;
           end;
        2: begin // rechazado
            botonAutorizar.Enabled := true;
            botonNoAutorizar.Enabled := false;
           end;
        else
          begin // pendiente
            botonAutorizar.Enabled := true;
            botonNoAutorizar.Enabled := true;
           end;
      end;

      if internacionesnombre_medico.AsString <> ''   then
        autorizacion_para.Caption := 'Nueva Internación'
      else
        autorizacion_para.Caption := 'Cambio de Cama';
    end;
end;

procedure Tform_tc_InternacionesPendientes.FormActivate(Sender: TObject);
begin
  botonActualizar.Click;
end;

procedure Tform_tc_InternacionesPendientes.FormCreate(Sender: TObject);
var
  archivo :TInifile;
  dbhost,dbbase,dbuser,dbpass:string;
begin
  archivo := TIniFile.Create('c:\tablerocamas\config.ini');
  dbhost  := archivo.ReadString('SQL','servidor','10.99.8.105');
  dbbase  := archivo.ReadString('SQL','base','CAB');
  dbuser  := archivo.ReadString('SQL','usuario','superusr_cab');
  dbpass  := '8125.5b2a1c8';
  urlApiInternacion := archivo.ReadString('API','urlApiInternacion','10.99.8.100:8090/Api/Internacion/');
  tokenInternacion := archivo.ReadString('API','tokenInternacion','');
  horas   := archivo.ReadInteger('INTERNACIONES_PENDIENTES','horas',24);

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

  form_tc_InternacionesPendientes.Caption := 'Internaciones Pendientes de Autorización de las últimas ' + inttostr(horas) + ' hs.';
end;

procedure Tform_tc_InternacionesPendientes.ver_todasClick(Sender: TObject);
begin
  botonActualizar.Click;
end;

end.
