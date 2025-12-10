unit tc_CambioCama_nuevaSolicitud_form;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Data.DB, Vcl.Grids, Vcl.DBGrids,
  Vcl.StdCtrls, Data.Win.ADODB, Vcl.Buttons, Vcl.ExtCtrls, Vcl.Imaging.pngimage, System.UITypes;

type
  Tform_tc_CambioCama_nuevaSolicitud = class(TForm)
    Label1: TLabel;
    Label2: TLabel;
    DBGrid2: TDBGrid;
    camasDisponibles: TADOQuery;
    camasDisponiblesid_cama: TIntegerField;
    camasDisponiblesid_habitacion: TIntegerField;
    camasDisponibleshabitacion: TStringField;
    camasDisponiblespiso: TIntegerField;
    camasDisponiblescama: TStringField;
    camasDisponiblesid_estado: TIntegerField;
    camasDisponiblescompartida: TStringField;
    DS_camasDisponibles: TDataSource;
    botonCancelar: TBitBtn;
    botonAceptar: TBitBtn;
    nom_paciente: TLabel;
    camaorigen: TLabel;
    cama_destino: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    Bevel1: TBevel;
    Bevel2: TBevel;
    tc_CamasCambio_nuevo: TADOStoredProc;
    procedure actualizarDisponibles;
    procedure FormActivate(Sender: TObject);
    procedure botonCancelarClick(Sender: TObject);
    procedure DS_camasDisponiblesDataChange(Sender: TObject; Field: TField);
    procedure botonAceptarClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    id_camaorigen:integer;
  end;

var
  form_tc_CambioCama_nuevaSolicitud: Tform_tc_CambioCama_nuevaSolicitud;

implementation

{$R *.dfm}

uses tc_CambioCama_form, DetalleCama_form, Tablero_form,
  CambioCama_Admision_form;

{ Tform_tc_CambioCama }

procedure Tform_tc_CambioCama_nuevaSolicitud.actualizarDisponibles;
begin
  camasDisponibles.Active := false;
  camasDisponibles.Active := true;
end;

procedure Tform_tc_CambioCama_nuevaSolicitud.botonAceptarClick(Sender: TObject);
begin
  // crea una solicitud de cambio de cama, autorizada
  // también reserva la cama de destino, para que no sea ocupada.
  tc_CamasCambio_nuevo.Parameters.ParamByName('id_orden_global').Value  := form_DetalleCama.camasid_orden_global.AsInteger;
  tc_CamasCambio_nuevo.Parameters.ParamByName('id_cama').Value          := form_DetalleCama.camasid_cama.AsInteger;
  tc_CamasCambio_nuevo.Parameters.ParamByName('cod_usuario').Value      := form_Tablero.cod_usuario;
  tc_CamasCambio_nuevo.Parameters.ParamByName('id_cama_destino').Value  := camasDisponiblesid_cama.AsInteger;
  tc_CamasCambio_nuevo.Parameters.ParamByName('hc').Value               := form_DetalleCama.camashc.AsInteger;

  tc_CamasCambio_nuevo.ExecProc;

  if(tc_CamasCambio_nuevo.Parameters.ParamByName('RETURN_VALUE').Value = 1) then
    begin
      MessageDlg(tc_CamasCambio_nuevo.Parameters.ParamByName('mensaje').Value,mtInformation,[mbOK],0);
      form_CambioCama_Admision.Actualizar;
      Close;
    end
  else
    begin
      MessageDlg(tc_CamasCambio_nuevo.Parameters.ParamByName('mensaje').Value,mtError,[mbOK],0);
    end;
end;

procedure Tform_tc_CambioCama_nuevaSolicitud.botonCancelarClick(Sender: TObject);
begin
  Close;
end;

procedure Tform_tc_CambioCama_nuevaSolicitud.DS_camasDisponiblesDataChange(Sender: TObject;
  Field: TField);
begin
  cama_destino.Caption := camasDisponiblescompartida.AsString;
end;

procedure Tform_tc_CambioCama_nuevaSolicitud.FormActivate(Sender: TObject);
begin
  nom_paciente.Caption  := form_DetalleCama.camasnombre_paciente.AsString;
  camaorigen.Caption    := form_DetalleCama.camascama.AsString;
  actualizarDisponibles;
end;

procedure Tform_tc_CambioCama_nuevaSolicitud.FormCreate(Sender: TObject);
begin
  botonAceptar.Caption := 'Avisar a' + #13 + 'Enfermería';
end;

end.
