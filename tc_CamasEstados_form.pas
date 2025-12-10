unit tc_CamasEstados_form;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, Vcl.ExtCtrls, Vcl.Buttons,Inifiles,
  Data.DB, Data.Win.ADODB;

type
  Tform_tc_CamasEstados = class(TForm)
    Panel1: TPanel;
    Label2: TLabel;
    bocupadas: TShape;
    Label3: TLabel;
    bdisponibles: TShape;
    Label4: TLabel;
    blimpieza: TShape;
    Label5: TLabel;
    breparacion: TShape;
    Label6: TLabel;
    breservadas: TShape;
    Panel2: TPanel;
    Shape10: TShape;
    Label7: TLabel;
    bdeshabilitadas: TShape;
    ocupadas: TLabel;
    disponibles: TLabel;
    reservadas: TLabel;
    limpieza: TLabel;
    reparacion: TLabel;
    deshabilitadas: TLabel;
    pocupadas: TLabel;
    pdisponibles: TLabel;
    preservadas: TLabel;
    plimpieza: TLabel;
    preparacion: TLabel;
    pdeshabilitadas: TLabel;
    Panel3: TPanel;
    Panel4: TPanel;
    total: TLabel;
    ListaEstados: TRadioGroup;
    botonAplicar: TBitBtn;
    botonCancelar: TBitBtn;
    botonActualizar: TSpeedButton;
    botonImprimir: TSpeedButton;
    conexion: TADOConnection;
    totales: TADOQuery;
    totalest_ocu: TIntegerField;
    totalest_dis: TIntegerField;
    totalest_res: TIntegerField;
    totalest_lim: TIntegerField;
    totalest_rep: TIntegerField;
    totalest_des: TIntegerField;
    totalestotal: TIntegerField;
    totalesp_ocu: TBCDField;
    totalesp_dis: TBCDField;
    totalesp_res: TBCDField;
    totalesp_lim: TBCDField;
    totalesp_rep: TBCDField;
    totalesp_des: TBCDField;
    totalesvirtuales: TIntegerField;
    totalesreales: TIntegerField;
    procedure botonCancelarClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure botonActualizarClick(Sender: TObject);
    procedure Actualizar;
    procedure FormActivate(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure botonAplicarClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  form_tc_CamasEstados: Tform_tc_CamasEstados;

implementation

{$R *.dfm}

uses Tablero_form;

procedure Tform_tc_CamasEstados.Actualizar;
begin
  totales.Active := false;
  totales.Active := true;

  // totales
  total.Caption           := totalesreales.AsString + ' Camas reales + ' + totalesvirtuales.AsString + ' Camas virtuales = ' + totalestotal.AsString;
  ocupadas.Caption        := totalest_ocu.AsString;
  disponibles.Caption     := totalest_dis.AsString;
  reservadas.Caption      := totalest_res.AsString;
  limpieza.Caption        := totalest_lim.AsString;
  reparacion.Caption      := totalest_rep.AsString;
  deshabilitadas.Caption  := totalest_des.AsString;

  // porcentajes
  pocupadas.Caption        := totalesp_ocu.AsString + ' %';
  pdisponibles.Caption     := totalesp_dis.AsString + ' %';
  preservadas.Caption      := totalesp_res.AsString + ' %';
  plimpieza.Caption        := totalesp_lim.AsString + ' %';
  preparacion.Caption      := totalesp_rep.AsString + ' %';
  pdeshabilitadas.Caption  := totalesp_des.AsString + ' %';

  // barras
  bocupadas.Width       := Trunc(totalesp_ocu.AsInteger * 2);
  bdisponibles.Width    := Trunc(totalesp_dis.AsInteger * 2);
  breservadas.Width     := Trunc(totalesp_res.AsInteger * 2);
  blimpieza.Width       := Trunc(totalesp_lim.AsInteger * 2);
  breparacion.Width     := Trunc(totalesp_rep.AsInteger * 2);
  bdeshabilitadas.Width := Trunc(totalesp_des.AsInteger * 2);
end;

procedure Tform_tc_CamasEstados.botonAplicarClick(Sender: TObject);
var
  nuevoEstado:integer;
begin
  nuevoEstado := 0;

  case ListaEstados.ItemIndex of
    0: nuevoEstado := 0;
    1: nuevoEstado := 2;
    2: nuevoEstado := 1;
    3: nuevoEstado := 6;
    4: nuevoEstado := 4;
    5: nuevoEstado := 3;
    6: nuevoEstado := 5;
  end;

  form_Tablero.filtroEstado := nuevoEstado;
  form_Tablero.configurarTablero; // vuelve a leer el archivo ini
  //form_Tablero.ActualizarTodo; // actualiza el servicio y verifica si hubo cambios en las camas del tablero.

  form_Tablero.configurarTablero; // vuelve a leer el archivo ini
  //form_Tablero.ActualizarNombreServicio;
  form_Tablero.ActualizarCamas;
  form_Tablero.reloj.Enabled := false;
  form_Tablero.ConsultarCambios;

  Close;
end;

procedure Tform_tc_CamasEstados.botonCancelarClick(Sender: TObject);
begin
  Close;
end;

procedure Tform_tc_CamasEstados.FormActivate(Sender: TObject);
begin
  Actualizar;
end;

procedure Tform_tc_CamasEstados.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  action := caFree;
end;

procedure Tform_tc_CamasEstados.FormCreate(Sender: TObject);
var
  archivo :TInifile;
  dbhost,dbbase,dbuser,dbpass:string;
begin
  archivo := TIniFile.Create('c:\tablerocamas\config.ini');
  dbhost  := archivo.ReadString('SQL','servidor','10.99.8.105');
  dbbase  := archivo.ReadString('SQL','base','CAB');
  dbuser  := archivo.ReadString('SQL','usuario','usr_cab');
  dbpass  := '5b2a1c8';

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


procedure Tform_tc_CamasEstados.botonActualizarClick(Sender: TObject);
begin
  Actualizar;
end;

end.
