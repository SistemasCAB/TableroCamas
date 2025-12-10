unit CambioCama_Admision_form;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Data.DB, REST.Types, FireDAC.Stan.Intf,
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS,
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Comp.DataSet,
  FireDAC.Comp.Client, REST.Response.Adapter, REST.Client, Data.Bind.Components,
  Data.Bind.ObjectScope, Data.Win.ADODB, Vcl.Grids, Vcl.DBGrids, Vcl.DBCtrls,
  Vcl.StdCtrls, Vcl.Buttons, Vcl.ExtCtrls, System.UITypes;

type
  Tform_CambioCama_Admision = class(TForm)
    Panel1: TPanel;
    botonActualizar: TBitBtn;
    panelOrdenar: TPanel;
    Label8: TLabel;
    Label9: TLabel;
    botonNuevo: TBitBtn;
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
    DBGrid1: TDBGrid;
    cancelar: TADOStoredProc;
    motivos: TADOQuery;
    motivosid_solicitudCambio: TIntegerField;
    motivosid_motivo: TIntegerField;
    motivosmotivo: TStringField;
    DS_motivos: TDataSource;
    botonSalir: TBitBtn;
    botonAutorizar: TBitBtn;
    botonNoAutorizar: TBitBtn;
    botonCancelar: TBitBtn;
    solicitudes: TADOQuery;
    solicitudesid_solicitudCambio: TAutoIncField;
    solicitudesid_orden_global: TIntegerField;
    solicitudesfecha: TDateTimeField;
    solicitudesid_cama: TIntegerField;
    solicitudescama: TStringField;
    solicitudessolicitado_por: TIntegerField;
    solicitudessolicitado_por_nombre: TStringField;
    solicitudesrealizado: TDateTimeField;
    solicitudesrealizado_por: TIntegerField;
    solicitudesid_cama_destino: TIntegerField;
    solicitudescama_1: TStringField;
    solicitudeshc: TIntegerField;
    solicitudesnombre_paciente: TWideStringField;
    solicitudessexo: TStringField;
    solicitudescancelado: TDateTimeField;
    solicitudescancelado_por: TIntegerField;
    solicitudescancelado_por_nombre: TStringField;
    solicitudesautorizado: TIntegerField;
    solicitudesestado_solicitud: TStringField;
    solicitudesautorizado_fecha: TDateTimeField;
    solicitudesautorizado_por: TIntegerField;
    solicitudesautorizado_por_nombre: TStringField;
    noAutorizar: TADOStoredProc;
    Label5: TLabel;
    lb_id_solicitud: TLabel;
    procedure botonSalirClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure botonActualizarClick(Sender: TObject);
    procedure Actualizar;
    procedure FormActivate(Sender: TObject);
    procedure botonAutorizarClick(Sender: TObject);
    procedure botonNoAutorizarClick(Sender: TObject);
    procedure botonCancelarClick(Sender: TObject);
    procedure botonNuevoClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  form_CambioCama_Admision: Tform_CambioCama_Admision;

implementation

{$R *.dfm}

uses DetalleCama_form, tc_CambioCama_Autorizar_form, Tablero_form,
  tc_CambioCama_nuevaSolicitud_form;

procedure Tform_CambioCama_Admision.Actualizar;
begin
  solicitudes.Active := false;
  solicitudes.SQL.Text := 'EXEC tc_CamasCambiosSolicitudPendiente_ver @id_cama = :id_cama';
  solicitudes.Parameters.ParamByName('id_cama').Value := form_DetalleCama.camasid_cama.AsInteger;
  solicitudes.Active := true;

  if solicitudes.RecordCount > 0 then
    begin
      panelSolicitud.Visible := true;
      panelOrdenar.Visible := false;
      lb_id_solicitud.Caption := solicitudesid_solicitudCambio.AsString;
      lb_solicitado_fecha.Caption := solicitudesfecha.AsString;
      lb_solicitado_por.Caption := solicitudessolicitado_por_nombre.AsString;
      lb_estado.Caption := solicitudesestado_solicitud.AsString;

      // pendiente
      if solicitudesautorizado.AsInteger = 0 then
        begin
          lb_fecha_estado.Caption := '';
          lb_autorizado_por.Caption := '';
          lb_cama.Caption := '';
        end;

      // autorizado
      if solicitudesautorizado.AsInteger = 1 then
        begin
          lb_fecha_estado.Caption := solicitudesautorizado_fecha.AsString;
          lb_autorizado_por.Caption := solicitudesautorizado_por_nombre.AsString;
          lb_cama.Caption := solicitudescama.AsString;

          botonAutorizar.Enabled    := false;
          botonNoAutorizar.Enabled  := true;
        end;

      // no autorizado
      if solicitudesautorizado.AsInteger = 2 then
        begin
          lb_fecha_estado.Caption := solicitudesautorizado_fecha.AsString;
          lb_autorizado_por.Caption := solicitudesautorizado_por_nombre.AsString;
          lb_cama.Caption := '';

          botonAutorizar.Enabled    := true;
          botonNoAutorizar.Enabled  := false;
        end;

      botonCancelar.Enabled     := true;

      // motivos de cambio de cama
      motivos.Active := false;
      motivos.SQL.Text := 'exec tc_solicitudCambio_Motivos_ver @id_solicitudCambio = ' + solicitudesid_solicitudCambio.AsString;
      motivos.Active := true;
    end
  else
    begin
      panelSolicitud.Visible := false;
      panelOrdenar.Visible := true;
    end;
