unit Tablero_form;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, Vcl.ExtCtrls, Vcl.Buttons, Inifiles,
  idHTTP,System.JSON, REST.Client, REST.Types, REST.JSON, FireDAC.Stan.Intf,
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS,
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, Data.DB, FireDAC.Comp.DataSet,
  FireDAC.Comp.Client, Vcl.Grids, Vcl.DBGrids, System.Generics.Collections,
  REST.Response.Adapter, Data.Bind.Components, Data.Bind.ObjectScope,
  Vcl.ComCtrls, System.UITypes, ShellApi;

type
  Tform_Tablero = class(TForm)
    barraTitulo: TPanel;
    contenedor: TScrollBox;
    botonMenu: TSpeedButton;
    mensajes: TLabel;
    reloj: TTimer;
    RelojConsultarCambios: TTimer;
    relojParpadeo: TTimer;
    alertas: TFDMemTable;
    alertasid_cama: TIntegerField;
    panelLogin: TPanel;
    Label21: TLabel;
    usuarioActivo: TLabel;
    servicioNombre: TPanel;
    Bevel1: TBevel;
    botonLogin: TSpeedButton;
    RESTClientCamas: TRESTClient;
    RESTRequestCamas: TRESTRequest;
    RESTResponseCamas: TRESTResponse;
    DataSetAdapterCamas: TRESTResponseDataSetAdapter;
    camas: TFDMemTable;
    RESTClientCamas2: TRESTClient;
    RESTRequestCamas2: TRESTRequest;
    RESTResponseCamas2: TRESTResponse;
    DataSetAdapterCamas2: TRESTResponseDataSetAdapter;
    camas2: TFDMemTable;
    botonX: TSpeedButton;
    barra: TProgressBar;
    panelMenu: TPanel;
    menuSalir: TSpeedButton;
    menuInternacionesPendientes: TSpeedButton;
    Panel1: TPanel;
    Panel2: TPanel;
    Panel3: TPanel;
    Panel4: TPanel;
    menuPassword: TSpeedButton;
    SpeedButton2: TSpeedButton;
    menuActualizar: TSpeedButton;
    Panel5: TPanel;
    Panel6: TPanel;
    lb_version: TLabel;
    Panel7: TPanel;
    lb_versionFecha: TLabel;
    panelVersionMain: TPanel;
    lb_versionMain: TLabel;
    Panel8: TPanel;
    menuCambiarServicio: TSpeedButton;
    menuFiltrarCamasEstado: TSpeedButton;
    Panel9: TPanel;
    menuReservasQuirofano: TSpeedButton;
    Panel10: TPanel;
    menuEstadoInternación: TSpeedButton;
    Panel11: TPanel;
    permisosClient: TRESTClient;
    permisosRequest: TRESTRequest;
    permisosResponse: TRESTResponse;
    permisosDSA: TRESTResponseDataSetAdapter;
    permisos: TFDMemTable;
    permisosestado: TWideStringField;
    permisosmensaje: TWideStringField;
    menuPacientesAislados: TSpeedButton;
    Panel12: TPanel;
    camasid_cama: TWideStringField;
    camasid_markey: TWideStringField;
    camasid_orden_global: TWideStringField;
    camasid_habitacion: TWideStringField;
    camashabitacion: TWideStringField;
    camaspiso: TWideStringField;
    camascama: TWideStringField;
    camasid_estado: TWideStringField;
    camasestado: TWideStringField;
    camascolor: TWideStringField;
    camasnombre_color: TWideStringField;
    camashc: TWideStringField;
    camasnombre_paciente: TWideStringField;
    camasid_obra_social: TWideStringField;
    camasnombre_os: TWideStringField;
    camassigla: TWideStringField;
    camasid_plan_os: TWideStringField;
    camasnombre_plan_os: TWideStringField;
    camasnro_afiliado: TWideStringField;
    camasaislados: TWideStringField;
    camascama_en_aislamiento: TWideStringField;
    camascambioCamaPendiente: TWideStringField;
    camascelular: TWideStringField;
    camastelefono: TWideStringField;
    camassexo: TWideStringField;
    camasalta_probable: TWideStringField;
    camasid_tipo_alta_probable: TWideStringField;
    camastipo_alta_probable: TWideStringField;
    camasid_reserva: TWideStringField;
    camasfecha_reserva: TWideStringField;
    camasmotivo_reserva: TWideStringField;
    camasreservada_por: TWideStringField;
    camasreservada_por_nombre: TWideStringField;
    camasreservada_para_hc: TWideStringField;
    camasreservada_para_nombre: TWideStringField;
    camascantidad_alertas: TWideStringField;
    camasalta_medica: TWideStringField;
    camasprofesional_alta: TWideStringField;
    camastipo_alta_medica: TWideStringField;
    camasid_internacion: TWideStringField;
    camasId_Paciente: TWideStringField;
    camas2id_cama: TWideStringField;
    camas2id_markey: TWideStringField;
    camas2id_orden_global: TWideStringField;
    camas2id_habitacion: TWideStringField;
    camas2habitacion: TWideStringField;
    camas2piso: TWideStringField;
    camas2cama: TWideStringField;
    camas2id_estado: TWideStringField;
    camas2estado: TWideStringField;
    camas2color: TWideStringField;
    camas2nombre_color: TWideStringField;
    camas2hc: TWideStringField;
    camas2nombre_paciente: TWideStringField;
    camas2id_obra_social: TWideStringField;
    camas2nombre_os: TWideStringField;
    camas2sigla: TWideStringField;
    camas2id_plan_os: TWideStringField;
    camas2nombre_plan_os: TWideStringField;
    camas2nro_afiliado: TWideStringField;
    camas2aislados: TWideStringField;
    camas2cama_en_aislamiento: TWideStringField;
    camas2cambioCamaPendiente: TWideStringField;
    camas2celular: TWideStringField;
    camas2telefono: TWideStringField;
    camas2sexo: TWideStringField;
    camas2alta_probable: TWideStringField;
    camas2id_tipo_alta_probable: TWideStringField;
    camas2tipo_alta_probable: TWideStringField;
    camas2id_reserva: TWideStringField;
    camas2fecha_reserva: TWideStringField;
    camas2motivo_reserva: TWideStringField;
    camas2reservada_por: TWideStringField;
    camas2reservada_por_nombre: TWideStringField;
    camas2reservada_para_hc: TWideStringField;
    camas2reservada_para_nombre: TWideStringField;
    camas2cantidad_alertas: TWideStringField;
    camas2alta_medica: TWideStringField;
    camas2profesional_alta: TWideStringField;
    camas2tipo_alta_medica: TWideStringField;
    camas2id_internacion: TWideStringField;
    camas2Id_Paciente: TWideStringField;
    procedure FormCreate(Sender: TObject);
    procedure ActualizarNombreServicio;
    procedure FormActivate(Sender: TObject);
    procedure ActualizarCamas;
    procedure ConsultarCambios;
    procedure relojTimer(Sender: TObject);
    procedure RelojConsultarCambiosTimer(Sender: TObject);
    procedure blinking(id_cama:string);
    procedure relojParpadeoTimer(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure botonLoginClick(Sender: TObject);
    function ConvertirHexToColor(Color: String):TColor ;
    function QuitarHash(col: string):string ;
    procedure menuSalirClick(Sender: TObject);
    procedure botonMenuClick(Sender: TObject);
    procedure menuInternacionesPendientesClick(Sender: TObject);
    procedure menuPasswordClick(Sender: TObject);
    procedure SpeedButton2Click(Sender: TObject);
    procedure botonXClick(Sender: TObject);
    procedure menuActualizarClick(Sender: TObject);
    function  GetAppVersion:string;
    function fechaArchivo(archivo: string): string;
    procedure menuCambiarServicioClick(Sender: TObject);
    procedure configurarTablero;
    procedure ActualizarTodo;
    procedure menuFiltrarCamasEstadoClick(Sender: TObject);
    procedure menuReservasQuirofanoClick(Sender: TObject);
    procedure menuEstadoInternaciónClick(Sender: TObject);
    procedure menuPacientesAisladosClick(Sender: TObject);
  private
    { Private declarations }
    procedure clicPanel(sender:TObject);
    procedure CMMouseWheel(var Message: TCMMouseWheel); message CM_MOUSEWHEEL;
  public
    { Public declarations }
    url,tokenAcceso:string;
    servicio, col, alto,pad:integer;
    segundos, dias, pendientes:integer;
    archivo : TIniFile;
    anchoScrollVertical:integer;
    autologin, cod_usuario, usuario_biocom:integer;
    id_usuario_ticket:integer;
    urlApiInternacion, tokenInternacion:string;
    urlMarkey, APIKey:string;
    cuenta:string;
    filtroEstado:integer; // solo se mostrarán las camas que tengan este estado.

    panel:Tpanel;
    panelB:Tpanel;

    permitirAlta:integer; // indica si se permitirá al usuario hacer el alta sin que haya alta médica.
  end;

var
  form_Tablero: Tform_Tablero;

implementation

{$R *.dfm}

uses Alertas_form, login_form, DetalleCama_form,
  tc_InternacionesPendientes_form, cambiarClave_form, tc_CambiarServicio_form,
  tc_CamasEstados_form, tc_ReservasQuirofano_form, internacionEstado_form,
  PacientesAislados_form;



function Tform_Tablero.ConvertirHexToColor(Color: String):TColor ;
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



function Tform_Tablero.fechaArchivo(archivo: string): string;
var
     FHandle: integer;
     fechayhora: TDateTime;
begin
     FHandle := FileOpen(archivo, 0);
     try
      if FileAge(archivo, fechayhora) then
        Result := DatetimetoStr(fechayhora);
     finally
       FileClose(FHandle);
     end;
end;

function Tform_Tablero.QuitarHash(col: string):string ;
//  Si el primer caracter de la cadena es un '#' lo quita
begin
    if col[1] = '#' then
        col := StringReplace(col,'#','',[rfReplaceAll]);
    result := col;
end;

procedure Tform_Tablero.FormActivate(Sender: TObject);
begin
  ActualizarNombreServicio;
  reloj.Enabled := true; // luego de 1 segundo actualiza las camas.
end;

procedure Tform_Tablero.FormCreate(Sender: TObject);
var
  fullscreen : integer;
  cambiarServicio:integer;
begin
  archivo := TIniFile.Create('c:\tablerocamas\config.ini');
  url := archivo.ReadString('API','url','http://10.99.8.107/tablerocamas/public/api');
  tokenAcceso := archivo.ReadString('API','tokenAcceso','');

  autologin := archivo.ReadInteger('TABLERO','autologin',0);
  servicio := archivo.ReadInteger('TABLERO','servicio',2);

  fullscreen := archivo.ReadInteger('TABLERO','fullscreen',1);
  cambiarServicio := archivo.ReadInteger('TABLERO','cambiarServicios',0);

  urlApiInternacion := archivo.ReadString('API','urlApiInternacion','10.99.8.100:8090/Api/Internacion/');
  tokenInternacion := archivo.ReadString('API','tokenInternacion','');

  urlMarkey := archivo.ReadString('API','urlMarkey','https://clinicaadventista.markey.com.ar/APIMarkeyCAB');
  APIKey := archivo.ReadString('API','APIKey','d5e75bde-205b-4468-86ec-67e7160bad2e');

  permitirAlta := archivo.ReadInteger('TABLERO','alta',0); // indica si se puede dar el alta sin que haya alta medica.


  if fullscreen = 1 then
    begin
      BorderStyle := bsNone;
      WindowState := wsMaximized;
      anchoScrollVertical := 0;
    end
  else
    begin
      anchoScrollVertical := 8;
    end;

  if cambiarServicio = 1 then
    begin
      menuCambiarServicio.Enabled := true;
    end
  else
    begin
      menuCambiarServicio.Enabled := false;
    end;

  if autologin = 0 then
    begin
      botonLogin.Caption := 'Cerrar' + #13 + 'Sesión';
      barraTitulo.Height := 64;
      panelLogin.Visible := true;
      botonMenu.Visible := true;
    end
  else
    begin
      barraTitulo.Height := 40;
      panelLogin.Visible := false;
      botonMenu.Visible := false;
    end;

  segundos := archivo.ReadInteger('TABLERO','actualizar',30);

  dias := archivo.ReadInteger('TABLERO','dias',7);


  barra.Max := segundos;
  barra.Position := 0;

  if(servicio = 2) or (servicio = 3) or (servicio = 4) or (servicio = 9) or (servicio = 10) then
    menuInternacionesPendientes.Enabled := true
  else
    menuInternacionesPendientes.Enabled := false;

  if(servicio = 1)then
    menuFiltrarCamasEstado.Enabled := true
  else
    menuFiltrarCamasEstado.Enabled := false;

  if servicio = 7 then
    menuReservasQuirofano.Enabled := true
  else
    menuReservasQuirofano.Enabled := false;

  if servicio = 15 then  //Farmacia
    menuPacientesAislados.Enabled := false;


  filtroEstado := 0; // ver camas en cualquier estado.
end;

procedure Tform_Tablero.FormShow(Sender: TObject);
begin
  lb_version.Caption      := GetAppVersion;
  lb_versionMain.Caption  := GetAppVersion + '  -  ' + fechaArchivo(Application.ExeName);
  lb_versionFecha.Caption := fechaArchivo(Application.ExeName);

  if autologin = 0 then
    begin
      Application.CreateForm(TformLogin, formLogin);
      formLogin.lb_version.Caption := GetAppVersion + '  -  ' + fechaArchivo(Application.ExeName);
      formLogin.ShowModal;
    end
  else
    begin
      cod_usuario := 220; // codigo del usuario tablero.camas
    end;
end;

function Tform_Tablero.GetAppVersion: string;
var
  Size, Size2: DWord;
  Pt, Pt2: Pointer;
begin
  Size := GetFileVersionInfoSize(PChar (ParamStr (0)), Size2);
  if Size > 0 then
    begin
      GetMem (Pt, Size);
        try
          GetFileVersionInfo (PChar (ParamStr (0)), 0, Size, Pt);
          VerQueryValue (Pt, '\', Pt2, Size2);
          with TVSFixedFileInfo (Pt2^) do
            begin
              Result:= ' Versión: '+ IntToStr (HiWord (dwFileVersionMS));
            end;
        finally
          FreeMem (Pt);
        end;
    end;
end;

procedure Tform_Tablero.menuPacientesAisladosClick(Sender: TObject);
begin
  panelMenu.Visible := false;
  // verifico que el usuario tenga permisos para acceder a este módulo
  permisosClient.BaseURL           := url + '/aplicacion/permisosModulo';
  permisosRequest.Params.ParameterByName('TokenAcceso').Value  := tokenAcceso;
  permisosRequest.Params.ParameterByName('cod_modulo').Value  := '34';
  permisosRequest.Params.ParameterByName('cod_usuario').Value  := inttostr(cod_usuario);
  permisosRequest.Execute;

  if permisosResponse.StatusCode = 200 then
    begin
      if permisos.RecordCount > 0 then
        begin
          if permisosestado.AsInteger = 1 then
            begin
              Application.CreateForm(Tform_PacientesAislados, form_PacientesAislados);
              form_PacientesAislados.ShowModal;
            end
          else
            begin
              MessageDlg(permisosmensaje.AsString,mtError,[mbOK],0);
            end;
        end
      else
        begin
          MessageDlg(permisosmensaje.AsString,mtError,[mbOK],0);
        end;
    end
  else
    begin
      MessageDlg('La API respondió con es status code: ' + permisosResponse.StatusCode.ToString ,mtError,[mbOK],0);
    end;
end;

procedure Tform_Tablero.menuPasswordClick(Sender: TObject);
var
  url:string;
begin
  panelMenu.Visible := false;
//  Application.CreateForm(TcambiarClave, cambiarClave);
//  cambiarClave.cuenta := cuenta;
//  cambiarClave.cambio_obligatorio := 0;
//  cambiarClave.mensaje.Caption := 'Ingrese su nueva contraseña y confírmela.';
//  cambiarClave.ShowModal;

  url := 'https://clinicaadventista.markey.com.ar/Markey/Manage/ChangePassword';
  ShellExecute (0, 'open', PChar (url), '', '', SW_SHOWNORMAL);
end;

procedure Tform_Tablero.menuReservasQuirofanoClick(Sender: TObject);
begin
  panelMenu.Visible := false;
  Application.CreateForm(Tform_ReservasQuirofano, form_ReservasQuirofano);
  form_ReservasQuirofano.Showmodal;
end;

procedure Tform_Tablero.menuSalirClick(Sender: TObject);
begin
  Close;
end;

procedure Tform_Tablero.RelojConsultarCambiosTimer(Sender: TObject);
begin
  barra.Position := barra.Position  + 1;
  if barra.Position = segundos then
    begin
      ConsultarCambios;
      //barra.Position := 0;
    end;
end;

procedure Tform_Tablero.relojParpadeoTimer(Sender: TObject);
begin
  if alertas.RecordCount > 0 then
    begin
      alertas.First;
      repeat
        blinking(alertasid_cama.AsString);
        alertas.Next
      until (alertas.Eof);
    end;
end;

procedure Tform_Tablero.relojTimer(Sender: TObject);
begin
  ActualizarCamas;
  reloj.Enabled := false;
  RelojConsultarCambios.Enabled := true;
end;

procedure Tform_Tablero.SpeedButton2Click(Sender: TObject);
begin
  ConsultarCambios;
end;

procedure Tform_Tablero.menuActualizarClick(Sender: TObject);
begin
  panelMenu.Visible := false;
  ConsultarCambios;
end;

procedure Tform_Tablero.menuCambiarServicioClick(Sender: TObject);
begin
  panelMenu.Visible := false;
  Application.CreateForm(Tform_tc_CambiarServicio, form_tc_CambiarServicio);
  form_tc_CambiarServicio.Showmodal;
end;

procedure Tform_Tablero.menuEstadoInternaciónClick(Sender: TObject);
begin
  panelMenu.Visible := false;
  // verifico que el usuario tenga permisos para acceder a este módulo
  permisosClient.BaseURL           := url + '/aplicacion/permisosModulo';
  permisosRequest.Params.ParameterByName('TokenAcceso').Value  := tokenAcceso;
  permisosRequest.Params.ParameterByName('cod_modulo').Value  := '33';
  permisosRequest.Params.ParameterByName('cod_usuario').Value  := inttostr(cod_usuario);
  permisosRequest.Execute;

  if permisosResponse.StatusCode = 200 then
    begin
      if permisos.RecordCount > 0 then
        begin
          if permisosestado.AsInteger = 1 then
            begin
              Application.CreateForm(Tform_internacionEstado, form_internacionEstado);
              form_internacionEstado.ShowModal;
            end
          else
            begin
              MessageDlg(permisosmensaje.AsString,mtError,[mbOK],0);
            end;
        end
      else
        begin
          MessageDlg(permisosmensaje.AsString,mtError,[mbOK],0);
        end;
    end
  else
    begin
      MessageDlg('La API respondió con es status code: ' + permisosResponse.StatusCode.ToString ,mtError,[mbOK],0);
    end;
end;

procedure Tform_Tablero.menuFiltrarCamasEstadoClick(Sender: TObject);
begin
  panelMenu.Visible := false;
  Application.CreateForm(Tform_tc_CamasEstados, form_tc_CamasEstados);
  form_tc_CamasEstados.ShowModal;
end;

procedure Tform_Tablero.menuInternacionesPendientesClick(Sender: TObject);
begin
  panelMenu.Visible := false;
  Application.CreateForm(Tform_tc_InternacionesPendientes, form_tc_InternacionesPendientes);
  form_tc_InternacionesPendientes.ShowModal;
end;

procedure Tform_Tablero.botonLoginClick(Sender: TObject);
begin
  Application.CreateForm(TformLogin, formLogin);
  formLogin.lb_version.Caption := GetAppVersion + '  -  ' + fechaArchivo(Application.ExeName);
  formLogin.ShowModal;
end;

procedure Tform_Tablero.botonMenuClick(Sender: TObject);
begin
  if panelMenu.Visible then
    panelMenu.Visible := false
  else
    panelMenu.Visible := true;

  //ActualizarCamas;
end;

procedure Tform_Tablero.botonXClick(Sender: TObject);
begin
  Close;
end;

procedure Tform_Tablero.ActualizarNombreServicio;
var
  http: TidHTTP;
  respuesta_json:string;
  JSonObject:TJSonObject;
  JSonValue:TJSonValue;
  arreglo:TJSONArray;
  i:integer;
begin
  http := TidHTTP.Create();
  try
    http.Request.CustomHeaders.Values['TokenAcceso'] := tokenAcceso;
    http.Request.Accept := 'application/json, text/javascript, */*; q=0.01';
    http.Request.ContentType := 'application/json';
    http.Request.CharSet:='utf-8';
    try
      respuesta_json := http.Get(url +'/servicios/servicio?idservicio='+inttostr(servicio));
    except
      on E: Exception do
        begin
          mensajes.Visible := true;
          mensajes.Caption := 'No se puedo conectar a la api';
        end;
    end;

    if http.ResponseCode = 200 then
      begin
        mensajes.Visible := false;
        JSonObject  := TJSonObject.Create;
        JsonValue   := JSonObject.ParseJSONValue(respuesta_json);
        if (JSONValue is TJSONArray) then
          begin
            arreglo := JSONValue as TJSONArray;
            for i := 0 to arreglo.Count - 1 do
              begin
                servicioNombre.Caption := ((JSONValue as TJSONArray).Items[i] as TJSonObject).Get('nombreServicio').JSONValue.Value;
              end;
          end;
        JSonObject.Free;
      end
    else
      begin
        if http.ResponseCode = 404 then
          begin
            mensajes.Visible := true;
            mensajes.Caption := 'ERROR 404: Recurso no encontrado.';
          end;
      end;

  finally
    http.Free;
  end;
end;


procedure Tform_Tablero.ActualizarTodo;
begin
  ActualizarNombreServicio;
  ActualizarCamas;
  reloj.Enabled := false;
  RelojConsultarCambios.Enabled := true;
end;

{***************
ACTUALIZAR CAMAS
***************}

procedure Tform_Tablero.ActualizarCamas;
var
  nLin, nCol, nPosX, nPosY, nRegistros, nColumnas,totalLineas:integer;
  anchoContenedor:integer;
begin
  col             := archivo.ReadInteger('TABLERO','columnas',4);
  alto            := archivo.ReadInteger('TABLERO','altura',100);
  if alto < 145 then
    alto := 145;

  pad             := archivo.ReadInteger('TABLERO','padding',5);
  //parametro que indica que solo se mostraran las camas que tengan una tarea pendiente
  pendientes      := archivo.ReadInteger('TABLERO','versolotareaspendientes',0);
  anchoContenedor := contenedor.Width - anchoScrollVertical;

  contenedor.DestroyComponents; // borro todos los componenetes que hay en el Scrollbox

  try
    RESTClientCamas.BaseURL           := url + '/internacion/verTablero_v4';
    RESTRequestCamas.Params[0].Value  := tokenAcceso;
    RESTRequestCamas.Params[1].Value  := inttostr(servicio);
    RESTRequestCamas.Params[2].Value  := inttostr(cod_usuario);
    RESTRequestCamas.Params[3].Value  := inttostr(dias);
    RESTRequestCamas.Params[4].Value  := inttostr(pendientes);
    RESTRequestCamas.Params[5].Value  := inttostr(filtroEstado);
    RESTRequestCamas.Execute;

    if RESTResponseCamas.StatusCode = 200 then
      begin
        mensajes.Visible := false;
        if camas.RecordCount > 0 then
          begin
            nRegistros := camas.RecordCount;
            nPosX := 0;
            nPosY := 0;
            nColumnas := col;

            if(nRegistros mod nColumnas) = 0 then
              totalLineas := (nRegistros div nColumnas)
            else
              totalLineas := (nRegistros div nColumnas) + 1;

            camas.First;
            nLin := 1;
            repeat
              nCol := 1;
              repeat
                // creo el panel borde
                panel := Tpanel.Create(contenedor);
                panel.Parent := contenedor;
                panel.Left := nPosX + 1;
                panel.Top:= nPosY + 1;
                panel.Width := (anchoContenedor div nColumnas)-1;
                panel.Height := alto;
                panel.Name := 'panel'+ camasid_cama.AsString;
                panel.ShowCaption := false;
                panel.BevelOuter := bvNone;
                panel.Padding.Top := pad;
                panel.Padding.Bottom := pad;
                panel.Padding.Left := pad;
                panel.Padding.Right := pad;

                // creo el panelInterior
                panelB := Tpanel.Create(panel);
                panelB.Parent := panel;
                panelB.Left :=0;
                panelB.Top:= 0;
                panelB.Name := 'panelB'+ camasid_cama.AsString;
                panelB.Width := 1;
                panelB.Height := 1;
                panelB.Align := alClient;
                panelB.ShowCaption := false;
                panelB.ParentBackground := False;
                panelB.Color := clWhite;
                panelB.OnClick := clicPanel;

                // etiqueta de color
                with Tpanel.Create(panelB) do
                  begin
                    Parent := panelB;
                    Top :=1;
                    Left := 1;
                    Width := 15;
                    Align := alLeft;
                    Name := 'etiqueta'+ camasid_cama.AsString;
                    Caption := '';
                    ParentBackground := False;
                    Color := ConvertirHexToColor(camascolor.AsString);
                    BevelOuter := bvNone;
                  end;


                // Número de cama
                with Tlabel.Create(panelB) do
                  begin
                    Top :=3;
                    Left := 20;
                    Name := 'cama'+ camasid_cama.AsString;
                    Caption := camascama.AsString;
                    Parent := panelB;
                    Font.Size := 24;
                    Font.Style := [fsBold];
                  end;

                // Línea principal
                with Tlabel.Create(panelB) do
                  begin
                    Top :=48;
                    Left := 20;
                    Name := 'linea_principal'+ camasid_cama.AsString;
                    case camasid_estado.AsInteger of
                      // Disponible
                      1: begin
                        Caption := camasestado.AsString;
                      end;
                      // Ocupada
                      2: begin
                        Caption := camasnombre_paciente.AsString;

                      end;
                      // Reparación
                      3: begin
                        Caption := camasestado.AsString;
                      end;
                      // Limpieza
                      4: begin
                        Caption := camasestado.AsString;
                      end;
                      // Deshabilitada
                      5: begin
                        Caption := camasestado.AsString;
                      end;
                      // Reservada
                      6: begin
                            if camasreservada_para_nombre.AsString <> '' then
                              Caption := camasreservada_para_nombre.AsString
                            else
                              Caption := camasestado.AsString;
                      end;
                    end;


                    Parent := panelB;
                    Font.Size := 10;
                    Font.Style := [fsBold];
                  end;

                // Linea_secundaria - HC
                with Tlabel.Create(panelB) do
                  begin
                    Top :=70;
                    Left := 20;
                    Name := 'linea_secundaria' + camasid_cama.AsString;
                    case camasid_estado.AsInteger of
                      // Disponible
                      1: begin
                        Caption := '';
                      end;
                      // Ocupada
                      2: begin
                        Caption := 'HC: ' + camashc.AsString;

                      end;
                      // Reparación
                      3: begin
                        Caption := '';
                      end;
                      // Limpieza
                      4: begin
                        Caption := '';
                      end;
                      // Deshabilitada
                      5: begin
                        Caption := '';
                      end;
                      // Reservada
                      6: begin
                        if camasreservada_para_hc.AsString <> '0' then
                          Caption := 'HC: ' + camasreservada_para_hc.AsString
                        else
                          Caption := '';
                      end;
                    end;


                    Parent := panelB;
                    Font.Size := 10;
                  end;

                // Paciente o cama aislada (la cama puede estar aislada aunque esté vacia porque el paciente que la ocupó estaba aislado y aún no fue limpiada.
                with Tlabel.Create(panelB) do
                  begin
                    Top :=90;
                    Left := 20;
                    Name := 'aislado' + camasid_cama.AsString;
                    if (camasaislados.AsInteger = 1) or (camascama_en_aislamiento.AsInteger = 1) then
                      Caption := 'Precaución: AISLAMIENTO'
                    else
                      Caption := '';
                    Parent := panelB;
                    Font.Size := 10;
                    Font.Style := [fsBold];
                    Font.Color := clRed;
                  end;

                // Alta del paciente
                with Tlabel.Create(panelB) do
                  begin
                    Top :=110;
                    Left := 20;
                    Name := 'altaMedica' + camasid_cama.AsString;
                    if camasid_estado.AsInteger = 2 then
                      begin
                        if camasalta_medica.AsString <> '' then
                          Caption := 'Alta médica: ' + camasalta_medica.AsString
                        else
                          begin
                            if camasalta_probable.AsString <> '' then
                              Caption := 'Alta probable: ' + camasalta_probable.AsString
                            else
                              Caption := '';
                          end;
                      end
                    else
                      begin
                        Caption := '';
                      end;
                    Parent := panelB;
                    Font.Size := 10;
                    Font.Style := [fsBold];
                    Font.Color := clBlue;
                  end;

                nPosX := nPosX + panel.Width;
                nCol := nCol +1;

                camas.Next;
              until((nCol > nColumnas) or (camas.Eof));
              nLin := nLin + 1;
              nPosX := 0;
              nPosY := nPosY + alto;
            until(nLin > totalLineas);
          end
        else
          begin
            mensajes.Visible := true;
            mensajes.Caption := 'No se han definido camas para ser monitoreadas por este servicio.';
          end;
      end
    else
      begin
        if RESTResponseCamas.StatusCode = 404 then
          begin
            mensajes.Visible := true;
            mensajes.Caption := 'ERROR 404: Recurso no encontrado.';
          end;
      end;
  except
    on E: Exception do
      begin
        mensajes.Visible := true;
        mensajes.Caption := 'No se puedo conectar a la api';
      end;
    end;
end;


{***************
CONSULTAR CAMBIOS
***************}

procedure Tform_Tablero.ConsultarCambios;
var
  cambios:integer;
begin
  barra.Position := 0;
  try
    RESTClientCamas2.BaseURL := url + '/internacion/verTablero_v4';
    RESTRequestCamas2.Params[0].Value := tokenAcceso;
    RESTRequestCamas2.Params[1].Value := inttostr(servicio);
    RESTRequestCamas2.Params[2].Value := inttostr(cod_usuario);
    RESTRequestCamas2.Params[3].Value := inttostr(dias);
    RESTRequestCamas2.Params[4].Value := inttostr(pendientes);
    RESTRequestCamas2.Params[5].Value := inttostr(filtroEstado);
    RESTRequestCamas2.Execute;

    if RESTResponseCamas2.StatusCode = 200 then
      begin
        mensajes.Visible := false;
        if camas2.RecordCount = camas.RecordCount then
          begin
            // cantidad de camas no cambió
            // verifico si cambió algún dato de la cama, para actualizarlo.
            camas2.First;
            camas.First;
            cambios := 0;

            // guardaré en la tabla alertas, el id de las camas que tienen alertas para luego ejecutar  la alerta.
            alertas.Close;
            alertas.Open;

            repeat
              // apago cualquier alerta que haya quedado en rojo
              with contenedor do
                begin
                  with (FindComponent('panel'+ camas2id_cama.AsString) as TPanel) do
                    begin
                      (FindComponent('panelB'+ camas2id_cama.AsString) as TPanel).ParentBackground := false;
                      (FindComponent('panelB'+ camas2id_cama.AsString) as TPanel).Color := clWhite;
                    end;
                end;

              // si hay alertas para esta cama, agrego en la tabla alertas el id de la cama.
              if camas2cantidad_alertas.AsInteger > 0 then
                begin
                  alertas.Append;
                  alertas.Fields[0].AsInteger := camas2id_cama.AsInteger;
                  alertas.Post;
                end;

              // id_cama
              if camasid_cama.AsInteger <> camas2id_cama.AsInteger then
                begin
                  cambios := cambios + 1;
                end
              else
                begin
                  // actualizo la cama con la nueva información, aunque no haya cambiado.
                  with contenedor do
                    begin
                      with (FindComponent('panel'+ camas2id_cama.AsString) as TPanel) do
                        begin
                          with (FindComponent('panelB'+ camas2id_cama.AsString) as TPanel) do
                            begin
                              if servicio = 1 then
                                begin
                                  ParentBackground := False;
                                  if camas2cambioCamaPendiente.AsInteger = 1 then
                                    Color := $00FFA4D1
                                  else
                                    Color := clWhite;
                                end;
                             // nro de cama
                             (FindComponent('cama'+ camas2id_cama.AsString) as TLabel).Caption := camas2cama.AsString;

                             // linea principal
                             case camas2id_estado.AsInteger of
                                1: begin
                                  (FindComponent('linea_principal'+ camas2id_cama.AsString) as TLabel).Caption := camas2estado.AsString;
                                end;
                                2:begin
                                  (FindComponent('linea_principal'+ camas2id_cama.AsString) as TLabel).Caption := camas2nombre_paciente.AsString;
                                end;
                                3:begin
                                  (FindComponent('linea_principal'+ camas2id_cama.AsString) as TLabel).Caption := camas2estado.AsString;
                                end;
                                4:begin
                                  (FindComponent('linea_principal'+ camas2id_cama.AsString) as TLabel).Caption := camas2estado.AsString;
                                end;
                                5:begin
                                  (FindComponent('linea_principal'+ camas2id_cama.AsString) as TLabel).Caption := camas2estado.AsString;
                                end;
                                6:begin
                                  if(camas2reservada_para_nombre.AsString <> '')then
                                    (FindComponent('linea_principal'+ camas2id_cama.AsString) as TLabel).Caption := camas2reservada_para_nombre.AsString
                                  else
                                    (FindComponent('linea_principal'+ camas2id_cama.AsString) as TLabel).Caption := '';
                                end;
                             end;



                             // linea secundaria
                             case camas2id_estado.AsInteger of
                                1: begin
                                  (FindComponent('linea_secundaria'+ camas2id_cama.AsString) as TLabel).Caption := '';
                                end;
                                2:begin
                                  (FindComponent('linea_secundaria'+ camas2id_cama.AsString) as TLabel).Caption := 'HC: ' + camas2hc.AsString;
                                end;
                                3:begin
                                  (FindComponent('linea_secundaria'+ camas2id_cama.AsString) as TLabel).Caption := '';
                                end;
                                4:begin
                                  (FindComponent('linea_secundaria'+ camas2id_cama.AsString) as TLabel).Caption := '';
                                end;
                                5:begin
                                  (FindComponent('linea_secundaria'+ camas2id_cama.AsString) as TLabel).Caption := '';
                                end;
                                6:begin
                                  if camas2reservada_para_hc.AsString <> '0' then
                                    (FindComponent('linea_secundaria'+ camas2id_cama.AsString) as TLabel).Caption := 'HC: ' + camas2reservada_para_hc.AsString
                                  else
                                    (FindComponent('linea_secundaria'+ camas2id_cama.AsString) as TLabel).Caption := '';
                                end;
                             end;


                             // etiqueta de estado
                             with (FindComponent('etiqueta'+ camas2id_cama.AsString) as TPanel) do
                              begin
                                Color := ConvertirHexToColor(camas2color.AsString);
                              end;

                             // aislamiento.
                             if (camas2aislados.AsInteger = 1) or (camas2cama_en_aislamiento.AsInteger = 1) then
                                (FindComponent('aislado'+ camas2id_cama.AsString) as TLabel).Caption :=  'Precaución: AISLAMIENTO'
                             else
                                (FindComponent('aislado'+ camas2id_cama.AsString) as TLabel).Caption := '';

                             // alta Medica
                             if camas2id_estado.AsInteger = 2 then
                              begin
                                if camas2alta_medica.AsString <> '' then
                                  (FindComponent('altaMedica'+ camas2id_cama.AsString) as TLabel).Caption := 'Alta médica: ' + camas2alta_medica.AsString
                                else
                                  begin
                                    if camas2alta_probable.AsString <> '' then
                                      (FindComponent('altaMedica'+ camas2id_cama.AsString) as TLabel).Caption :=  'Alta probable: ' + camas2alta_probable.AsString
                                    else
                                      (FindComponent('altaMedica'+ camas2id_cama.AsString) as TLabel).Caption :=  '';
                                    end;
                              end
                             else
                              begin
                                (FindComponent('altaMedica'+ camas2id_cama.AsString) as TLabel).Caption :=  '';
                              end;

                            end;
                        end;
                    end;
                end;

              camas2.Next;
              camas.Next;
            until (camas2.Eof);

            if cambios > 0 then
              begin
                ActualizarCamas;
              end;

            // actualizo la tabla camas para que tenga la misma información que camas2
            camas2.First;
            camas.Close;
            camas.Open;
            repeat
              with camas do
                begin
                  Append;
                  Fields[0].AsInteger := camas2id_cama.AsInteger;
                  Fields[1].AsInteger := camas2id_markey.asInteger;
                  Fields[2].AsInteger := camas2id_orden_global.AsInteger;
                  Fields[3].AsInteger := camas2id_habitacion.AsInteger;
                  Fields[4].AsString  := camas2habitacion.AsString;
                  Fields[5].AsInteger := camas2piso.AsInteger;
                  Fields[6].AsString  := camas2cama.AsString;
                  Fields[7].AsInteger := camas2id_estado.AsInteger;
                  Fields[8].AsString  := camas2estado.AsString;
                  Fields[9].AsString  := camas2color.AsString;
                  Fields[10].AsString := camas2nombre_color.AsString;
                  Fields[11].AsInteger := camas2hc.AsInteger;
                  Fields[12].AsString := camas2nombre_paciente.AsString;
                  Fields[13].AsInteger := camas2id_obra_social.AsInteger;
                  Fields[14].AsString := camas2nombre_os.AsString;
                  Fields[15].AsString := camas2sigla.AsString;
                  Fields[16].AsInteger := camas2id_plan_os.AsInteger;
                  Fields[17].AsString := camas2nombre_plan_os.AsString;
                  Fields[18].AsString := camas2nro_afiliado.AsString;
                  Fields[19].AsInteger := camas2aislados.AsInteger;
                  Fields[20].AsInteger := camas2cama_en_aislamiento.AsInteger;
                  Fields[21].AsInteger := camas2cambioCamaPendiente.AsInteger;
                  Fields[22].AsString := camas2celular.AsString;
                  Fields[23].AsString := camas2telefono.AsString;
                  Fields[24].AsInteger := camas2sexo.AsInteger;
                  Fields[25].AsString := camas2alta_probable.AsString;
                  Fields[26].AsInteger := camas2id_tipo_alta_probable.AsInteger;
                  Fields[27].AsString := camas2tipo_alta_probable.AsString;
                  Fields[28].AsInteger := camas2id_reserva.AsInteger;
                  Fields[29].AsString := camas2fecha_reserva.AsString;
                  Fields[30].AsString := camas2motivo_reserva.AsString;
                  Fields[31].AsString := camas2reservada_por.AsString;
                  Fields[32].AsString := camas2reservada_por_nombre.AsString;
                  Fields[33].AsInteger := camas2reservada_para_hc.AsInteger;
                  Fields[34].AsString := camas2reservada_para_nombre.AsString;
                  Fields[35].AsInteger := camas2cantidad_alertas.AsInteger;
                  Fields[36].AsString := camas2alta_medica.AsString;
                  Fields[37].AsString := camas2profesional_alta.AsString;
                  Fields[38].AsString := camas2tipo_alta_medica.AsString;
                  Post;
                end;
              camas2.Next;
            until (camas2.Eof);


            // ejecuto las alertas.
            // si hay alertas (tabla alertas) ejecuto el timer que las mostrará
            if alertas.RecordCount > 0 then
              relojParpadeo.Enabled := true
            else
              relojParpadeo.Enabled := false;
          end
        else
          begin
            // la cantidad de camas no es la misma.
            ActualizarCamas;
          end;
      end
    else
      begin
        if RESTResponseCamas2.StatusCode = 404 then
          begin
            mensajes.Visible := true;
            mensajes.Caption := 'ERROR 404: Recurso no encontrado.';
          end;
      end;
  except
    on E:Exception do
      begin
        mensajes.Visible := true;
        mensajes.Caption := 'No se puede conectar a la api';
      end;
  end;
end;

procedure Tform_Tablero.blinking(id_cama: string);
var
  e:boolean;
begin
  with contenedor do
    begin
      with (FindComponent('panel'+id_cama) as TPanel) do
        begin
          (FindComponent('panelB'+id_cama) as TPanel).ParentBackground := false;
          e := camas2.Locate('id_cama',id_cama,[]);
          if servicio = 1 then
            begin
              if camas2cambioCamaPendiente.AsInteger = 1 then
                begin
                  if (FindComponent('panelB'+id_cama) as TPanel).Color = clRed then
                    (FindComponent('panelB'+id_cama) as TPanel).Color := $00FFA4D1
                  else
                    (FindComponent('panelB'+id_cama) as TPanel).Color := clRed;
                end
              else
                begin
                  if (FindComponent('panelB'+id_cama) as TPanel).Color = clWhite then
                    (FindComponent('panelB'+id_cama) as TPanel).Color := clRed
                  else
                    (FindComponent('panelB'+id_cama) as TPanel).Color := clWhite;
                end;
            end
          else
            begin
              if (FindComponent('panelB'+id_cama) as TPanel).Color = clWhite then
                (FindComponent('panelB'+id_cama) as TPanel).Color := clRed
              else
                (FindComponent('panelB'+id_cama) as TPanel).Color := clWhite;
            end;
        end;
    end;
end;

procedure Tform_Tablero.clicPanel(sender: TObject);
var
  id_cama:integer;
begin
  if autologin = 0 then
    begin
      RelojConsultarCambios.Enabled := false;
      id_cama := strtoint(copy((sender as TPanel).Name,7, length((sender as TPanel).Name) -6));
      Application.CreateForm(Tform_DetalleCama, form_DetalleCama);
      form_DetalleCama.id_cama := id_cama;
      form_DetalleCama.Showmodal;
      RelojConsultarCambios.Enabled := true;
    end
  else
    begin
      MessageDlg('En modo Autologin, esta funcionalidad no está permitida',mtError,[mbOk],0);
    end;
end;

procedure Tform_Tablero.CMMouseWheel(var Message: TCMMouseWheel);
begin
  contenedor.VertScrollBar.Position := contenedor.VertScrollBar.Position - (message.wheelDelta div 2);
  contenedor.Refresh;
end;



procedure Tform_Tablero.configurarTablero;
var
  fullscreen : integer;
  cambiarServicio:integer;
begin
  archivo := TIniFile.Create('c:\tablerocamas\config.ini');
  url := archivo.ReadString('API','url','http://10.99.8.107/tablerocamas/public/api');
  tokenAcceso := archivo.ReadString('API','tokenAcceso','');

  autologin := archivo.ReadInteger('TABLERO','autologin',0);
  servicio := archivo.ReadInteger('TABLERO','servicio',2);

  fullscreen := archivo.ReadInteger('TABLERO','fullscreen',1);
  cambiarServicio := archivo.ReadInteger('TABLERO','cambiarServicios',0);

  urlApiInternacion := archivo.ReadString('API','urlApiInternacion','10.99.8.100:8090/Api/Internacion/');
  tokenInternacion := archivo.ReadString('API','tokenInternacion','');

  if fullscreen = 1 then
    begin
      BorderStyle := bsNone;
      WindowState := wsMaximized;
      anchoScrollVertical := 0;
    end
  else
    begin
      anchoScrollVertical := 8;
    end;

  if cambiarServicio = 1 then
    begin
      menuCambiarServicio.Enabled := true;
    end
  else
    begin
      menuCambiarServicio.Enabled := false;
    end;

  if autologin = 0 then
    begin
      botonLogin.Caption := 'Cerrar' + #13 + 'Sesión';
      barraTitulo.Height := 64;
      panelLogin.Visible := true;
      botonMenu.Visible := true;
    end
  else
    begin
      barraTitulo.Height := 40;
      panelLogin.Visible := false;
      botonMenu.Visible := false;
    end;

  segundos := archivo.ReadInteger('TABLERO','actualizar',30);

  dias := archivo.ReadInteger('TABLERO','dias',7);


  barra.Max := segundos;
  barra.Position := 0;

  if(servicio = 2) or (servicio = 3) or (servicio = 4) or (servicio = 9) or (servicio = 10) then
    menuInternacionesPendientes.Enabled := true
  else
    menuInternacionesPendientes.Enabled := false;

  if(servicio = 1)then
    menuFiltrarCamasEstado.Enabled := true
  else
    menuFiltrarCamasEstado.Enabled := false;

  if(servicio = 7)then
    menuReservasQuirofano.Enabled := true
  else
    menuReservasQuirofano.Enabled := false;
end;

end.
