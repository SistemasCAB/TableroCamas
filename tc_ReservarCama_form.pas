unit tc_ReservarCama_form;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, Vcl.Buttons, Vcl.ExtCtrls,
  Vcl.DBCtrls, Data.DB, Data.Win.ADODB, System.UITypes;

type
  Tform_tc_ReservarCama = class(TForm)
    Panel1: TPanel;
    Label1: TLabel;
    lb_habitacion: TLabel;
    lb_cama: TLabel;
    Label6: TLabel;
    panelReservaActual: TPanel;
    Label2: TLabel;
    lb_fecha_reserva: TLabel;
    Label4: TLabel;
    lb_reservada_para: TLabel;
    Label7: TLabel;
    lb_hc: TLabel;
    Label3: TLabel;
    motivo: TMemo;
    botonEliminarReserva: TBitBtn;
    panelReservaNueva: TPanel;
    Label5: TLabel;
    botonReservar: TBitBtn;
    motivoReseva: TMemo;
    asignar: TCheckBox;
    listaCirugias: TDBLookupComboBox;
    Label8: TLabel;
    lb_reservada_por: TLabel;
    BitBtn3: TBitBtn;
    BitBtn1: TBitBtn;
    camasCx: TADOQuery;
    DS_camasCx: TDataSource;
    camasCxid_cama: TIntegerField;
    camasCxcama: TStringField;
    camasCxhc: TIntegerField;
    camasCxnombre_paciente: TWideStringField;
    camasCxdatos: TStringField;
    reservar: TADOStoredProc;
    camasCxid_orden_global: TIntegerField;
    tc_camaReserva_eliminar: TADOStoredProc;
    procedure asignarClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure ActualizarReserva;
    procedure FormActivate(Sender: TObject);
    procedure BitBtn1Click(Sender: TObject);
    procedure BitBtn3Click(Sender: TObject);
    procedure camasCxCalcFields(DataSet: TDataSet);
    procedure botonReservarClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure botonEliminarReservaClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    id_reserva,id_cama:integer;
  end;

var
  form_tc_ReservarCama: Tform_tc_ReservarCama;

implementation

{$R *.dfm}

uses DetalleCama_form, Tablero_form;

procedure Tform_tc_ReservarCama.ActualizarReserva;
begin
  form_DetalleCama.botonActualizar.Click;

  lb_cama.Caption := form_DetalleCama.camascama.AsString;
  lb_habitacion.Caption := form_DetalleCama.camashabitacion.AsString;

  if form_DetalleCama.camasid_estado.AsInteger = 6 then // si está reservada
    begin
      // cama reservada
      panelReservaNueva.Visible := false;
      panelReservaActual.Visible := true;
      form_tc_ReservarCama.Height := 372;
      lb_reservada_para.Caption := form_DetalleCama.tc_camaReserva_verreservada_para.AsString;
      lb_hc.Caption := form_DetalleCama.tc_camaReserva_verhc.AsString;
      motivo.Text := form_DetalleCama.tc_camaReserva_vermotivo.AsString;
      lb_fecha_reserva.Caption := form_DetalleCama.tc_camaReserva_verfecha_reserva.AsString;
      lb_reservada_por.Caption := form_DetalleCama.tc_camaReserva_verreservada_por_nombre.AsString;
    end
  else
    begin
      // cama no reservada
      camasCx.Active := false;
      camasCx.SQL.Text := 'exec tc_camasQuirofanoOcupadas_ver';
      camasCx.Active := true;
      if camasCx.RecordCount > 0 then
        begin
          asignar.Enabled := true;
          listaCirugias.Enabled := true;
        end
      else
        begin
          asignar.Enabled := false;
          listaCirugias.Enabled := false;
        end;
      panelReservaNueva.Visible := true;
      panelReservaActual.Visible := false;
      form_tc_ReservarCama.Height := 334;
    end;
end;

