unit AislamientosDetalles_form;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, Vcl.Buttons, Vcl.ExtCtrls,
  Data.DB, Data.Win.ADODB, System.UITypes;

type
  Tform_AislamientosDetalles = class(TForm)
    Panel1: TPanel;
    lb_titulo_paciente: TLabel;
    lb_paciente: TLabel;
    lb_titulo_hc: TLabel;
    lb_hc: TLabel;
    contenedor: TScrollBox;
    BitBtn3: TBitBtn;
    BitBtn1: TBitBtn;
    aislamientos: TADOQuery;
    aislamientosid_aislamiento: TAutoIncField;
    aislamientoshc: TIntegerField;
    aislamientosid_tipo_aislamiento: TIntegerField;
    aislamientostipo_aislamiento: TStringField;
    aislamientosobservaciones: TMemoField;
    aislamientosdesde: TDateTimeField;
    aislamientoshasta: TDateTimeField;
    aislamientosusuario_alta: TIntegerField;
    aislamientosusuario_alta_nombre: TWideStringField;
    patologias: TADOQuery;
    patologiasid_aislamiento: TIntegerField;
    patologiasid_patologia: TIntegerField;
    patologiaspatologia: TWideStringField;
    germenes: TADOQuery;
    germenesid_aislamiento: TIntegerField;
    germenesgermen: TStringField;
    Bevel1: TBevel;
    sp_permisosModulo_usuario: TADOStoredProc;
    tc_AislamientoFinalizar: TADOStoredProc;
    procedure BitBtn1Click(Sender: TObject);
    procedure BitBtn3Click(Sender: TObject);
    procedure ActualizarAislamientos;
    procedure FormActivate(Sender: TObject);
  private
    { Private declarations }
    procedure CMMouseWheel(var Message: TCMMouseWheel); message CM_MOUSEWHEEL;
    procedure FinalizarAislamiento(sender:TObject);
  public
    { Public declarations }
    hc:string;
  end;

var
  form_AislamientosDetalles: Tform_AislamientosDetalles;

implementation

{$R *.dfm}

uses DetalleCama_form, Tablero_form;

procedure Tform_AislamientosDetalles.ActualizarAislamientos;
var
  panel:TPanel;
  x:integer;
begin
  aislamientos.Active := false;
  aislamientos.SQL.Text := 'EXEC tc_AislamientosPaciente_ver @hc = ' + hc;
  aislamientos.Active := true;

  contenedor.DestroyComponents; // borro todos los componenetes que hay en el Scrollbox

  if(aislamientos.RecordCount > 0) then
    begin
        aislamientos.First;
        repeat
          // PATOLOGÍAS
          patologias.Active := false;
          patologias.SQL.Text := 'EXEC tc_AislamientoPaciente_Patologias @id_aislamiento = ' + aislamientosid_aislamiento.AsString;
          patologias.Active := true;

          if patologias.RecordCount > 0 then
            begin
              patologias.First;
              repeat
                with TLabel.Create(contenedor) do
                  begin
                    Parent := contenedor;
                    Name := 'lb_patologia'+ patologiasid_patologia.AsString;
                    Align := alTop;
                    Caption := '     - ' + patologiaspatologia.AsString;
                    Font.Size := 8;
                    AutoSize := true;
                    //Top := 5000;
                  end;
                patologias.Next;
              until patologias.Eof;

              // etiqueta Patologías
              with TLabel.Create(contenedor) do
                begin
                  Parent := contenedor;
                  Name := 'lb_titPatologias'+ aislamientosid_aislamiento.AsString;
                  Align := alTop;
                  Caption := 'Patologías';
                  Font.Size := 8;
                  AutoSize := true;
                  Font.Style := [fsBold];
                end;
            end;


          // GÉRMENES
          germenes.Active := false;
          germenes.SQL.Text := 'EXEC tc_AislamientoPaciente_Germenes @id_aislamiento = ' + aislamientosid_aislamiento.AsString;
          germenes.Active := true;

          if germenes.RecordCount > 0 then
            begin
              germenes.First;
              x := 1;
              repeat
                with TLabel.Create(contenedor) do
                  begin
                    Parent := contenedor;
                    Name := 'lb_germen' + germenesid_aislamiento.AsString + '_' + inttostr(x);
                    Align := alTop;
                    Caption := '     - ' + germenesgermen.AsString;
                    Font.Size := 8;
                    AutoSize := true;
                    //Top := 5000;
                  end;
                x := x + 1;
                germenes.Next;
              until germenes.Eof;

              // etiqueta Germenes
              with TLabel.Create(contenedor) do
                begin
                  Parent := contenedor;
                  Name := 'lb_titgermenes'+ aislamientosid_aislamiento.AsString;
                  Align := alTop;
                  Caption := 'Gérmenes';
                  Font.Size := 8;
                  AutoSize := true;
                  Font.Style := [fsBold];
                end;
            end;



          // panel aislamiento
          panel := TPanel.Create(contenedor);
          panel.Parent := contenedor;
          panel.Name := 'panelAislamiento'+aislamientosid_aislamiento.AsString;
          panel.Align := alTop;
          panel.Height := 142;
          panel.Caption := '';
          panel.ParentBackground := False;
          panel.BevelOuter := bvNone;

          // etiqueta tipo de aislamiento
          with TLabel.Create(panel) do
            begin
              Parent := panel;
              Name := 'lb_tipoAislamiento'+ aislamientosid_aislamiento.AsString;
              Align := alNone;
              Top := 27;
              Left := 5;
              Caption := aislamientostipo_aislamiento.AsString;
              Font.Style := [fsBold];
              Font.Color := clRed;
              Font.Size := 10;
            end;

          // etiqueta fecha desde
          with TLabel.Create(panel) do
            begin
              Parent := panel;
              Name := 'lb_desde'+ aislamientosid_aislamiento.AsString;
              Align := alNone;
              Top := 30;
              Left := 428;
              Caption := 'Desde: ' + aislamientosdesde.AsString;
              Font.Size := 8;
            end;

          // etiqueta fecha hasta
          with TLabel.Create(panel) do
            begin
              Parent := panel;
              Name := 'lb_hasta'+ aislamientosid_aislamiento.AsString;
              Align := alNone;
              Top := 50;
              Left := 428;
              Caption := 'Hasta: ' + aislamientoshasta.AsString;
              Font.Size := 8;
            end;

          // etiqueta usuario alta
          with TLabel.Create(panel) do
            begin
              Parent := panel;
              Name := 'lb_usuario_alta'+ aislamientosid_aislamiento.AsString;
              Align := alNone;
              Top := 68;
              Left := 428;
              Caption := aislamientosusuario_alta_nombre.AsString;
              Font.Size := 7;
              AutoSize := true;
            end;

          // etiqueta Observaciones
          with TLabel.Create(panel) do
            begin
              Parent := panel;
              Name := 'lb_tit_observaciones'+ aislamientosid_aislamiento.AsString;
              Align := alNone;
              Top := 52;
              Left := 4;
              Caption := 'Observaciones';
              Font.Size := 8;
              AutoSize := true;
            end;

          // etiqueta Observaciones
          with TLabel.Create(panel) do
            begin
              Parent := panel;
              Name := 'lb_observaciones'+ aislamientosid_aislamiento.AsString;
              //Align := alBottom;
              Height := 72;
              Width := 480;
              Top := 72;
              left :=  4;
              Caption := aislamientosobservaciones.AsString;
              Font.Size := 8;
              AutoSize := false;
              WordWrap := true;
            end;

          // boton Eliminar

          if (form_Tablero.servicio <> 1) and (form_Tablero.servicio <> 5) and (form_Tablero.servicio <> 6) and (form_Tablero.servicio <> 11)and (form_Tablero.servicio <> 13)then
            begin
              with TSpeedButton.Create(panel) do
                begin
                  Parent := panel;
                  Name := 'finalizar'+ aislamientosid_aislamiento.AsString;
                  Height := 41;
                  Width := 41;
                  Top := 35;
                  left :=  368;
                  Glyph.LoadFromFile('c:\tablerocamas\finalizarAislamiento.bmp');
                  Flat := true;
                  Tag := aislamientosid_aislamiento.AsInteger;
                  onClick := FinalizarAislamiento;
                end;
            end;

          // separador horizontal
          with TBevel.Create(contenedor) do
            begin
              Parent := contenedor;
              Name := 'separador' + aislamientosid_aislamiento.AsString;
              Align := alTop;
              Height := 2;
            end;


          aislamientos.Next;
        until aislamientos.Eof;
    end;
