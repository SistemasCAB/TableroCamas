unit TareaDetalle_form;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, Vcl.Buttons, Vcl.ExtCtrls, System.Math,
  REST.Types, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  Data.DB, FireDAC.Comp.DataSet, FireDAC.Comp.Client, REST.Response.Adapter,
  REST.Client, Data.Bind.Components, Data.Bind.ObjectScope, System.UITypes;

type
  Tform_TareaDetalle = class(TForm)
    contenedor: TScrollBox;
    Panel1: TPanel;
    nro_ticket: TLabel;
    Label2: TLabel;
    nombre_depto: TLabel;
    Label1: TLabel;
    fecha_creacion: TLabel;
    Label4: TLabel;
    nom_depto_origen: TLabel;
    Label5: TLabel;
    prioridad: TLabel;
    Label6: TLabel;
    creado_por: TLabel;
    Label8: TLabel;
    estado: TLabel;
    panelSeguimiento: TPanel;
    Bevel1: TBevel;
    TicketClient: TRESTClient;
    TicketRequest: TRESTRequest;
    TicketResponse: TRESTResponse;
    TicketDataSetAdapter: TRESTResponseDataSetAdapter;
    tickets: TFDMemTable;
    DetalleClient: TRESTClient;
    DetalleRequest: TRESTRequest;
    DetalleResponse: TRESTResponse;
    DetalleDataSetAdapter: TRESTResponseDataSetAdapter;
    detalle: TFDMemTable;
    ticketsid_ticket: TWideStringField;
    ticketsfecha: TWideStringField;
    ticketsid_depto_destino: TWideStringField;
    ticketsnom_depto_destino: TWideStringField;
    ticketscreado_por: TWideStringField;
    ticketsnom_creado_por: TWideStringField;
    ticketsid_depto_origen: TWideStringField;
    ticketsnom_depto_origen: TWideStringField;
    ticketstitulo: TWideStringField;
    ticketsid_estado: TWideStringField;
    ticketsestado: TWideStringField;
    ticketsid_prioridad: TWideStringField;
    ticketsprioridad: TWideStringField;
    ticketsasignado_a: TWideStringField;
    ticketsnom_asignado_a: TWideStringField;
    ticketscerrado_el: TWideStringField;
    ticketsabierto: TWideStringField;
    ticketsresuelto: TWideStringField;
    detalleid_detalle: TWideStringField;
    detalleid_ticket: TWideStringField;
    detalleid_usuario: TWideStringField;
    detallefecha: TWideStringField;
    detalledetalle: TWideStringField;
    detallerechazo: TWideStringField;
    detallenom_usuario: TWideStringField;
    Panel3: TPanel;
    SeguimientoClient: TRESTClient;
    SeguimientoRequest: TRESTRequest;
    SeguimientoResponse: TRESTResponse;
    SeguimientoDataSetAdapter: TRESTResponseDataSetAdapter;
    seguimiento: TFDMemTable;
    seguimientoestado: TWideStringField;
    seguimientomensaje: TWideStringField;
    seguimientoid_ticket: TWideStringField;
    Panel2: TPanel;
    botonCerrarTicket: TBitBtn;
    botonSalir: TBitBtn;
    estados: TRadioGroup;
    panelEstados: TPanel;
    Panel5: TPanel;
    Panel6: TPanel;
    botonSeguimiento: TBitBtn;
    nuevoSeguimiento: TMemo;
    men: TMemo;
    CerrarClient: TRESTClient;
    CerrarRequest: TRESTRequest;
    CerrarResponse: TRESTResponse;
    CerrarDataSetAdapter: TRESTResponseDataSetAdapter;
    cerrar: TFDMemTable;
    cerrarestado: TWideStringField;
    cerrarmensaje: TWideStringField;
    cerrarid_ticket: TWideStringField;
    procedure FormCreate(Sender: TObject);
    procedure botonSalirClick(Sender: TObject);
    procedure actualizar;
    procedure actualizarDetalle;
    procedure FormActivate(Sender: TObject);
    procedure botonSeguimientoClick(Sender: TObject);
    procedure botonCerrarTicketClick(Sender: TObject);
  private
    { Private declarations }
    procedure CMMouseWheel(var Message: TCMMouseWheel); message CM_MOUSEWHEEL;
  public
    { Public declarations }
    id_ticket:integer;
    nuevo_estado:integer;
  end;

var
  form_TareaDetalle: Tform_TareaDetalle;

implementation

{$R *.dfm}

uses Tablero_form, DetalleCama_form, TareasMantenimiento_form;