procedure Tform_tc_ReservarCama.asignarClick(Sender: TObject);
begin
  if asignar.Checked then
    listaCirugias.Enabled := true
  else
    listaCirugias.Enabled := false;
end;

procedure Tform_tc_ReservarCama.BitBtn1Click(Sender: TObject);
begin
  Close;
end;

procedure Tform_tc_ReservarCama.BitBtn3Click(Sender: TObject);
begin
  Close;
end;

procedure Tform_tc_ReservarCama.botonEliminarReservaClick(Sender: TObject);
begin
  if MessageDlg('¿Está seguro que desea eliminar esta reserva?',mtConfirmation,[mbNo, mbYes],0) = mrYes then
    begin
      tc_camaReserva_eliminar.Parameters.ParamByName('id_reserva').Value := id_reserva;
      tc_camaReserva_eliminar.Parameters.ParamByName('id_motivo').Value := 1;
      tc_camaReserva_eliminar.Parameters.ParamByName('cod_usuario').Value := form_Tablero.cod_usuario;
      tc_camaReserva_eliminar.ExecProc;

      if tc_camaReserva_eliminar.Parameters.ParamByName('RETURN_VALUE').Value = 1 then
        begin
          MessageDlg(tc_camaReserva_eliminar.Parameters.ParamByName('mensaje').Value,mtInformation,[mbOk],0);
          form_DetalleCama.botonActualizar.Click;
          Close;
        end
      else
        begin
          MessageDlg(tc_camaReserva_eliminar.Parameters.ParamByName('mensaje').Value,mtError,[mbOk],0);
        end;
    end;
end;

procedure Tform_tc_ReservarCama.botonReservarClick(Sender: TObject);
begin
  if motivoReseva.Text <> '' then
    begin
      reservar.Parameters.ParamByName('id_cama_reservada').Value := id_cama;
      reservar.Parameters.ParamByName('motivo').Value := motivoReseva.Text;
      reservar.Parameters.ParamByName('cod_usuario').Value := form_tablero.cod_usuario;

      if asignar.Checked then
        begin
          // la reserva será asignada a un paciente de cirugía
          reservar.Parameters.ParamByName('id_orden_global').Value := camasCxid_orden_global.AsInteger;
          reservar.Parameters.ParamByName('id_cama_cx').Value := camasCxid_cama.AsInteger;
          reservar.Parameters.ParamByName('hc').Value := camasCxhc.AsInteger;
        end
      else
        begin
          // la reserva no será asignada a nadie.
          reservar.Parameters.ParamByName('id_orden_global').Value := null;
          reservar.Parameters.ParamByName('id_cama_cx').Value := null;
          reservar.Parameters.ParamByName('hc').Value := null;
        end;

      reservar.ExecProc;

      if reservar.Parameters.ParamByName('RETURN_VALUE').Value = 1 then
        begin
          MessageDlg(reservar.Parameters.ParamByName('mensaje').Value,mtInformation,[mboK],0);
        end
      else
        begin
          MessageDlg(reservar.Parameters.ParamByName('mensaje').Value,mtError,[mboK],0);
        end;
    end
  else
    begin
      MessageDlg('Debe indicar el motivo por el cual está reservando esta cama',mtError,[mbOK],0);
    end;

  ActualizarReserva;
end;

procedure Tform_tc_ReservarCama.camasCxCalcFields(DataSet: TDataSet);
begin
  camasCxdatos.AsString := camasCxcama.AsString + ' - ' + camasCxnombre_paciente.AsString;
end;

procedure Tform_tc_ReservarCama.FormActivate(Sender: TObject);
begin
  ActualizarReserva;
end;

procedure Tform_tc_ReservarCama.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  action := caFree;
end;

procedure Tform_tc_ReservarCama.FormCreate(Sender: TObject);
begin
  botonEliminarReserva.Caption := 'Eliminar' + #13 + 'Reserva';
end;

end.
