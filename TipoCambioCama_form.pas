unit TipoCambioCama_form;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, Vcl.Buttons;

type
  Tform_TipoCambioCama = class(TForm)
    botonCambioInterno: TBitBtn;
    botonCambioExterno: TBitBtn;
    leyenda1: TLabel;
    leyenda2: TLabel;
    Label1: TLabel;
    procedure FormCreate(Sender: TObject);
    procedure botonCambioExternoClick(Sender: TObject);
    procedure botonCambioInternoClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    nombre_servicio:string;
  end;

var
  form_TipoCambioCama: Tform_TipoCambioCama;

implementation

{$R *.dfm}

uses CamasCambio_form, tc_CambioCama_UCI_form, DetalleCama_form, Tablero_form;

procedure Tform_TipoCambioCama.botonCambioExternoClick(Sender: TObject);
begin
  Application.CreateForm(Tform_CamasCambio, form_CamasCambio);
  form_CamasCambio.ShowModal;
  Close;
end;

procedure Tform_TipoCambioCama.botonCambioInternoClick(Sender: TObject);
begin
  Application.CreateForm(Tform_tc_CambioCama_UCI, form_tc_CambioCama_UCI);
  if form_Tablero.servicio = 3 then
    form_tc_CambioCama_UCI.llamado_por := 'uci'
  else
    form_tc_CambioCama_UCI.llamado_por := 'quirofanos';

  form_tc_CambioCama_UCI.Caption := 'Cambio de cama en ' + nombre_servicio;
  form_tc_CambioCama_UCI.id_orden_global := form_DetalleCama.camasid_orden_global.AsInteger;
  form_tc_CambioCama_UCI.ShowModal;
  Close;
end;

procedure Tform_TipoCambioCama.FormCreate(Sender: TObject);
begin
  nombre_servicio := form_Tablero.servicioNombre.Caption;
  botonCambioInterno.Caption := 'A una cama en' + #13 + nombre_servicio;
  botonCambioExterno.Caption := 'A una cama fuera' + #13 + nombre_servicio;
  leyenda1.Caption := 'Cambiar el paciente a una cama ubicada en ' + nombre_servicio;
  leyenda2.Caption := 'Cambiar el paciente a una cama ubicada fuera de ' + nombre_servicio;
end;

end.