procedure Tform_TareaDetalle.actualizar;
begin
  // actualiza el ticket
  try
    TicketClient.BaseURL := form_Tablero.url + '/tickets/verUno';
    TicketRequest.Params.ParameterByName('TokenAcceso').Value := form_Tablero.tokenAcceso;
    TicketRequest.Params.ParameterByName('id_ticket').Value := inttostr(id_ticket);
    TicketRequest.Execute;

    if TicketResponse.StatusCode = 200 then
      begin
        nro_ticket.Caption := 'Ticket Nº ' + ticketsid_ticket.AsString + ' - ' + ticketstitulo.AsString;
        nombre_depto.Caption := ticketsnom_depto_destino.AsString;
        nom_depto_origen.Caption := ticketsnom_depto_origen.AsString;
        creado_por.Caption := ticketsnom_creado_por.AsString;
        fecha_creacion.Caption := ticketsfecha.AsString;
        prioridad.Caption := ticketsprioridad.AsString;
        estado.Caption := ticketsestado.AsString;

        if ticketsid_estado.AsInteger = 10 then   // si el ticket está cerrado
          begin
            panelSeguimiento.Visible := false;
            botonCerrarTicket.Visible := false;
          end
        else
          begin
            panelSeguimiento.Visible := true;
            botonCerrarTicket.Visible := true;
            if(form_Tablero.servicio = 5) then // si es mantenimiento
              begin
                panelEstados.Visible := true;
                case estados.ItemIndex of
                  0: nuevo_estado := 2; // en proceso
                  1: nuevo_estado := 3; // esperando respuesta del usuario
                  2: nuevo_estado := 4; // resuelto
                end;
              end
            else
              begin // no es mantenimiento.
                panelEstados.Visible := false;
                if ticketsid_estado.AsInteger = 4 then // si el ticket está resuelto
                  begin
                    botonSeguimiento.Caption := 'Rechazar' + #13 + 'Solución';
                    nuevo_estado := 11; // estado = solución rechazada
                  end
                else
                  begin
                    botonSeguimiento.Caption := 'Enviar' + #13 + 'Seguimiento';
                    nuevo_estado := 99; // 99 = no cambiar el estado del ticket.
                  end;
              end;
          end;

        // busco el detalle del ticket.
        actualizarDetalle;

        nuevoSeguimiento.Clear;
      end
    else
      begin
        showmessage('Error - Status code= ' + inttostr(TicketResponse.StatusCode));
      end;

  except
    on E:Exception do
      begin
        MessageDlg('No se puede conectar a la api',mtError,[mbOk],0);
      end;
  end;

end;

procedure Tform_TareaDetalle.actualizarDetalle;
var
  titDetalle :TLabel;
  panel, panel2: TPanel;
  texto: TLabel;
begin
  contenedor.DestroyComponents; // borro todos los componenetes que hay en el Scrollbox

  DetalleClient.BaseURL := form_Tablero.url + '/tickets/verdetalle';
  DetalleRequest.Params.ParameterByName('TokenAcceso').Value := form_Tablero.tokenAcceso;
  DetalleRequest.Params.ParameterByName('id_ticket').Value := inttostr(id_ticket);
  DetalleRequest.Execute;
  if DetalleResponse.StatusCode = 200 then
    begin
      if detalle.RecordCount > 0 then

      detalle.Last;
      repeat
        // panel separador
        panel2 := TPanel.Create(contenedor);
        panel2.Parent := contenedor;
        panel2.Align := alTop;
        panel2.Name := 'separador2' + detalleid_detalle.AsString;
        panel2.Height := 15;
        panel2.BorderStyle := bsNone;
        panel2.BevelInner := bvNone;
        panel2.BevelKind := bkNone;
        panel2.BevelOuter := bvNone;
        panel2.Caption := '';

        // texto detalle
        texto := TLabel.Create(contenedor);
        texto.Parent := contenedor;
        texto.Name := 'texto'+ detalleid_detalle.AsString;
        texto.Align := alTop;
        texto.Caption := detalledetalle.AsString;
        texto.AutoSize := true;
        texto.Color := clWhite;
        texto.Transparent := false;
        texto.WordWrap := true;

        // panel separador
        panel := TPanel.Create(contenedor);
        panel.Parent := contenedor;
        panel.Align := alTop;
        panel.Name := 'separador' + detalleid_detalle.AsString;
        panel.Height := 7;
        panel.BorderStyle := bsNone;
        panel.BevelInner := bvNone;
        panel.BevelKind := bkNone;
        panel.BevelOuter := bvNone;
        panel.Caption := '';


        // titulo
        titDetalle := TLabel.Create(contenedor);
        titDetalle.Parent := contenedor;
        titDetalle.Align := alTop;
        titDetalle.Name := 'titulo' + detalleid_detalle.AsString;
        titDetalle.Font.Style := [fsbold];
        titDetalle.Caption := 'El ' + detallefecha.AsString + ' ' + detallenom_usuario.AsString +  ' dijo:';





        detalle.Prior;
      until (detalle.Bof);
    end;
end;

