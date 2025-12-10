unit TareasMantenimiento_form;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.ComCtrls, Vcl.StdCtrls, Data.DB,
  Data.Win.ADODB, Vcl.Grids, Vcl.DBGrids, Vcl.Buttons, Vcl.ExtCtrls, REST.Types,
  FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, REST.Response.Adapter, REST.Client,
  Data.Bind.Components, Data.Bind.ObjectScope, System.UITypes;

type
  Tform_TareasMantenimiento = class(TForm)
    DBGrid1: TDBGrid;
    DataSource1: TDataSource;
    tareas: TADOQuery;
    tareasid_tarea: TAutoIncField;
    tareasfecha: TDateTimeField;
    tareasid_cama: TIntegerField;
    tareascama: TStringField;
    tareashabitacion: TStringField;
    tareaspiso: TIntegerField;
    tareassolicitada_por: TIntegerField;
    tareassolicitada_por_nombre: TStringField;
    tareasiniciada: TDateTimeField;
    tareasiniciada_por: TIntegerField;
    tareasiniciada_por_nombre: TStringField;
    tareasfinalizada: TDateTimeField;
    tareasfinalizada_por: TIntegerField;
    tareasfinalizada_por_nombre: TStringField;
    tareasid_reparacion: TIntegerField;
    tareasreparacion: TStringField;
    tareasInhabilitaHab: TStringField;
    tareasinhabilita_hab: TIntegerField;
    tareasticket: TIntegerField;
    tareasid_servicio: TIntegerField;
    tareasnombreServicio: TStringField;
    Panel1: TPanel;
    botonActualizar: TBitBtn;
    botonNuevaTarea: TBitBtn;
    botonSalir: TBitBtn;
    botonCancelar: TBitBtn;
    cancelar: TADOStoredProc;
    CerrarClient: TRESTClient;
    CerrarRequest: TRESTRequest;
    CerrarResponse: TRESTResponse;
    CerrarDataSetAdapter: TRESTResponseDataSetAdapter;
    cerrar: TFDMemTable;
    cerrarestado: TWideStringField;
    cerrarmensaje: TWideStringField;
    cerrarid_ticket: TWideStringField;
    procedure ActualizarTareasPendientes(idcama:string);
    procedure botonActualizarClick(Sender: TObject);
    procedure botonNuevaTareaClick(Sender: TObject);
    procedure botonSalirClick(Sender: TObject);
    procedure FormActivate(Sender: TObject);
    procedure tareaVerDetalles;
    procedure DBGrid1DblClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure botonCancelarClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    id_cama :integer;
  end;

var
  form_TareasMantenimiento: Tform_TareasMantenimiento;

implementation

{$R *.dfm}

uses DetalleCama_form, NuevaTareaMantenimiento_form, TareaDetalle_form,
  Tablero_form;

{ Tform_TareasMantenimiento }

procedure Tform_TareasMantenimiento.ActualizarTareasPendientes(idcama: string);
begin
  tareas.Active := false;
  tareas.SQL.Text := 'EXEC tc_TareasCama_ver @id_cama = '+ idcama +', @id_servicio = 5, @dias = ' + inttostr(form_DetalleCama.dias);
  tareas.Active := true;

  if(tareas.RecordCount > 0) then
    begin
      if form_Tablero.servicio = 5 then
        botonCancelar.Enabled := false
      else
        botonCancelar.Enabled := true;
    end
  else
    begin
      botonCancelar.Enabled := false;
    end;
end;

procedure Tform_TareasMantenimiento.botonActualizarClick(Sender: TObject);
begin
  ActualizarTareasPendientes(inttostr(id_cama));
end;

procedure Tform_TareasMantenimiento.botonCancelarClick(Sender: TObject);
var
  nro_ticket:integer;
begin
  if tareasiniciada.AsString <> '' then
    begin
      nro_ticket := tareasticket.AsInteger; // ticket a cancelar.
      // eliminar tarea y ticket.
      cancelar.Parameters.ParamByName('id_tarea').Value := tareasid_tarea.AsInteger;
      cancelar.Parameters.ParamByName('cod_usuario').Value := form_Tablero.cod_usuario;
      cancelar.ExecProc;

      if cancelar.Parameters.ParamByName('RETURN_VALUE').Value = 1 then
        begin
          // cancelar ticket

          CerrarClient.BaseURL := form_Tablero.url + '/tickets/cerrar';
          CerrarRequest.Params.ParameterByName('TokenAcceso').Value := form_Tablero.tokenAcceso;
          CerrarRequest.Params.ParameterByName('id_ticket').Value := inttostr(nro_ticket);
          CerrarRequest.Params.ParameterByName('enviados').Value := '1'; // enviados
          CerrarRequest.Params.ParameterByName('id_usuario').Value := inttostr(form_DetalleCama.id_usuario);
          CerrarRequest.Execute;
          if CerrarResponse.StatusCode = 200 then
            begin
              if(cerrarestado.AsInteger = 0) then
                MessageDlg(cerrarmensaje.AsString,mtError,[mbOk],0)
              else
                begin
                  MessageDlg(cerrarmensaje.AsString,mtInformation,[mbOk],0);
                  Close;
                end;
            end
          else
            MessageDlg('No se pudo completar esta acción con éxito.',mtError,[mbOk],0);


        end
      else
        begin
          MessageDlg(cancelar.Parameters.ParamByName('mensaje').Value,mtError,[mbOk],0);
        end;

      botonActualizar.Click;
    end
  else
    begin
      MessageDlg('Esta tarea ya fue iniciada. No puede ser eliminada',mtError,[mbOk],0);
    end;
end;

procedure Tform_TareasMantenimiento.botonNuevaTareaClick(Sender: TObject);
begin
  Application.CreateForm(Tform_NuevaTareaMantenimiento, form_NuevaTareaMantenimiento);
  form_NuevaTareaMantenimiento.ShowModal;
end;

procedure Tform_TareasMantenimiento.botonSalirClick(Sender: TObject);
begin
  Close;
end;

procedure Tform_TareasMantenimiento.DBGrid1DblClick(Sender: TObject);
begin
  tareaVerDetalles;
end;

procedure Tform_TareasMantenimiento.FormActivate(Sender: TObject);
begin
  if form_Tablero.servicio = 5 then  // si es mantenimiento
    begin

    end
  else
    begin

    end;
  ActualizarTareasPendientes(inttostr(id_cama));
end;

procedure Tform_TareasMantenimiento.FormCreate(Sender: TObject);
begin
  // el botón nueva tarea se habilita para todos los servicios menos para Mantenimiento.
  if form_Tablero.servicio = 5 then
    botonNuevaTarea.Enabled := false
  else
    botonNuevaTarea.Enabled := true;
end;

procedure Tform_TareasMantenimiento.tareaVerDetalles;
begin
  if tareasticket.AsString <> '' then
    begin
      Application.CreateForm(Tform_TareaDetalle, form_TareaDetalle);
      form_TareaDetalle.id_ticket := tareasticket.AsInteger;
      form_TareaDetalle.ShowModal;
    end;
end;

end.
