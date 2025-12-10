unit internacionEstado_form;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, REST.Types, FireDAC.Stan.Intf,
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS,
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, Data.DB, FireDAC.Comp.DataSet,
  FireDAC.Comp.Client, REST.Response.Adapter, REST.Client, Data.Bind.Components,
  Data.Bind.ObjectScope, Vcl.StdCtrls, Vcl.Mask, Vcl.Buttons, Vcl.ExtCtrls,
  Vcl.Grids, Vcl.DBGrids, Vcl.WinXPickers, Vcl.WinXCalendars, Data.Win.ADODB, System.UITypes;

type
  Tform_internacionEstado = class(TForm)
    camasClient: TRESTClient;
    camasRequest: TRESTRequest;
    camasResponse: TRESTResponse;
    camasDSA: TRESTResponseDataSetAdapter;
    camas: TFDMemTable;
    grilla: TDBGrid;
    Panel1: TPanel;
    botonActualizar: TBitBtn;
    Label1: TLabel;
    botonSalir: TBitBtn;
    DS_camas: TDataSource;
    camasid_cama: TWideStringField;
    camasid_habitacion: TWideStringField;
    camascama: TWideStringField;
    camasid_tipo_internacion: TWideStringField;
    camasvirtual: TWideStringField;
    camasid_estado: TWideStringField;
    camasestado: TWideStringField;
    camascolor: TWideStringField;
    camasnombre_color: TWideStringField;
    fec: TCalendarPicker;
    hora: TTimePicker;
    Label2: TLabel;
    procedure botonSalirClick(Sender: TObject);
    procedure botonActualizarClick(Sender: TObject);
    procedure grillaDrawColumnCell(Sender: TObject; const Rect: TRect;
      DataCol: Integer; Column: TColumn; State: TGridDrawState);
    function ConvertirHexToColor(Color: String):TColor ;
    function QuitarHash(col: string):string ;
    procedure FormCreate(Sender: TObject);
    procedure FormActivate(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    activo:integer;
  end;

var
  form_internacionEstado: Tform_internacionEstado;

implementation

{$R *.dfm}

uses Tablero_form;

procedure Tform_internacionEstado.botonActualizarClick(Sender: TObject);
var
  fecha:string;
begin
  fecha := datetostr(fec.Date)+ ' ' + timetostr(hora.Time);

  if fecha <> '' then
    begin
      camasClient.BaseURL := form_Tablero.url + '/reportes/internacionFecha';
      camasRequest.Params.ParameterByName('TokenAcceso').Value := form_Tablero.tokenAcceso;
      camasRequest.Params.ParameterByName('fecha').Value := fecha;
      camasRequest.Execute;
      if camasResponse.StatusCode <> 200 then
        begin
          MessageDlg('Ha ocurrido un problema en la ejecución del servicio internacionFecha.',mtError,[mbOk],0);
        end
      else
        begin
          if camas.RecordCount > 0 then
            activo := 1;
        end;
    end
  else
    begin
      MessageDlg('Primero debe elegir una fecha para consultar',mtError,[mbOk],0);
    end;
end;

procedure Tform_internacionEstado.botonSalirClick(Sender: TObject);
begin
  Close;
end;

function Tform_internacionEstado.ConvertirHexToColor(Color: String): TColor;
//  Convierte un color definido como HTML Hexadecimal Ej. #458712 al formato TColor
var
    rColor : TColor;
begin
  rColor := clWhite;
  Color := QuitarHash(Color);

  if (length(color) = 6) then
    begin
      {remember that TColor is bgr not rgb: so you need to switch then around}
      color := '$00' + copy(color,5,2) + copy(color,3,2) + copy(color,1,2);
      rColor := StrToInt(color);
    end;
  result := rColor;
end;

procedure Tform_internacionEstado.FormActivate(Sender: TObject);
begin
  botonActualizar.Click;
end;

procedure Tform_internacionEstado.FormCreate(Sender: TObject);
begin
  activo := 0;
  hora.Time := Time;
  fec.Date := Now;
end;

procedure Tform_internacionEstado.grillaDrawColumnCell(Sender: TObject;
  const Rect: TRect; DataCol: Integer; Column: TColumn; State: TGridDrawState);
begin
  if Column.Index = 2 then
    begin
      if activo = 1 then
        grilla.Canvas.Brush.Color := ConvertirHexToColor(camascolor.AsString)
      else
        grilla.Canvas.Brush.Color := clWhite;
      // repinto la celda
      grilla.DefaultDrawColumnCell(Rect, Datacol, Column, State);
    end;
end;

function Tform_internacionEstado.QuitarHash(col: string): string;
begin
  if col[1] = '#' then
        col := StringReplace(col,'#','',[rfReplaceAll]);
    result := col;
end;

end.
