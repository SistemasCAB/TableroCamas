unit PacientesAislados_form;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Data.DB, Vcl.Grids, Vcl.DBGrids,
  Vcl.StdCtrls, Vcl.Buttons, Vcl.ExtCtrls, REST.Types, FireDAC.Stan.Intf,
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS,
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Comp.DataSet,
  FireDAC.Comp.Client, REST.Response.Adapter, REST.Client, Data.Bind.Components,
  Data.Bind.ObjectScope, System.UITypes;

type
  Tform_PacientesAislados = class(TForm)
    Panel1: TPanel;
    botonActualizar: TBitBtn;
    botonSalir: TBitBtn;
    DS_pacientes: TDataSource;
    grilla: TDBGrid;
    pacientesClient: TRESTClient;
    pacientesRequest: TRESTRequest;
    pacientesResponse: TRESTResponse;
    pacientesDSA: TRESTResponseDataSetAdapter;
    pacientes: TFDMemTable;
    pacienteshc: TWideStringField;
    pacientesnombre_paciente: TWideStringField;
    pacientesfecha_nacimiento: TWideStringField;
    pacientesedad: TWideStringField;
    pacientesdni: TWideStringField;
    buscado: TEdit;
    Label1: TLabel;
    procedure botonSalirClick(Sender: TObject);
    procedure botonActualizarClick(Sender: TObject);
    procedure buscadoKeyPress(Sender: TObject; var Key: Char);
    procedure buscadoChange(Sender: TObject);
  private
    { Private declarations }
    buscar:integer;
  public
    { Public declarations }
  end;

var
  form_PacientesAislados: Tform_PacientesAislados;

implementation

{$R *.dfm}

uses Tablero_form;

procedure Tform_PacientesAislados.botonActualizarClick(Sender: TObject);
begin
  pacientesClient.BaseURL := form_Tablero.url + '/pacientes/aislados';
  pacientesRequest.Params.ParameterByName('TokenAcceso').Value := form_Tablero.tokenAcceso;
  pacientesRequest.Execute;
  if pacientesResponse.StatusCode <> 200 then
    begin
      MessageDlg('Ha ocurrido un problema en la ejecución del servicio pacientes/aislados.',mtError,[mbOk],0);
    end
  else
    begin
      if pacientes.RecordCount > 0 then
        grilla.Enabled := true
      else
        grilla.Enabled := false;
    end;
end;

procedure Tform_PacientesAislados.botonSalirClick(Sender: TObject);
begin
  Close;
end;

procedure Tform_PacientesAislados.buscadoChange(Sender: TObject);
var
  exito:boolean;
begin
  if buscado.Text <> '' then
    begin
      if buscar = 0 then // buscar hc
        begin
          exito := pacientes.Locate('hc',buscado.Text,[]);
          if not exito then
            begin
              buscado.Color:= $00A8A8FF;
              buscado.Font.Style:= [fsBold,fsStrikeOut];
            end
          else
            begin
              buscado.Color:= clWhite;
              buscado.Font.Style:= [];
            end;
        end
      else
        begin
          exito := pacientes.Locate('nombre_paciente',buscado.Text,[loCaseInsensitive,loPartialKey]);
          if not exito then
            begin
              buscado.Color:= $00A8A8FF;
              buscado.Font.Style:= [fsBold,fsStrikeOut];
            end
          else
            begin
              buscado.Color:= clWhite;
              buscado.Font.Style:= [];
            end;
        end;
    end
  else
    pacientes.First;
end;


procedure Tform_PacientesAislados.buscadoKeyPress(Sender: TObject;
  var Key: Char);
begin
  if key = #13 then
    begin
      //botonSeleccionar.Click;
    end
  else
    begin
      if CharInSet(key,['0'..'9']) then
        begin
          // buscar por hc
          buscar := 0;
        end
      else
        begin
          // buscar por apellido
          buscar := 1;
        end;
    end;
end;

end.
