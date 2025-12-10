unit AlertaAlta_form;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.ExtCtrls, Vcl.StdCtrls, Vcl.Buttons;

type
  Tform_AlertaAlta = class(TForm)
    Panel1: TPanel;
    Label1: TLabel;
    Label2: TLabel;
    botonAlta: TBitBtn;
    botonCancelar: TBitBtn;
    procedure FormCreate(Sender: TObject);
    procedure botonCancelarClick(Sender: TObject);
    procedure botonAltaClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  form_AlertaAlta: Tform_AlertaAlta;

implementation

{$R *.dfm}

uses DetalleCama_form;

procedure Tform_AlertaAlta.botonAltaClick(Sender: TObject);
begin
  form_DetalleCama.AltaDefinitiva;
  Close;
end;

procedure Tform_AlertaAlta.botonCancelarClick(Sender: TObject);
begin
  Close;
end;

procedure Tform_AlertaAlta.FormCreate(Sender: TObject);
begin
  botonAlta.Caption := 'Si, estoy seguro' + #13 + 'El paciente se va de la CAB';
end;

end.