end;

procedure Tform_AislamientosDetalles.BitBtn1Click(Sender: TObject);
begin
  ActualizarAislamientos;
end;

procedure Tform_AislamientosDetalles.BitBtn3Click(Sender: TObject);
begin
  Close;
end;

procedure Tform_AislamientosDetalles.CMMouseWheel(var Message: TCMMouseWheel);
begin
  contenedor.VertScrollBar.Position := contenedor.VertScrollBar.Position - (message.wheelDelta div 2);
  contenedor.Refresh;
end;

procedure Tform_AislamientosDetalles.FinalizarAislamiento(sender: TObject);
var
  id_aislamiento:integer;
begin
  id_aislamiento := (sender as TSpeedButton).Tag;
  // verifico que tenga permisos para modificar un aislamiento.
  sp_permisosModulo_usuario.Parameters.ParamByName('cod_modulo').Value := 32;
  sp_permisosModulo_usuario.Parameters.ParamByName('cod_usuario').Value := form_Tablero.cod_usuario;
  sp_permisosModulo_usuario.ExecProc;
  if(sp_permisosModulo_usuario.Parameters.ParamByName('RETURN_VALUE').Value = 1) then
    begin
      // finalizo el aislamiento. Al finalizar el aislamiento también se quita la condicion de aislamiento a la cama.
      if(MessageDlg('¿Está seguro que desea finalizar este aislamiento?',mtConfirmation,[mbNo, mbYes],0) = mrYes) then
        begin
          tc_AislamientoFinalizar.Parameters.ParamByName('id_aislamiento').Value := id_aislamiento;
          tc_AislamientoFinalizar.Parameters.ParamByName('id_cama').Value := form_DetalleCama.camasid_cama.AsInteger;
          tc_AislamientoFinalizar.Parameters.ParamByName('cod_usuario').Value := form_Tablero.cod_usuario;

          tc_AislamientoFinalizar.ExecProc;
          if(tc_AislamientoFinalizar.Parameters.ParamByName('RETURN_VALUE').Value = 1) then
            begin
              MessageDlg(tc_AislamientoFinalizar.Parameters.ParamByName('mensaje').Value,mtInformation,[mbOk],0);
            end
          else
            begin
              MessageDlg(tc_AislamientoFinalizar.Parameters.ParamByName('mensaje').Value,mtError,[mbOk],0);
            end;
        end;
    end
  else
    begin
      MessageDlg(sp_permisosModulo_usuario.Parameters.ParamByName('mensaje').Value,mtError,[mbOk],0);
    end;

  ActualizarAislamientos;
end;

procedure Tform_AislamientosDetalles.FormActivate(Sender: TObject);
begin
  ActualizarAislamientos;
end;

end.
