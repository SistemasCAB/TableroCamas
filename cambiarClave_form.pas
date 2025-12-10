unit cambiarClave_form;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, Vcl.Buttons, Data.DB,
  Data.Win.ADODB, System.UITypes, Vcl.ExtCtrls, REST.Types, FireDAC.Stan.Intf,
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS,
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Comp.DataSet,
  FireDAC.Comp.Client, REST.Response.Adapter, REST.Client, Data.Bind.Components,
  Data.Bind.ObjectScope, Vcl.Grids, Vcl.DBGrids;

type
  TcambiarClave = class(TForm)
    aceptar: TBitBtn;
    cancelar: TBitBtn;
    clave1: TEdit;
    clave2: TEdit;
    Label2: TLabel;
    Label1: TLabel;
    actual: TEdit;
    Label3: TLabel;
    mensaje: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    Label6: TLabel;
    Label7: TLabel;
    Bevel1: TBevel;
    cambiarPassClient: TRESTClient;
    cambiarPassRequest: TRESTRequest;
    cambiarPassResponse: TRESTResponse;
    cambiarPassDSA: TRESTResponseDataSetAdapter;
    cambiarPass: TFDMemTable;
    cambiarPassestado: TWideStringField;
    cambiarPassmensaje: TWideStringField;
    procedure cancelarClick(Sender: TObject);
    procedure aceptarClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    cuenta:string;
    cambio_obligatorio:integer;  // 1 = debe cambiar la contraseña; 0= no está obligado a cambiar la contraseña.
  end;

var
  cambiarClave: TcambiarClave;

implementation

{$R *.dfm}

uses atencion_form, Tablero_form;

procedure TcambiarClave.aceptarClick(Sender: TObject);
begin
  cambiarPassClient.BaseURL := form_Tablero.url + '/aplicacion/cambiarPassword';
  cambiarPassRequest.Params[0].Value := form_Tablero.tokenAcceso;
  cambiarPassRequest.Params[1].Value := cuenta;
  cambiarPassRequest.Params[2].Value := actual.Text;
  cambiarPassRequest.Params[3].Value := clave1.Text;
  cambiarPassRequest.Params[4].Value := clave2.Text;
  cambiarPassRequest.Execute;

  if cambiarPassResponse.StatusCode = 200 then
    begin
      if cambiarPassestado.AsInteger = 1 then
        begin
          MessageDlg(cambiarPassmensaje.AsString,mtInformation,[mbOk],0);
          Close;
        end
      else
        MessageDlg(cambiarPassmensaje.AsString,mtError,[mbOk],0);
    end;
end;

procedure TcambiarClave.cancelarClick(Sender: TObject);
begin
  if cambio_obligatorio  = 1 then
    begin
      Application.CreateForm(Tatencion, atencion);
      atencion.ShowModal;
    end
  else
    Close;
end;

end.
