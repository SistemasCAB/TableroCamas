unit tc_CambioCamaMotivo_form;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, Vcl.Buttons, Data.DB,
  Data.Win.ADODB, Vcl.ExtCtrls, Vcl.Grids, Vcl.DBGrids, FireDAC.Stan.Intf,
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS,
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Comp.DataSet,
  FireDAC.Comp.Client, System.ImageList, Vcl.ImgList,System.UITypes;

type
  Tform_tc_CambioCamaMotivo = class(TForm)
    tc_camasCambio_solicitud: TADOStoredProc;
    mot: TADOQuery;
    motid_motivo: TAutoIncField;
    motmotivo: TStringField;
    tc_motivosCambioCama_nuevo: TADOStoredProc;
    Panel1: TPanel;
    Label1: TLabel;
    Panel2: TPanel;
    botonSolicitar: TBitBtn;
    botonSalir: TBitBtn;
    grilla: TDBGrid;
    imgCheck: TImageList;
    motivos: TFDMemTable;
    DataSource1: TDataSource;
    motivosid_motivo: TIntegerField;
    motivosmotivo: TStringField;
    motivossel: TBooleanField;
    motivoscheck: TStringField;
    procedure botonSalirClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure ActualizarMotivos;
    procedure FormActivate(Sender: TObject);
    procedure botonSolicitarClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure grillaDrawColumnCell(Sender: TObject; const Rect: TRect;
      DataCol: Integer; Column: TColumn; State: TGridDrawState);
    procedure grillaCellClick(Column: TColumn);
    function cantidadMotivos():boolean;
  private
    { Private declarations }
  public
    { Public declarations }
    idSolicitud : integer;
  end;

var
  form_tc_CambioCamaMotivo: Tform_tc_CambioCamaMotivo;

implementation

{$R *.dfm}

uses DetalleCama_form, Tablero_form;

procedure Tform_tc_CambioCamaMotivo.ActualizarMotivos;
begin
  mot.Active := false;
  mot.Active := true;

  motivos.Close;
  motivos.Open;
  if mot.RecordCount > 0 then
    begin
      mot.First;
      repeat
        motivos.Append;
        motivosid_motivo.AsInteger := motid_motivo.AsInteger;
        motivosmotivo.AsString := motmotivo.AsString;
        motivossel.AsBoolean := false;
        motivos.Post;
        mot.Next;
      until (mot.Eof);
    end;
end;

procedure Tform_tc_CambioCamaMotivo.botonSalirClick(Sender: TObject);
begin
  Close;
end;

procedure Tform_tc_CambioCamaMotivo.botonSolicitarClick(Sender: TObject);
begin
  botonSolicitar.Enabled := false;
  if cantidadMotivos then
    begin
      tc_camasCambio_solicitud.Parameters.ParamByName('id_cama').Value := form_DetalleCama.camasid_cama.AsInteger;
      tc_camasCambio_solicitud.Parameters.ParamByName('cod_usuario').Value := form_Tablero.cod_usuario;
      tc_camasCambio_solicitud.ExecProc;

      idSolicitud := tc_camasCambio_solicitud.Parameters.ParamByName('RETURN_VALUE').Value;
      if(idSolicitud > 0) then
        begin
          // grabo los motivos del cambio de cama.
          motivos.First;
          repeat
            if motivossel.Value = true then
              begin
                tc_motivosCambioCama_nuevo.Parameters.ParamByName('idSolicitud').Value := idSolicitud;
                tc_motivosCambioCama_nuevo.Parameters.ParamByName('id_motivo').Value := motivosid_motivo.AsInteger;
                tc_motivosCambioCama_nuevo.ExecProc;
              end;
            motivos.Next;
          until motivos.Eof;
          MessageDlg(tc_camasCambio_solicitud.Parameters.ParamByName('mensaje').Value,mtInformation,[mbOK],0);
          Close;
        end
      else
        begin
          MessageDlg(tc_camasCambio_solicitud.Parameters.ParamByName('mensaje').Value,mtError,[mbOK],0);
        end;
    end
  else
    begin
      MessageDlg('Debe indicar al menos un motivo para cambiar al paciente a otra cama',mtError,[mbOk],0);
      botonSolicitar.Enabled := true;
    end;
end;

function Tform_tc_CambioCamaMotivo.cantidadMotivos: boolean;
var
  x:integer;
begin
  x:= 0;
  if motivos.RecordCount > 0 then
    begin
      motivos.First;
      repeat
        if motivossel.Value = true then
          x := x + 1;
        motivos.Next;
      until motivos.Eof;
    end;

  if x = 0 then
    cantidadMotivos := false
  else
    cantidadMotivos := true;
end;

procedure Tform_tc_CambioCamaMotivo.FormActivate(Sender: TObject);
begin
  ActualizarMotivos;
end;

procedure Tform_tc_CambioCamaMotivo.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  action := caFree;
end;

procedure Tform_tc_CambioCamaMotivo.FormCreate(Sender: TObject);
begin
  botonSolicitar.Caption  := 'Solicitar' + #13 + 'Autorización';
end;

procedure Tform_tc_CambioCamaMotivo.grillaCellClick(Column: TColumn);
begin
  if Column.Field = motivoscheck then
    begin
      motivos.Edit;
      if motivossel.Value = True then
        motivossel.Value := false
      else
        motivossel.Value := true;
      motivos.Post;
    end;
end;

procedure Tform_tc_CambioCamaMotivo.grillaDrawColumnCell(Sender: TObject;
  const Rect: TRect; DataCol: Integer; Column: TColumn; State: TGridDrawState);
begin
  if Column.Field = motivoscheck then
    begin
      grilla.Canvas.FillRect(Rect);
      imgCheck.Draw(grilla.Canvas,Rect.Left + 10 , Rect.Top +1,0);
      if motivossel.AsBoolean = True then
        imgCheck.Draw(grilla.Canvas,Rect.Left + 10,Rect.Top + 1, 0)
      else
        imgCheck.Draw(grilla.Canvas,Rect.Left + 10,Rect.Top + 1, 1);
    end;
end;

end.
