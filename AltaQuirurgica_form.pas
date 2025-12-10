unit AltaQuirurgica_form;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.WinXCalendars, Vcl.StdCtrls,
  Vcl.Buttons, Vcl.WinXPickers, Vcl.DBCtrls, Vcl.DBCGrids, Data.DB,
  Data.Win.ADODB, System.UITypes;

type
  Tform_AltaQuirurgica = class(TForm)
    botonCancelar: TBitBtn;
    botonAceptar: TBitBtn;
    Label1: TLabel;
    lb_cama: TLabel;
    Label3: TLabel;
    lb_paciente: TLabel;
    fechaAlta: TCalendarPicker;
    horaAlta: TTimePicker;
    Label5: TLabel;
    Label6: TLabel;
    lista_tipos: TDBLookupComboBox;
    Label7: TLabel;
    tipos_altas: TADOQuery;
    tipos_altasid_tipo_alta: TAutoIncField;
    tipos_altastipo: TStringField;
    DS_tipos_altas: TDataSource;
    tc_nuevaAlerta_quirurgica: TADOStoredProc;
    tc_altaQuirurgica: TADOStoredProc;
    hora: TADOQuery;
    horahoraServidor: TStringField;
    procedure botonCancelarClick(Sender: TObject);
    procedure FormActivate(Sender: TObject);
    procedure botonAceptarClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    hc,id_cama, idOrdenGlobal:integer;
  end;

var
  form_AltaQuirurgica: Tform_AltaQuirurgica;

implementation

{$R *.dfm}

uses DetalleCama_form, Tablero_form;

procedure Tform_AltaQuirurgica.botonAceptarClick(Sender: TObject);
var
  fecha:string;
begin
  fecha := datetostr(fechaAlta.Date)+ ' ' + timetostr(horaAlta.Time);

  tc_altaQuirurgica.Parameters.ParamByName('hc').Value              := hc;
  tc_altaQuirurgica.Parameters.ParamByName('id_cama').Value         := id_cama;
  tc_altaQuirurgica.Parameters.ParamByName('id_orden_global').Value := idOrdenGlobal;
  tc_altaQuirurgica.Parameters.ParamByName('fecha').Value           := fecha;
  tc_altaQuirurgica.Parameters.ParamByName('id_tipo_alta').Value    := tipos_altasid_tipo_alta.AsInteger;
  tc_altaQuirurgica.Parameters.ParamByName('cod_usuario').Value     := form_Tablero.cod_usuario;
  tc_altaQuirurgica.ExecProc;

  if tc_altaQuirurgica.Parameters.ParamByName('RETURN_VALUE').Value > 0 then
    begin
      MessageDlg(tc_altaQuirurgica.Parameters.ParamByName('mensaje').Value,mtInformation,[mbOk],0);
      Close;
    end
  else
    begin
      MessageDlg(tc_altaQuirurgica.Parameters.ParamByName('mensaje').Value,mtError,[mbOk],0)
    end;
end;

procedure Tform_AltaQuirurgica.botonCancelarClick(Sender: TObject);
begin
  Close;
end;

procedure Tform_AltaQuirurgica.FormActivate(Sender: TObject);
begin
  tipos_altas.Active := false;
  tipos_altas.Active := true;

  hora.Active := false;
  hora.Active := true;

  horaAlta.Time := strtotime(horahoraServidor.AsString);
  fechaAlta.Date := Now;
end;

end.
