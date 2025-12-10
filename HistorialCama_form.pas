unit HistorialCama_form;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, Vcl.WinXCalendars,
  Data.DB, Vcl.Buttons, Vcl.Grids, Vcl.DBGrids, Data.Win.ADODB, Vcl.ExtCtrls;

type
  Tform_historialCama = class(TForm)
    DBGrid1: TDBGrid;
    DS_bitacora: TDataSource;
    bitacora: TADOStoredProc;
    Panel1: TPanel;
    Label1: TLabel;
    Label2: TLabel;
    desde: TCalendarPicker;
    hasta: TCalendarPicker;
    botonSalir: TBitBtn;
    botonActualizar: TBitBtn;
    procedure FormCreate(Sender: TObject);
    procedure botonSalirClick(Sender: TObject);
    procedure botonActualizarClick(Sender: TObject);
    procedure FormActivate(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  form_historialCama: Tform_historialCama;

implementation

{$R *.dfm}

uses DetalleCama_form;

procedure Tform_historialCama.botonActualizarClick(Sender: TObject);
var
  dd,hh:string;
  year, month, day:Word;
begin
  DecodeDate(desde.Date,Year,Month,day);
  dd := inttostr(year)+'-'+inttostr(month)+'-'+inttostr(day) + ' 00:00:00';

  DecodeDate(hasta.Date,Year,Month,day);
  hh := inttostr(year)+'-'+inttostr(month)+'-'+inttostr(day) + ' 23:59:59';

  bitacora.Close;
  bitacora.Parameters.ParamByName('id_cama').Value := form_DetalleCama.camasid_cama.AsInteger;
  bitacora.Parameters.ParamByName('desde').Value := dd;
  bitacora.Parameters.ParamByName('hasta').Value := hh;
  bitacora.Open;
end;

procedure Tform_historialCama.botonSalirClick(Sender: TObject);
begin
  Close;
end;

procedure Tform_historialCama.FormActivate(Sender: TObject);
begin
  botonActualizar.Click;
end;

procedure Tform_historialCama.FormCreate(Sender: TObject);
begin
  desde.Date := now;
  hasta.Date := now;
end;

end.
