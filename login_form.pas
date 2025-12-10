unit login_form;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, Data.DB, Data.Win.ADODB,
  Vcl.Buttons, Vcl.Imaging.jpeg, Vcl.ExtCtrls, REST.Types, FireDAC.Stan.Intf,
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS,
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Comp.DataSet,
  FireDAC.Comp.Client, REST.Response.Adapter, REST.Client, Data.Bind.Components,
  Data.Bind.ObjectScope,System.UiTypes, Vcl.Imaging.GIFImg, ShellApi;

type
  TformLogin = class(TForm)
    lb_version: TLabel;
    panelLogin: TPanel;
    Label2: TLabel;
    cuenta: TEdit;
    Label3: TLabel;
    clave: TEdit;
    cancelar: TBitBtn;
    aceptar: TBitBtn;
    espere: TImage;
    LoginCli: TRESTClient;
    LoginReq: TRESTRequest;
    LoginRes: TRESTResponse;
    LoginDSA: TRESTResponseDataSetAdapter;
    LoginReg: TFDMemTable;
    LoginRegestado: TWideStringField;
    LoginRegId_Usuario: TWideStringField;
    LoginRegdni: TWideStringField;
    LoginRegnombre: TWideStringField;
    LoginRegapellido: TWideStringField;
    LoginRegacceso_tablero: TWideStringField;
    datosCli: TRESTClient;
    datosReq: TRESTRequest;
    datosRes: TRESTResponse;
    datosDSA: TRESTResponseDataSetAdapter;
    datos: TFDMemTable;
    datosestado: TWideStringField;
    datosmensaje: TWideStringField;
    datoscod_usuario: TWideStringField;
    datoscuenta: TWideStringField;
    datosapellido: TWideStringField;
    datosnombre: TWideStringField;
    datosadministrador: TWideStringField;
    datosusuario_ticket: TWideStringField;
    datosusuario_biocom: TWideStringField;
    datoscambiar_clave: TWideStringField;
    olvidePass: TLinkLabel;
    Image1: TImage;
    Label1: TLabel;
    procedure cancelarClick(Sender: TObject);
    procedure aceptarClick(Sender: TObject);
    procedure FormActivate(Sender: TObject);
    procedure cuentaKeyPress(Sender: TObject; var Key: Char);
    procedure claveKeyPress(Sender: TObject; var Key: Char);
    procedure olvidePassLinkClick(Sender: TObject; const Link: string;
      LinkType: TSysLinkType);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  formLogin: TformLogin;

implementation

{$R *.dfm}

uses Tablero_form, cambiarClave_form;

//clave del usuario tablero.camas: RwEnFp8hwWOkPD9

procedure TformLogin.aceptarClick(Sender: TObject);
var
  mensaje :string;
begin
  if (cuenta.Text <> '') and (clave.Text <> '') then
    begin
      panelLogin.Visible := false;
      espere.Visible := true;
      TGIFImage(espere.Picture.Graphic).Animate := True;



      // creo un nuevo hilo para ejecutar el servicio web.
      TThread.CreateAnonymousThread(procedure
      begin
        //LoginCli.BaseURL := form_Tablero.urlMarkey + '/api/login?APIKey='+ form_Tablero.APIKey +'&Usuario='+ cuenta.Text +'&Password=' + clave.Text;
        LoginCli.BaseURL := 'https://clinicaadventista.markey.com.ar/APIMarkeyCAB/api/login?APIKey=d5e75bde-205b-4468-86ec-67e7160bad2e&Usuario='+ cuenta.Text +'&Password=' + clave.Text;
        LoginReq.Execute;

        TThread.Synchronize(nil, procedure
          begin
            if LoginRes.StatusCode = 200 then
              begin
                if (LoginRegacceso_tablero.AsBoolean = True) then
                  begin
                    form_Tablero.usuarioActivo.Caption  := LoginRegapellido.AsString + ', ' + LoginRegnombre.AsString;
                    form_Tablero.usuarioActivo.Hint     := 'DNI: ' + LoginRegdni.AsString;

                    // Buscar usuario en BD CAB
                    datosCli.BaseURL := form_Tablero.url + '/aplicacion/buscarUsuarioDNI';
                    datosReq.Params.ParameterByName('TokenAcceso').Value :=  form_tablero.tokenAcceso;
                    datosReq.Params.ParameterByName('dni').Value := cuenta.Text;
                    datosReq.Execute;

                    if datosRes.StatusCode = 200 then
                      begin
                        form_Tablero.cod_usuario            := datoscod_usuario.AsInteger;
                        form_Tablero.usuario_biocom         := datosusuario_biocom.AsInteger;
                        form_Tablero.id_usuario_ticket      := datosusuario_ticket.AsInteger;
                        form_Tablero.cuenta                 := datoscuenta.AsString;
                      end
                    else
                      begin
                        mensaje := datosmensaje.AsString + #13 +#13+ 'Recuerde que al 3 intento la cuenta se bloqueará.';
                        MessageDlg(mensaje,mtError,[mbOk],0);
                      end;

                    Close;
                  end
                else
                  begin
                    panelLogin.Visible := true;
                    espere.Visible := false;
                    TGIFImage(espere.Picture.Graphic).Animate := false;
                    MessageDlg('Hola ' + LoginRegapellido.AsString + ', ' + LoginRegnombre.AsString + #13+#13+ 'No estás habilitado para usar el Tablero de Camas.',mtError,[mbOk],0);
                  end;
              end
            else
              begin
                panelLogin.Visible := true;
                espere.Visible := false;
                TGIFImage(espere.Picture.Graphic).Animate := false;
                mensaje := 'Acceso denegado' + #13 +#13+ 'Recuerde que al 3 intento la cuenta se bloqueará.';
                MessageDlg(mensaje,mtError,[mbOk],0);
              end;
          end
          );
      end
      ).Start;
    end
  else
    begin
      MessageDlg('Primero debe ingresar el usuario y la contraseña',mtError,[mbOk],0);
    end;
end;

procedure TformLogin.cancelarClick(Sender: TObject);
begin
  Application.Terminate;
end;

procedure TformLogin.claveKeyPress(Sender: TObject; var Key: Char);
begin
    if key = #13 then
    begin
      aceptar.Click;
    end;
end;

procedure TformLogin.cuentaKeyPress(Sender: TObject; var Key: Char);
begin
  if key = #13 then
    begin
      clave.SetFocus;
    end;
end;

procedure TformLogin.FormActivate(Sender: TObject);
begin
  cuenta.SetFocus;
end;

procedure TformLogin.olvidePassLinkClick(Sender: TObject; const Link: string;
  LinkType: TSysLinkType);
begin
  ShellExecute (0, 'open', PChar (Link), '', '', SW_SHOWNORMAL);
end;

end.