end;

procedure Tform_CambioCama_Admision.botonActualizarClick(Sender: TObject);
begin
  Actualizar;
end;

procedure Tform_CambioCama_Admision.botonAutorizarClick(Sender: TObject);
begin
  Application.CreateForm(Tform_tc_CambioCama_Autorizar, form_tc_CambioCama_Autorizar);
  form_tc_CambioCama_Autorizar.Actualizar;
  form_tc_CambioCama_Autorizar.ShowModal;
  Close;
end;

procedure Tform_CambioCama_Admision.botonCancelarClick(Sender: TObject);
begin
  // cancela el cambio de cama y cancela la reserva de la cama destino.
  if MessageDlg('¿Está seguro que desea cancelar esta solicitud de cambio de cama?',mtConfirmation,[mbNo, mbYes],0) = mrYes then
    begin
      cancelar.Parameters.ParamByName('id_solicitudCambio').Value := solicitudesid_solicitudCambio.AsInteger;
      cancelar.Parameters.ParamByName('cod_usuario').Value := form_Tablero.cod_usuario;
      cancelar.ExecProc;
      if cancelar.Parameters.ParamByName('RETURN_VALUE').Value = 0 then
        MessageDlg(cancelar.Parameters.ParamByName('mensaje').Value,mtError,[mbOk],0)
      else
        begin
          Actualizar;
          MessageDlg(cancelar.Parameters.ParamByName('mensaje').Value,mtInformation,[mbOk],0);
          Close;
        end;
    end;
end;

procedure Tform_CambioCama_Admision.botonNoAutorizarClick(Sender: TObject);
begin
  if solicitudesautorizado.AsInteger = 1 then
    begin
      if MessageDlg('¿Está seguro que desea anular la autorización de cambio de cama ya emitida?',mtConfirmation,[mbNo,mbYes],0) = mrYes then
        begin
          noAutorizar.Parameters.ParamByName('id_solicitudCambio').Value  := solicitudesid_solicitudCambio.AsInteger;
          noAutorizar.Parameters.ParamByName('cod_usuario').Value         := form_Tablero.cod_usuario;
          noAutorizar.ExecProc;
          if(noAutorizar.Parameters.ParamByName('RETURN_VALUE').Value = 1) then
            begin
              Actualizar;
              MessageDlg(noAutorizar.Parameters.ParamByName('mensaje').Value,mtInformation,[mbOk],0);
              Close;
            end
          else
            begin
              MessageDlg(noAutorizar.Parameters.ParamByName('mensaje').Value,mtError,[mbOk],0);
            end;
        end;
    end
  else
    begin
      noAutorizar.Parameters.ParamByName('id_solicitudCambio').Value  := solicitudesid_solicitudCambio.AsInteger;
      noAutorizar.Parameters.ParamByName('cod_usuario').Value         := form_Tablero.cod_usuario;
      noAutorizar.ExecProc;
      if(noAutorizar.Parameters.ParamByName('RETURN_VALUE').Value = 1) then
        begin
          Actualizar;
          MessageDlg(noAutorizar.Parameters.ParamByName('mensaje').Value,mtInformation,[mbOk],0);
          Close;
        end
      else
        begin
          MessageDlg(noAutorizar.Parameters.ParamByName('mensaje').Value,mtError,[mbOk],0);
        end;
    end;
end;

procedure Tform_CambioCama_Admision.botonNuevoClick(Sender: TObject);
begin
  // no debo permitir que haga una nueva solicitud, si ya existe una o si hay una reserva para este paciente.
  Application.CreateForm(Tform_tc_CambioCama_nuevaSolicitud, form_tc_CambioCama_nuevaSolicitud);
  form_tc_CambioCama_nuevaSolicitud.ShowModal;
end;

procedure Tform_CambioCama_Admision.botonSalirClick(Sender: TObject);
begin
  Close;
end;

procedure Tform_CambioCama_Admision.FormActivate(Sender: TObject);
begin
  Actualizar;
end;

procedure Tform_CambioCama_Admision.FormCreate(Sender: TObject);
begin
  botonNuevo.Caption := 'Ordenar'+#13+'Cambio';
end;

end.
