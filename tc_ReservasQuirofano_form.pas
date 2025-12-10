unit tc_ReservasQuirofano_form;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, Vcl.Buttons, Vcl.ExtCtrls,
  Data.DB, Data.Win.ADODB, Inifiles, Vcl.WinXCtrls;

type
  Tform_ReservasQuirofano = class(TForm)
    barraTitulo: TPanel;
    Label1: TLabel;
    Panel2: TPanel;
    Panel3: TPanel;
    SpeedButton1: TSpeedButton;
    SpeedButton2: TSpeedButton;
    Panel1: TPanel;
    contenedor: TScrollBox;
    lb_paciente: TLabel;
    lb_hora: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    Bevel1: TBevel;
    Label6: TLabel;
    lb_procedimiento: TLabel;
    Bevel2: TBevel;
    Label7: TLabel;
    Label8: TLabel;
    Label9: TLabel;
    lb_hc: TLabel;
    Label10: TLabel;
    Label11: TLabel;
    Bevel3: TBevel;
    Label12: TLabel;
    Label13: TLabel;
    botonSolicitarPaciente: TSpeedButton;
    conexion: TADOConnection;
    reservas: TADOQuery;
    reservasid_cirugia: TAutoIncField;
    reservashora: TStringField;
    reservasQuirofano: TIntegerField;
    reservasquirofano_nombre: TWideStringField;
    reservasnombre_paciente: TWideStringField;
    reservashc: TIntegerField;
    reservasedad: TIntegerField;
    reservascirugia: TWideStringField;
    reservasnro_medico: TIntegerField;
    reservascirujano: TWideStringField;
    reservasComenzo: TDateTimeField;
    reservasid_orden_global: TIntegerField;
    reservascama: TStringField;
    reservasid_cama: TIntegerField;
    verPendientes: TToggleSwitch;
    Label14: TLabel;
    Bevel4: TBevel;
    Label15: TLabel;
    ordenarPor: TComboBox;
    procedure botonSalirClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure SpeedButton2Click(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure Actualizar;
    procedure FormActivate(Sender: TObject);
    procedure SpeedButton1Click(Sender: TObject);
    procedure verPendientesClick(Sender: TObject);
    procedure ordenarPorClick(Sender: TObject);
  private
    { Private declarations }
    procedure CMMouseWheel(var Message: TCMMouseWheel); message CM_MOUSEWHEEL;
    procedure clicBoton(sender:TObject);
  public
    { Public declarations }
    panel,panelB:Tpanel;
    orden,pendientes :integer;
  end;

var
  form_ReservasQuirofano: Tform_ReservasQuirofano;

implementation

{$R *.dfm}

procedure Tform_ReservasQuirofano.Actualizar;
begin
  // actualizar reservas
  reservas.Active := false;
  reservas.SQL.Text := 'EXEC tc_QuirofanoReservas_ver @orden = '+ orden.ToString +', @pendientes = ' + pendientes.ToString;
  reservas.Active := true;

  contenedor.DestroyComponents; // borro todos los componenetes que hay en el Scrollbox

  if(reservas.RecordCount > 0) then
    begin
      reservas.Last;
      repeat
        // creo el panel borde gris
        panel := Tpanel.Create(contenedor);
        panel.Parent := contenedor;
        panel.Height := 96;
        panel.Name := 'panel'+ reservasid_cirugia.AsString;
        panel.ShowCaption := false;
        panel.BevelOuter := bvNone;
        panel.BorderStyle := bsNone;
        panel.Align := alTop;
        panel.Padding.Top := 10;
        panel.Padding.Bottom := 0;
        panel.Padding.Left := 0;
        panel.Padding.Right := 0;
        panel.ParentBackground := False;
        panel.Color := clGrayText;

        // creo el panelInterior
        panelB := Tpanel.Create(panel);
        panelB.Parent := panel;
        //panelB.Left :=0;
        //panelB.Top:= 0;
        panelB.Name := 'panelB'+ reservasid_cirugia.AsString;
        //panelB.Width := 1;
        //panelB.Height := 1;
        panelB.Align := alClient;
        panelB.ShowCaption := false;
        panelB.ParentBackground := False;
        panelB.Color := clWhite;

        // Etiqueta Sala
        with Tlabel.Create(panelB) do
          begin
            Parent := panelB;
            Top :=8;
            Left := 29;
            Name := 'lb_tit_sala'+ reservasid_cirugia.AsString;
            Caption := 'Sala';
            Font.Size := 8;
            Font.Color := clGrayText;
          end;

        // Etiqueta Nombre del Quirófano
        with Tlabel.Create(panelB) do
          begin
            Parent := panelB;
            Top :=17;
            Left := 8;
            Name := 'lb_quirofano'+ reservasid_cirugia.AsString;
            Caption := reservasquirofano_nombre.AsString;
            Font.Size := 20;
            Font.Color := clBlack;
            Font.Style := [fsBold];
            AutoSize := false;
            Width := 62;
            Alignment := taCenter;
          end;

        // Etiqueta Hora
        with Tlabel.Create(panelB) do
          begin
            Parent := panelB;
            Top :=50;
            Left := 28;
            Name := 'lb_tit_hora'+ reservasid_cirugia.AsString;
            Caption := 'Hora';
            Font.Size := 8;
            Font.Color := clGrayText;
          end;

        // Etiqueta Hora de la cirugía
        with Tlabel.Create(panelB) do
          begin
            Parent := panelB;
            Top :=62;
            Left := 16;
            Name := 'lb_hora'+ reservasid_cirugia.AsString;
            Caption := reservashora.AsString;
            Font.Size := 12;
            Font.Color := clBlack;
            Font.Style := [fsBold];
            AutoSize := false;
            Width := 46;
            Alignment := taCenter;
          end;

        // Separador 1
        with TBevel.Create(panelB) do
          begin
            Parent := panelB;
            Top :=7;
            Left := 80;
            Name := 'separador1_'+ reservasid_cirugia.AsString;
            Width := 2;
            Height := 72;
            Shape := bsBox;
            Style := bsLowered;
          end;

        // Separador 2
        with TBevel.Create(panelB) do
          begin
            Parent := panelB;
            Top :=7;
            Left := 477;
            Name := 'separador2_'+ reservasid_cirugia.AsString;
            Width := 2;
            Height := 72;
            Shape := bsBox;
            Style := bsLowered;
          end;

        // Separador 3
        with TBevel.Create(panelB) do
          begin
            Parent := panelB;
            Top :=7;
            Left := 850;
            Name := 'separador3_'+ reservasid_cirugia.AsString;
            Width := 2;
            Height := 72;
            Shape := bsBox;
            Style := bsLowered;
          end;

        // Etiqueta Paciente
        with Tlabel.Create(panelB) do
          begin
            Parent := panelB;
            Top :=8;
            Left := 93;
            Name := 'lb_tit_paciente'+ reservasid_cirugia.AsString;
            Caption := 'Paciente';
            Font.Size := 8;
            Font.Color := clGrayText;
          end;

        // Etiqueta Nombre del Paciente
        with Tlabel.Create(panelB) do
          begin
            Parent := panelB;
            Top :=21;
            Left := 93;
            Name := 'lb_paciente'+ reservasid_cirugia.AsString;
            Caption := reservasnombre_paciente.AsString;
            Font.Size := 12;
            Font.Color := clBlack;
            Font.Style := [fsBold];
            AutoSize := false;
            Width := 364;
          end;

        // Etiqueta Hc
        with Tlabel.Create(panelB) do
          begin
            Parent := panelB;
            Top :=50;
            Left := 93;
            Name := 'lb_tit_hc'+ reservasid_cirugia.AsString;
            Caption := 'HC';
            Font.Size := 8;
            Font.Color := clGrayText;
          end;

        // Etiqueta HC del Paciente
        with Tlabel.Create(panelB) do
          begin
            Parent := panelB;
            Top :=62;
            Left := 93;
            Name := 'lb_hc'+ reservasid_cirugia.AsString;
            Caption := reservashc.AsString;
            Font.Size := 12;
            Font.Color := clBlack;
            Font.Style := [fsBold];
            AutoSize := false;
            Width := 50;
          end;

        // Etiqueta Edad
        with Tlabel.Create(panelB) do
          begin
            Parent := panelB;
            Top :=50;
            Left := 183;
            Name := 'lb_tit_edad'+ reservasid_cirugia.AsString;
            Caption := 'Edad';
            Font.Size := 8;
            Font.Color := clGrayText;
          end;

        // Etiqueta Edad del Paciente
        with Tlabel.Create(panelB) do
          begin
            Parent := panelB;
            Top :=62;
            Left := 183;
            Name := 'lb_edad'+ reservasid_cirugia.AsString;
            Caption := reservasedad.AsString;
            Font.Size := 12;
            Font.Color := clBlack;
            Font.Style := [fsBold];
            AutoSize := false;
            Width := 20;
          end;

        // Etiqueta Cirujano
        with Tlabel.Create(panelB) do
          begin
            Parent := panelB;
            Top :=8;
            Left := 491;
            Name := 'lb_tit_cirujano'+ reservasid_cirugia.AsString;
            Caption := 'Cirujano';
            Font.Size := 8;
            Font.Color := clGrayText;
          end;

        // Etiqueta Nombre del Cirujano
        with Tlabel.Create(panelB) do
          begin
            Parent := panelB;
            Top :=21;
            Left := 491;
            Name := 'lb_cirujano'+ reservasid_cirugia.AsString;
            Caption := reservascirujano.AsString;
            Font.Size := 12;
            Font.Color := clBlack;
            Font.Style := [fsBold];
            AutoSize := false;
            Width := 347;
          end;

        // Etiqueta procedimiento
        with Tlabel.Create(panelB) do
          begin
            Parent := panelB;
            Top :=50;
            Left := 491;
            Name := 'lb_tit_procedimiento'+ reservasid_cirugia.AsString;
            Caption := 'Procedimiento';
            Font.Size := 8;
            Font.Color := clGrayText;
          end;

        // Etiqueta Cirugía
        with Tlabel.Create(panelB) do
          begin
            Parent := panelB;
            Top :=62;
            Left := 491;
            Name := 'lb_cirugia'+ reservasid_cirugia.AsString;
            Caption := reservascirugia.AsString;
            Font.Size := 10;
            Font.Color := clBlack;
            Font.Style := [fsBold];
            AutoSize := false;
            Width := 348;
          end;

        // Etiqueta ubicación
        with Tlabel.Create(panelB) do
          begin
            Parent := panelB;
            Top :=25;
            Left := 864;
            Name := 'lb_tit_ubicacion'+ reservasid_cirugia.AsString;
            Caption := 'Última ubicación';
            Font.Size := 8;
            Font.Color := clGrayText;
            Anchors := [akTop,akRight];
          end;

        // Etiqueta ubicación
        with Tlabel.Create(panelB) do
          begin
            Parent := panelB;
            Top :=38;
            Left := 864;
            Name := 'lb_ubicacion'+ reservasid_cirugia.AsString;
            Caption := reservascama.AsString;
            Font.Size := 12;
            Font.Color := clBlack;
            Font.Style := [fsBold];
            AutoSize := false;
            Width := 77;
            Alignment := taCenter;
            Anchors := [akTop,akRight];
          end;

        // Boton Solicitar Paciente
        if reservasid_cama.AsInteger > 0 then
          begin
            with TSpeedButton.Create(panelB) do
              begin
                Parent := panelB;
                Align := alRight;
                Name := 'botonSolicitarPaciente'+ reservasid_cirugia.AsString;
                Caption := 'Solicitar' + #13 + 'Paciente';
                Width := 120;
                Flat := true;
                Glyph.LoadFromFile('c:\tablerocamas\solicitarPaciente.bmp');
                onClick := clicBoton;
                Tag := reservasid_cama.AsInteger;
                Enabled := false;
              end;
          end;

        reservas.Prior;
      until reservas.Bof;
    end
  else
    begin
      showmessage('No hay cirugías...');
    end;
end;

procedure Tform_ReservasQuirofano.botonSalirClick(Sender: TObject);
begin
  Close;
end;

procedure Tform_ReservasQuirofano.clicBoton(sender: TObject);
var
  id_cama:integer;
begin
  id_cama := (sender as TSpeedButton).Tag;
  Showmessage('IDCAMA : ' + id_cama.ToString);
  // solicitar paciente a enfermería.

end;

procedure Tform_ReservasQuirofano.CMMouseWheel(var Message: TCMMouseWheel);
begin
  contenedor.VertScrollBar.Position := contenedor.VertScrollBar.Position - (message.wheelDelta div 2);
  contenedor.Refresh;
end;

procedure Tform_ReservasQuirofano.FormActivate(Sender: TObject);
begin
  Actualizar;
end;

procedure Tform_ReservasQuirofano.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  action := caFree;
end;

procedure Tform_ReservasQuirofano.FormCreate(Sender: TObject);
var
  archivo :TInifile;
  dbhost,dbbase,dbuser,dbpass:string;
begin
  botonSolicitarPaciente.Caption := 'Solicitar' + #13 + 'Paciente';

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

  pendientes := 0;
  orden := 0;
end;

procedure Tform_ReservasQuirofano.ordenarPorClick(Sender: TObject);
begin
  orden := ordenarPor.ItemIndex;
  Actualizar;
end;

procedure Tform_ReservasQuirofano.SpeedButton1Click(Sender: TObject);
begin
  Actualizar;
end;

procedure Tform_ReservasQuirofano.SpeedButton2Click(Sender: TObject);
begin
  Close;
end;

procedure Tform_ReservasQuirofano.verPendientesClick(Sender: TObject);
begin
  if verPendientes.State = tssOff then
    begin
      verPendientes.ThumbColor := clGray;
      pendientes := 0;
    end
  else
    begin
      verPendientes.ThumbColor := $00948500;
      pendientes := 1;
    end;

  Actualizar;
end;

end.
