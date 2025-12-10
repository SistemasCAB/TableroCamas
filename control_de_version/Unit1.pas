unit Unit1;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.Imaging.jpeg, Vcl.ExtCtrls, Inifiles,
  Vcl.StdCtrls,ShellAPI, FileCtrl, Vcl.Buttons, System.UiTypes;

type
  TForm1 = class(TForm)
    Image1: TImage;
    pie: TLabel;
    Label1: TLabel;
    Label2: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    procedure FormCreate(Sender: TObject);
    procedure CopiarCarpeta(Origen, Destino : string);
    function GetFileTimes(FileName : string; var Created : TDateTime; var Modified : TDateTime; var Accessed : TDateTime) : boolean;
    procedure FormActivate(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    carpeta_origen,carpeta_destino,so:string;
    FechaOrigen, FechaDestino : TDateTime;
  end;

var
  Form1: TForm1;

implementation

{$R *.dfm}

function TForm1.GetFileTimes(FileName : string; var Created : TDateTime; var Modified : TDateTime; var Accessed : TDateTime) : boolean;
// ================================================================
// Devuelve las tres fechas (Creación, modificación y último acceso)
// de un fichero que se pasa como parámetro.
// Devuelve FALSO si el fichero no se ha podido acceder, sea porque
// no existe o porque no se tienen permisos. Las fechas se devuelven
// en tres parámetros de ipo DateTime
// ================================================================
var
   FileHandle : integer;
   Retvar : boolean;
   FTimeC,FTimeA,FTimeM : TFileTime;
   LTime : TFileTime;
   STime : TSystemTime;
begin
  // Abrir el fichero
  FileHandle := FileOpen(FileName,fmShareDenyNone);
  // inicializar
  Created := 0.0;
  Modified := 0.0;
  Accessed := 0.0;
  // Ha tenido acceso al fichero?
  if FileHandle < 0 then
    RetVar := false
  else begin

    // Obtener las fechas
    RetVar := true;
    GetFileTime(FileHandle,@FTimeC,@FTimeA,@FTimeM);
    // Cerrar
    FileClose(FileHandle);
    // Creado
    FileTimeToLocalFileTime(FTimeC,LTime);

    if FileTimeToSystemTime(LTime,STime) then begin
      Created := EncodeDate(STime.wYear,STime.wMonth,STime.wDay);
      Created := Created + EncodeTime(STime.wHour,STime.wMinute,
              STime.wSecond, STime.wMilliSeconds);
    end;

    // Accedido
    FileTimeToLocalFileTime(FTimeA,LTime);

    if FileTimeToSystemTime(LTime,STime) then begin
      Accessed := EncodeDate(STime.wYear,STime.wMonth,STime.wDay);
      Accessed := Accessed + EncodeTime(STime.wHour,STime.wMinute,
              STime.wSecond, STime.wMilliSeconds);
    end;

    // Modificado
    FileTimeToLocalFileTime(FTimeM,LTime);

    if FileTimeToSystemTime(LTime,STime) then begin
      Modified := EncodeDate(STime.wYear,STime.wMonth,STime.wDay);
      Modified := Modified + EncodeTime(STime.wHour,STime.wMinute,
                     STime.wSecond, STime.wMilliSeconds);
    end;
  end;
  Result := RetVar;
end;

procedure TForm1.CopiarCarpeta(Origen, Destino : string);
var
    Files : integer;
    FOrigen, FDesti : string;
    ok     : boolean;
    Search : TSearchRec;
begin
  Files := FindFirst(Origen + '\*.*', faAnyFile, Search);
  while Files = 0 do
    begin
      if Search.Attr <> faDirectory then
        begin
          FOrigen := Origen + '\' + Search.Name;
          FDesti := Destino + '\' + Search.Name;
          form1.Refresh;
          ok := CopyFile(PChar(FOrigen),PChar(FDesti),false);
          if not ok then
            ShowMessage('No se pudo copiar el archivo: '+ Search.Name);
        end
      else
        begin
          if (Search.Name <> '.') and (Search.Name <> '..') then
            begin
              ok := CreateDir(Destino + '\' + Search.Name);
              if not ok then
                ShowMessage('No se pudo crear el directorio: '+ Search.Name)
              else
                CopiarCarpeta(Origen+'\'+Search.Name,Destino+'\'+Search.Name);
            end;
        end;
      Files := FindNext(Search);
    end;
  FindClose(Search);
end;

procedure TForm1.FormActivate(Sender: TObject);
var
   myapp:string;
begin
  if DirectoryExists(carpeta_origen) then
    begin
      CopiarCarpeta(carpeta_origen,carpeta_destino);
    end
  else
    MessageDlg('No existe la carpeta de origen',mtError,[mbOk],0);

  // ejecuto la aplicación actualizada
  myapp:= 'c:\tablerocamas\tablerocamas.exe';
  ShellExecute(Application.Handle, 'open', PChar(myapp), Nil, Nil, SW_SHOWNORMAL);
  TerminateProcess(GetCurrentProcess, 0)
end;

procedure TForm1.FormCreate(Sender: TObject);
var
  Dia, Mes, Ano: Word;
  Hoy: TDateTime;
  archivoconfiguracion :Tinifile;
begin
  Hoy := Now;
  DecodeDate(Hoy, Ano, Mes, Dia);
  pie.Caption           := '© ' + InttoStr(Ano) + ' - Clínica Adventista Belgrano';
  archivoconfiguracion  := TIniFile.Create('c:\tablerocamas\config.ini');
  carpeta_origen        := archivoconfiguracion.ReadString('UPDATE','1','\\10.99.8.108\Aplicaciones\tablerocamas\ultima_version');
  carpeta_destino       := archivoconfiguracion.ReadString('UPDATE','2','c:\tablerocamas');
end;


end.
