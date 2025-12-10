unit AltaProbable_form;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, Vcl.Buttons,
  Data.Win.ADODB, Data.DB, Vcl.DBCtrls, Vcl.WinXPickers, Vcl.WinXCalendars,
  Vcl.Grids, Vcl.DBGrids, System.UITypes;

type
  Tform_AltaProbable = class(TForm)
    botonCancelar: TBitBtn;
    botonAceptar: TBitBtn;
    Label1: TLabel;
    lb_cama: TLabel;
    Label3: TLabel;
    lb_paciente: TLabel;
    Label5: TLabel;
    Label6: TLabel;
    fechaAlta: TCalendarPicker;
    horaAlta: TTimePicker;
    tipos_altas: TADOQuery;
    tipos_altasid_tipo_alta: TAutoIncField;
    tipos_altastipo: TStringField;
    DS_tipos_altas: TDataSource;
    hora: TADOQuery;
    horahoraServidor: TStringField;
    DBGrid1: TDBGrid;
    tc_altaProbable_set: TADOStoredProc;
    botonBorrar: TBitBtn;
    tc_altaProbable_delete: TADOStoredProc;
    procedure botonCancelarClick(Sender: TObject);
    procedure FormActivate(Sender: TObject);
    procedure botonAceptarClick(Sender: TObject);
    procedure botonBorrarClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    idOrdenGlobal:integer;
  end;

var
  form_AltaProbable: Tform_AltaProbable;

implementation

{$R *.dfm}

uses DetalleCama_form;

procedure Tform_AltaProbable.botonAceptarClick(Sender: TObject);
var
  fecha:string;
begin
  fecha := datetostr(fechaAlta.Date)+ ' ' + timetostr(horaAlta.Time);
  //showmessage(fecha);
  tc_altaProbable_set.Parameters.ParamByName('id_orden_global').Value := idOrdenGlobal;
  tc_altaProbable_set.Parameters.ParamByName('fecha').Value := fecha;
  tc_altaProbable_set.Parameters.ParamByName('id_tipoAlta').Value := tipos_altasid_tipo_alta.AsInteger;
  tc_altaProbable_set.Parameters.ParamByName('tipoAlta').Value := tipos_altastipo.AsString;
  tc_altaProbable_set.ExecProc;

  if tc_altaProbable_set.Parameters.ParamByName('RETURN_VALUE').Value = 0 then
    begin
        MessageDlg(tc_altaProbable_set.Parameters.ParamByName('mensaje').Value,mtError,[mbOk],0);
    end
  else
    begin
      form_DetalleCama.botonActualizar.Click;
      Close;
    end;
end;

procedure Tform_AltaProbable.botonBorrarClick(Sender: TObject);
begin
  if MessageDlg('¿Está seguro que desea borrar el Alta Probable?',mtConfirmation,[mbNo,mbYes],0) = mrYes then
    begin
      tc_altaProbable_delete.Parameters.ParamByName('id_orden_global').Value := idOrdenGlobal;
      tc_altaProbable_delete.ExecProc;

      if tc_altaProbable_delete.Parameters.ParamByName('RETURN_VALUE').Value = 0 then
        MessageDlg(tc_altaProbable_delete.Parameters.ParamByName('mensaje').Value,mtError,[mbOk],0)
      else
        begin
          form_DetalleCama.botonActualizar.Click;
          Close;
        end;
    end;
end;

procedure Tform_AltaProbable.botonCancelarClick(Sender: TObject);
begin
  Close;
end;

procedure Tform_AltaProbable.FormActivate(Sender: TObject);
begin
  hora.Active := false;
  hora.Active := true;
end;

end.
