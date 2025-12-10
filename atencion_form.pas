unit atencion_form;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, Vcl.Buttons, Vcl.ExtCtrls;

type
  Tatencion = class(TForm)
    Image1: TImage;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    aceptar: TBitBtn;
    cancelar: TBitBtn;
    procedure cancelarClick(Sender: TObject);
    procedure aceptarClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  atencion: Tatencion;

implementation

{$R *.dfm}

procedure Tatencion.aceptarClick(Sender: TObject);
begin
  Close;
end;

procedure Tatencion.cancelarClick(Sender: TObject);
begin
  Application.Terminate;
end;

end.
