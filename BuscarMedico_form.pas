unit BuscarMedico_form;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Data.DB, Data.Win.ADODB, Vcl.StdCtrls,
  Vcl.Buttons, Vcl.Grids, Vcl.DBGrids;

type
  Tform_BuscarMedico = class(TForm)
    Label8: TLabel;
    Label1: TLabel;
    medicoBuscado: TEdit;
    DBGrid1: TDBGrid;
    botonCancelar: TBitBtn;
    botonSeleccionar: TBitBtn;
    medicos: TADOQuery;
    medicosnro_medico: TAutoIncField;
    medicosapellido: TWideStringField;
    medicosnombre: TWideStringField;
    DataSource1: TDataSource;
    procedure botonCancelarClick(Sender: TObject);
    procedure medicoBuscadoKeyPress(Sender: TObject; var Key: Char);
    procedure medicoBuscadoChange(Sender: TObject);
    procedure botonSeleccionarClick(Sender: TObject);
    procedure FormActivate(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    buscar :integer;
    llamado_por:string;
  end;

var
  form_BuscarMedico: Tform_BuscarMedico;

implementation

{$R *.dfm}

uses DetalleCama_form, EgresoPaciente_form;

procedure Tform_BuscarMedico.botonCancelarClick(Sender: TObject);
begin
  Close;
end;

procedure Tform_BuscarMedico.botonSeleccionarClick(Sender: TObject);
begin
  if llamado_por = 'altaPaciente' then
    begin
      form_EgresoPaciente.nroMed := medicosnro_medico.AsInteger;
      form_EgresoPaciente.lb_nom_medico.Caption := medicosnro_medico.AsString  + ' - ' + medicosnombre.AsString;
      form_EgresoPaciente.nro_medico.Text := medicosnro_medico.AsString;
    end;
  Close;
end;

procedure Tform_BuscarMedico.FormActivate(Sender: TObject);
begin
  medicos.Active := false;
  medicos.Active := true;
end;

procedure Tform_BuscarMedico.medicoBuscadoChange(Sender: TObject);
var
  exito:boolean;
begin
  if medicoBuscado.Text <> '' then
    begin
      if buscar = 0 then // buscar números
        begin
          exito := medicos.Locate('nro_medico',medicoBuscado.Text,[loCaseInsensitive,loPartialKey]);
          if not exito then
            begin
              medicoBuscado.Color:= $00A8A8FF;
              medicoBuscado.Font.Style:= [fsBold,fsStrikeOut];
            end
          else
            begin
              medicoBuscado.Color:= clWhite;
              medicoBuscado.Font.Style:= [];
            end;
        end
      else
        begin
          exito := medicos.Locate('apellido',medicoBuscado.Text,[loCaseInsensitive,loPartialKey]);
          if not exito then
            begin
              medicoBuscado.Color:= $00A8A8FF;
              medicoBuscado.Font.Style:= [fsBold,fsStrikeOut];
            end
          else
            begin
              medicoBuscado.Color:= clWhite;
              medicoBuscado.Font.Style:= [];
            end;
        end;
    end
  else
    medicos.First;
end;

procedure Tform_BuscarMedico.medicoBuscadoKeyPress(Sender: TObject; var Key: Char);
begin
  if key = #13 then
    begin
      botonSeleccionar.Click;
    end
  else
    begin
      if CharInSet(key,['0'..'9']) then
        begin
          // buscar por número de médico
          buscar := 0;
        end
      else
        begin
          // buscar por nombre del médico
          buscar := 1;
        end;
    end;
end;

end.
