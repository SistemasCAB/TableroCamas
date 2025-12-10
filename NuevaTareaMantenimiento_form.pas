unit NuevaTareaMantenimiento_form;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Data.DB, Data.Win.ADODB, Vcl.DBCtrls,
  Vcl.StdCtrls, Vcl.Grids, Vcl.DBGrids, Vcl.ExtCtrls, Vcl.Buttons, Vcl.ComCtrls,
  REST.Types, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, REST.Response.Adapter, REST.Client,
  Data.Bind.Components, Data.Bind.ObjectScope, System.UITypes;

type
  Tform_NuevaTareaMantenimiento = class(TForm)
    reparaciones: TADOQuery;
    DS_reparaciones: TDataSource;
    pagina: TPageControl;
    paso1: TTabSheet;
    paso2: TTabSheet;
    listaReparaciones: TDBGrid;
    opciones: TRadioGroup;
    botonCancelar: TBitBtn;
    botonSiguiente: TBitBtn;
    botonAnterior: TBitBtn;
    botonEnviar: TBitBtn;
    Label1: TLabel;
    Label2: TLabel;
    reparacion: TLabel;
    categoria: TLabel;
    Label3: TLabel;
    mensaje: TMemo;
    Label4: TLabel;
    botonCancelar2: TBitBtn;
    Client: TRESTClient;
    Request: TRESTRequest;
    Response: TRESTResponse;
    DataSetAdapter: TRESTResponseDataSetAdapter;
    ticket: TFDMemTable;
    ticketestado: TWideStringField;
    ticketmensaje: TWideStringField;
    ticketid_ticket: TWideStringField;
    men: TMemo;
    nuevaTarea: TADOStoredProc;
    Label5: TLabel;
    lb_hab_bloqueada: TLabel;
    reparacionesid_reparacion: TAutoIncField;
    reparacionesid_categoria: TIntegerField;
    reparacionescategoria: TStringField;
    reparacionesreparacion: TStringField;
    reparacionesinhabilita_hab: TIntegerField;
    reparacionesbloquea_cama: TIntegerField;
    reparacioneslimpieza_posterior: TIntegerField;
    reparacionesid_prioridad: TIntegerField;
    reparacionesprioridad: TStringField;
    Label7: TLabel;
    lb_cama_bloqueada: TLabel;
    Label9: TLabel;
    Bevel1: TBevel;
    Shape1: TShape;
    Shape2: TShape;
    lb_prioridad: TLabel;
    procedure ActualizarReparaciones(cat:integer);
    procedure botonCancelarClick(Sender: TObject);
    procedure opcionesClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure botonSiguienteClick(Sender: TObject);
    procedure botonAnteriorClick(Sender: TObject);
    procedure botonEnviarClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  form_NuevaTareaMantenimiento: Tform_NuevaTareaMantenimiento;

implementation

{$R *.dfm}

uses DetalleCama_form, Tablero_form, TareasMantenimiento_form;

procedure Tform_NuevaTareaMantenimiento.ActualizarReparaciones(cat: integer);
begin
  reparaciones.Active   := false;
  reparaciones.SQL.Text := 'exec tc_TareasMantenimiento_ver @id_categoria = ' + inttostr(cat);
  reparaciones.Active   := true;

  if reparaciones.RecordCount > 0 then
    begin
      listaReparaciones.Visible := true;
      botonSiguiente.Enabled := true;
    end
  else
    begin
      listaReparaciones.Visible := false;
      botonSiguiente.Enabled := false;
    end;
end;

procedure Tform_NuevaTareaMantenimiento.botonAnteriorClick(Sender: TObject);
begin
  pagina.Pages[0].TabVisible := true;
  pagina.Pages[1].TabVisible := false;
  pagina.ActivePage := paso1;
end;

procedure Tform_NuevaTareaMantenimiento.botonCancelarClick(Sender: TObject);
begin
  Close;
end;

procedure Tform_NuevaTareaMantenimiento.botonEnviarClick(Sender: TObject);
var
  x:integer;
  id_tarea:integer;
  fecha_tarea:string;
