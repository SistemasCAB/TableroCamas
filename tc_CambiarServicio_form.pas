unit tc_CambiarServicio_form;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Data.DB, Vcl.StdCtrls, Vcl.Buttons,
  Vcl.Grids, Vcl.DBGrids, Data.Win.ADODB,Inifiles;

type
  Tform_tc_CambiarServicio = class(TForm)
    DBGrid1: TDBGrid;
    botonEstablecer: TBitBtn;
    botonCancelar: TBitBtn;
    servicios: TADOQuery;
    DS_servicios: TDataSource;
    conexion: TADOConnection;
    serviciosid_servicio: TAutoIncField;
    serviciosnombreServicio: TStringField;
    serviciostipo_internacion: TIntegerField;
    serviciosid_tipoInternacion: TAutoIncField;
    serviciosTipoInternacion: TStringField;
    procedure botonCancelarClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure FormActivate(Sender: TObject);
    procedure Actualizar;
    procedure botonEstablecerClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
  private
    { Private declarations }
  public
    { Public declarations }
    id_servicio:integer;
  end;

var
  form_tc_CambiarServicio: Tform_tc_CambiarServicio;

implementation

{$R *.dfm}

uses Tablero_form;

procedure Tform_tc_CambiarServicio.Actualizar;
var
  e:boolean;
begin
  servicios.Active := false;
  servicios.Active := true;

  e:= servicios.Locate('id_servicio',form_Tablero.servicio,[]);
end;

procedure Tform_tc_CambiarServicio.botonCancelarClick(Sender: TObject);
begin
  Close;
end;

procedure Tform_tc_CambiarServicio.botonEstablecerClick(Sender: TObject);
var
  archivo :TInifile;
begin
  archivo := TIniFile.Create('c:\tablerocamas\config.ini');
  archivo.WriteInteger('TABLERO','servicio',serviciosid_servicio.AsInteger);
  archivo.Free;
  form_Tablero.configurarTablero; // vuelve a leer el archivo ini
  form_Tablero.ActualizarNombreServicio;
  form_Tablero.ActualizarCamas;
  form_Tablero.reloj.Enabled := false;
  form_Tablero.ConsultarCambios;
  Close;
end;

procedure Tform_tc_CambiarServicio.FormActivate(Sender: TObject);
begin
  Actualizar;
end;

procedure Tform_tc_CambiarServicio.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  action := caFree;
end;

procedure Tform_tc_CambiarServicio.FormCreate(Sender: TObject);
var
  archivo :TInifile;
  dbhost,dbbase,dbuser,dbpass:string;
begin
  archivo := TIniFile.Create('c:\tablerocamas\config.ini');
  dbhost  := archivo.ReadString('SQL','servidor','10.99.8.105');
  dbbase  := archivo.ReadString('SQL','base','CAB');
  dbuser  := archivo.ReadString('SQL','usuario','superusr_cab');
  dbpass  := '8125.5b2a1c8';

  id_servicio := archivo.ReadInteger('TABLERO','servicio',1);

  //CONEXION CAB
  try
    conexion.Connected  := false;
    conexion.ConnectionString := 'Provider=SQLOLEDB.1;Password=' + dbpass +';Persist Security Info=True;User ID='+ dbuser +';Initial Catalog='+ dbbase +';Data Source=' + dbhost;
    conexion.Connected := true;
  Except
    on E: Exception do
      begin
        showmessage('Error en conexión a base de datos.');
      end;

  end;
end;

end.
