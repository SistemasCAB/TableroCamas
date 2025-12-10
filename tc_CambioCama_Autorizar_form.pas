unit tc_CambioCama_Autorizar_form;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, Vcl.Buttons, Vcl.DBCtrls,
  Vcl.ExtCtrls, Data.DB, Data.Win.ADODB, Vcl.Grids, Vcl.DBGrids, System.UiTypes;

type
  Tform_tc_CambioCama_Autorizar = class(TForm)
    botonSalir: TBitBtn;
    botonAutorizar: TBitBtn;
    Label1: TLabel;
    cama: TLabel;
    Label2: TLabel;
    nombre_paciente: TLabel;
    Label3: TLabel;
    hc: TLabel;
    Label4: TLabel;
    sexo: TLabel;
    Bevel1: TBevel;
    Label5: TLabel;
    camasDisponibles: TADOQuery;
    camasDisponiblesid_cama: TIntegerField;
    camasDisponiblesid_habitacion: TIntegerField;
    camasDisponibleshabitacion: TStringField;
    camasDisponiblespiso: TIntegerField;
    camasDisponiblescama: TStringField;
    camasDisponiblesid_estado: TIntegerField;
    camasDisponiblescompartida: TStringField;
    DS_camasDisponibles: TDataSource;
    DBGrid1: TDBGrid;
    autorizar: TADOStoredProc;
    procedure Actualizar;
    procedure botonSalirClick(Sender: TObject);
    procedure botonAutorizarClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  form_tc_CambioCama_Autorizar: Tform_tc_CambioCama_Autorizar;

implementation

{$R *.dfm}

uses tc_CambioCama_form, DetalleCama_form, Tablero_form,
  CambioCama_Admision_form;

procedure Tform_tc_CambioCama_Autorizar.Actualizar;
begin
  camasDisponibles.Active := false;
  camasDisponibles.Active := true;

  cama.Caption            := form_CambioCama_Admision.solicitudescama.AsString;
  nombre_paciente.Caption := form_CambioCama_Admision.solicitudesnombre_paciente.AsString;
  hc.Caption              := form_CambioCama_Admision.solicitudeshc.AsString;
  sexo.Caption            := form_CambioCama_Admision.solicitudessexo.AsString;
end;

procedure Tform_tc_CambioCama_Autorizar.botonAutorizarClick(Sender: TObject);
begin
  autorizar.Parameters.ParamByName('id_solicitudCambio').Value  := form_CambioCama_Admision.solicitudesid_solicitudCambio.AsInteger;
  autorizar.Parameters.ParamByName('id_cama_destino').Value     := camasDisponiblesid_cama.AsInteger;
  autorizar.Parameters.ParamByName('cod_usuario').Value         := form_Tablero.cod_usuario;
  autorizar.ExecProc;
  if(autorizar.Parameters.ParamByName('RETURN_VALUE').Value = 1) then
    begin
      MessageDlg(autorizar.Parameters.ParamByName('mensaje').Value,mtInformation,[mbOk],0);
      Close;
    end
  else
    begin
      MessageDlg(autorizar.Parameters.ParamByName('mensaje').Value,mtError,[mbOk],0);
    end;
end;

procedure Tform_tc_CambioCama_Autorizar.botonSalirClick(Sender: TObject);
begin
  Close;
end;

end.