procedure Tform_TareaDetalle.botonCerrarTicketClick(Sender: TObject);
begin
  if MessageDlg('¿Está seguro que desea cerrar este ticket?',mtConfirmation,[mbYes, mbNo],0) = mrYes then
    begin
      CerrarClient.BaseURL := form_Tablero.url + '/tickets/cerrar';
      CerrarRequest.Params.ParameterByName('TokenAcceso').Value := form_Tablero.tokenAcceso;
      CerrarRequest.Params.ParameterByName('id_ticket').Value := inttostr(id_ticket);
      if form_Tablero.servicio = 5 then  // si es mantenimiento
        begin
          CerrarRequest.Params.ParameterByName('enviados').Value := '0'; // recibidos
          CerrarRequest.Params.ParameterByName('id_usuario').Value := inttostr(form_Tablero.id_usuario_ticket);
        end
      else
        begin
          CerrarRequest.Params.ParameterByName('enviados').Value := '1'; // enviados
          CerrarRequest.Params.ParameterByName('id_usuario').Value := inttostr(form_DetalleCama.id_usuario);
        end;
      CerrarRequest.Execute;
      if CerrarResponse.StatusCode = 200 then
        begin
          if(cerrarestado.AsInteger = 0) then
            begin
              MessageDlg(cerrarmensaje.AsString,mtError,[mbOk],0);
            end
          else
            begin
              actualizar;
              MessageDlg(cerrarmensaje.AsString,mtInformation,[mbOk],0);
              Close;
            end;
        end
      else
        begin
          MessageDlg('No se pudo completar esta acción con éxito.',mtError,[mbOk],0);
        end;
    end;
end;

procedure Tform_TareaDetalle.botonSalirClick(Sender: TObject);
begin
  Close;
end;

procedure Tform_TareaDetalle.botonSeguimientoClick(Sender: TObject);
var
  x:integer;
begin
  if nuevoSeguimiento.Text <> '' then
    begin
      // mensaje
      men.Clear;
      for x := 0 to nuevoSeguimiento.Lines.Count -1 do
        begin
          men.Lines.Add(nuevoSeguimiento.Lines[x]);
        end;
      men.Lines.Add('');
      men.Lines.Add('Escrito por: ' + form_Tablero.usuarioActivo.Caption);


      SeguimientoClient.BaseURL := form_Tablero.url + '/tickets/nuevoSeguimiento';
      SeguimientoRequest.Params.ParameterByName('TokenAcceso').Value := form_Tablero.tokenAcceso;
      SeguimientoRequest.Params.ParameterByName('id_ticket').Value := inttostr(id_ticket);

      SeguimientoRequest.Params.ParameterByName('detalle').Value := men.Text;
      //  SeguimientoRequest.Params.ParameterByName('id_estado').Value := inttostr(nuevo_estado);
      if form_Tablero.servicio = 5 then  // si es mantenimiento
        begin
          nuevo_estado := estados.ItemIndex + 2;
          SeguimientoRequest.Params.ParameterByName('enviados').Value := '0'; // recibidos
          SeguimientoRequest.Params.ParameterByName('id_usuario').Value := inttostr(form_Tablero.id_usuario_ticket);
        end
      else
        begin
          SeguimientoRequest.Params.ParameterByName('enviados').Value := '1'; // enviados
          SeguimientoRequest.Params.ParameterByName('id_usuario').Value := inttostr(108); // usuario enfermeria.cab@cli...
        end;
      SeguimientoRequest.Params.ParameterByName('id_estado').Value := inttostr(nuevo_estado);
      SeguimientoRequest.Execute;
      if SeguimientoResponse.StatusCode = 200 then
        begin
          if(seguimientoestado.AsInteger = 0) then
            begin
              MessageDlg(seguimientomensaje.AsString,mtError,[mbOk],0);
            end
          else
            begin
              actualizar;
              MessageDlg(seguimientomensaje.AsString,mtInformation,[mbOk],0);
            end;
        end
      else
        begin
          MessageDlg('No se pudo completar esta acción con éxito.',mtError,[mbOk],0);
        end;
    end
  else
    begin
      MessageDlg('Primero debe escribir un seguimiento',mtError,[mbOk],0);
    end;
end;

procedure Tform_TareaDetalle.CMMouseWheel(var Message: TCMMouseWheel);
begin
  contenedor.VertScrollBar.Position := contenedor.VertScrollBar.Position - (message.wheelDelta div 2);
  contenedor.Refresh;
end;

procedure Tform_TareaDetalle.FormActivate(Sender: TObject);
begin
  actualizar;
end;

procedure Tform_TareaDetalle.FormCreate(Sender: TObject);
begin
  botonCerrarTicket.Caption := 'Cerrar este' + #13 + 'Ticket';
  botonSeguimiento.Caption := 'Enviar' + #13 + 'Seguimiento';
end;

end.