begin
  // grabo la nueva tarea
  nuevaTarea.Parameters.ParamByName('id_cama').Value        := form_DetalleCama.id_cama;
  nuevaTarea.Parameters.ParamByName('cod_usuario').Value    := form_Tablero.cod_usuario;
  nuevaTarea.Parameters.ParamByName('id_reparacion').Value  := reparacionesid_reparacion.AsInteger;
  nuevaTarea.ExecProc;

  if(nuevaTarea.Parameters.ParamByName('RETURN_VALUE').Value > 0) then
    begin
      fecha_tarea := copy(nuevaTarea.Parameters.ParamByName('fecha').Value,0,19);
      id_tarea := nuevaTarea.Parameters.ParamByName('RETURN_VALUE').Value;

      // envio el ticket
      try
        Client.BaseURL := form_Tablero.url + '/tickets/nuevo';
        Request.Params.ParameterByName('TokenAcceso').Value := form_Tablero.tokenAcceso;
        Request.Params.ParameterByName('id_depto_origen').Value := inttostr(form_DetalleCama.id_depto_origen);
        Request.Params.ParameterByName('id_depto_destino').Value := inttostr(form_DetalleCama.id_depto_destino);
        Request.Params.ParameterByName('prioridad').Value := reparacionesid_prioridad.AsString;
        Request.Params.ParameterByName('asunto').Value := 'CAMA '+ form_DetalleCama.camascama.AsString +' - Reparación en ' + categoria.Caption;

        // mensaje
        men.Clear;
        men.Lines.Add('Categoría: ' + categoria.Caption);
        men.Lines.Add('Reparación: ' + reparacionesreparacion.AsString);
        men.Lines.Add('');
        for x := 0 to mensaje.Lines.Count -1 do
          begin
            men.Lines.Add(mensaje.Lines[x]);
          end;
        men.Lines.Add('');
        men.Lines.Add('Escrito por: ' + form_Tablero.usuarioActivo.Caption);

        Request.Params.ParameterByName('mensaje').Value := men.Text;

        Request.Params.ParameterByName('id_usuario').Value := inttostr(form_DetalleCama.id_usuario);
        Request.Params.ParameterByName('nombre_operador').Value := form_Tablero.usuarioActivo.Caption;
        Request.Params.ParameterByName('fecha').Value := fecha_tarea;
        Request.Params.ParameterByName('id_tarea').Value := inttostr(id_tarea);
        Request.Params.ParameterByName('id_cama').Value := inttostr(form_DetalleCama.id_cama);

        Request.Execute;

        if Response.StatusCode = 200 then
          begin
            if ticketestado.AsInteger = 1 then
              MessageDlg(ticketmensaje.AsString,mtInformation,[mbOK],0)
            else
              MessageDlg(ticketmensaje.AsString,mtError,[mbOK],0);
              form_TareasMantenimiento.ActualizarTareasPendientes(inttostr(form_DetalleCama.id_cama));
            Close;
          end
        else
          begin
            MessageDlg('Ha ocurrido un problema que impide que se finalize correctamente su petición.',mtError,[mbOK],0);
            form_TareasMantenimiento.ActualizarTareasPendientes(inttostr(form_DetalleCama.id_cama));
            Close;
          end;

      except
        on E:Exception do
          begin
            MessageDlg('No se puede conectar a la api',mtError,[mbOk],0);
          end;
      end;
    end
  else
    begin
      MessageDlg(nuevaTarea.Parameters.ParamByName('mensaje').Value,mtError,[mbOk],0);
    end;
end;

procedure Tform_NuevaTareaMantenimiento.botonSiguienteClick(Sender: TObject);
begin
  if opciones.ItemIndex = 0 then
    categoria.Caption := 'Baño'
  else
    categoria.Caption := 'Habitación';

  reparacion.Caption := reparacionesreparacion.AsString;
  if reparacionesinhabilita_hab.AsInteger = 1 then
    begin
      lb_hab_bloqueada.Caption := 'Si';
      lb_hab_bloqueada.Font.Color := clRed;
    end
  else
    begin
      lb_hab_bloqueada.Caption := 'No';
      lb_hab_bloqueada.Font.Color := clBlack;
    end;

  if reparacionesbloquea_cama.AsInteger = 1 then
    begin
      lb_cama_bloqueada.Caption := 'Si';
      lb_cama_bloqueada.Font.Color := clRed;
    end
  else
    begin
      lb_cama_bloqueada.Caption := 'No';
      lb_cama_bloqueada.Font.Color := clBlack;
    end;

  lb_prioridad.Caption := reparacionesprioridad.AsString;


  pagina.Pages[0].TabVisible := false;
  pagina.Pages[1].TabVisible := true;
  pagina.ActivePage := paso2;
end;

procedure Tform_NuevaTareaMantenimiento.FormCreate(Sender: TObject);
begin
  pagina.Pages[1].TabVisible := false;
end;

procedure Tform_NuevaTareaMantenimiento.opcionesClick(Sender: TObject);
begin
  if opciones.ItemIndex = 0 then
    ActualizarReparaciones(1)
  else
    ActualizarReparaciones(2);
end;

end.
