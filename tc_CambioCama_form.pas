unit tc_CambioCama_form;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Data.DB, Vcl.Grids, Vcl.DBGrids,
  Vcl.StdCtrls, Data.Win.ADODB, Vcl.Buttons, Vcl.ExtCtrls, Vcl.Imaging.pngimage, System.UITypes,
  Vcl.Mask, Vcl.DBCtrls;

type
  Tform_tc_CambioCama = class(TForm)
    DBGrid1: TDBGrid;
    Panel1: TPanel;
    botonAutorizar: TBitBtn;
    botonSalir: TBitBtn;
    botonNoAutorizar: TBitBtn;
    botonActualizar: TBitBtn;
    pedidos: TADOQuery;
    pedidosid_orden_global: TIntegerField;
    pedidosfecha: TDateTimeField;
    pedidosid_cama: TIntegerField;
    pedidoscama: TStringField;
    pedidossolicitado_por: TIntegerField;
    pedidossolicitado_por_nombre: TStringField;
    pedidosrealizado: TDateTimeField;
    pedidosrealizado_por: TIntegerField;
    pedidosid_cama_destino: TIntegerField;
    pedidoscama_1: TStringField;
    pedidoshc: TIntegerField;
    pedidosnombre_paciente: TWideStringField;
    pedidoscancelado: TDateTimeField;
    pedidoscancelado_por: TIntegerField;
    pedidosautorizado: TIntegerField;
    pedidosautorizado_fecha: TDateTimeField;
    pedidosautorizado_por: TIntegerField;
    DS_pedidos: TDataSource;
    pedidossexo: TStringField;
    botonNuevo: TBitBtn;
    Bevel1: TBevel;
    pedidosid_solicitudCambio: TAutoIncField;
    noAutorizar: TADOStoredProc;
    Splitter1: TSplitter;
    DBGrid2: TDBGrid;
    motivos: TADOQuery;
    motivosid_solicitudCambio: TIntegerField;
    motivosid_motivo: TIntegerField;
    motivosmotivo: TStringField;
    DS_motivos: TDataSource;
    procedure botonSalirClick(Sender: TObject);
    procedure Actualizar;
    procedure FormActivate(Sender: TObject);
    procedure botonAutorizarClick(Sender: TObject);
    procedure botonNuevoClick(Sender: TObject);
    procedure botonActualizarClick(Sender: TObject);
    procedure botonNoAutorizarClick(Sender: TObject);
    procedure DBGrid1DblClick(Sender: TObject);
    procedure DS_pedidosDataChange(Sender: TObject; Field: TField);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  form_tc_CambioCama: Tform_tc_CambioCama;

implementation

{$R *.dfm}

uses tc_CambioCama_Autorizar_form,
  tc_CambioCama_nuevaSolicitud_form, DetalleCama_form, Tablero_form;

{ Tform_tc_CambioCama }

procedure Tform_tc_CambioCama.Actualizar;
begin
  pedidos.Active := false;
  pedidos.SQL.Text := 'EXEC tc_CamasCambiosPendientes_verPorCama @id_cama = :id_cama';
  pedidos.Parameters.ParamByName('id_cama').Value := form_DetalleCama.camasid_cama.AsInteger;
  pedidos.Active := true;

  if pedidos.RecordCount > 0 then
    begin
      botonAutorizar.Enabled := true;
      botonNoAutorizar.Enabled := true;
    end
  else
    begin
      botonAutorizar.Enabled := false;
      botonNoAutorizar.Enabled := false;
    end;
end;

procedure Tform_tc_CambioCama.botonNoAutorizarClick(Sender: TObject);
begin
  noAutorizar.Parameters.ParamByName('id_solicitudCambio').Value := pedidosid_solicitudCambio.AsInteger;
  noAutorizar.Parameters.ParamByName('cod_usuario').Value        := form_Tablero.cod_usuario;
  noAutorizar.ExecProc;
  if(noAutorizar.Parameters.ParamByName('RETURN_VALUE').Value = 1) then
    begin
      MessageDlg(noAutorizar.Parameters.ParamByName('mensaje').Value,mtInformation,[mbOk],0);
    end
  else
    begin
      MessageDlg(noAutorizar.Parameters.ParamByName('mensaje').Value,mtError,[mbOk],0);
    end;

  Actualizar;
end;

procedure Tform_tc_CambioCama.botonNuevoClick(Sender: TObject);
begin
  Application.CreateForm(Tform_tc_CambioCama_nuevaSolicitud, form_tc_CambioCama_nuevaSolicitud);
  form_tc_CambioCama_nuevaSolicitud.ShowModal;
end;

procedure Tform_tc_CambioCama.botonActualizarClick(Sender: TObject);
begin
  Actualizar;
end;

procedure Tform_tc_CambioCama.botonSalirClick(Sender: TObject);
begin
  Close;
end;

procedure Tform_tc_CambioCama.DBGrid1DblClick(Sender: TObject);
begin
  if pedidos.RecordCount > 0 then
    botonAutorizar.Click;
end;

procedure Tform_tc_CambioCama.DS_pedidosDataChange(Sender: TObject;
  Field: TField);
begin
  if pedidos.RecordCount > 0 then
    begin
      motivos.Active := false;
      motivos.SQL.Text := 'exec tc_solicitudCambio_Motivos_ver @id_solicitudCambio = ' + pedidosid_solicitudCambio.AsString;
      motivos.Active := true;
    end;
end;

procedure Tform_tc_CambioCama.botonAutorizarClick(Sender: TObject);
begin
  Application.CreateForm(Tform_tc_CambioCama_Autorizar, form_tc_CambioCama_Autorizar);
  form_tc_CambioCama_Autorizar.Actualizar;
  form_tc_CambioCama_Autorizar.ShowModal;
end;

procedure Tform_tc_CambioCama.FormActivate(Sender: TObject);
begin
  Actualizar;
end;

end.
