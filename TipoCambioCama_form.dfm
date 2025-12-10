object form_TipoCambioCama: Tform_TipoCambioCama
  Left = 0
  Top = 0
  BorderIcons = [biSystemMenu]
  Caption = 'Cambio de Cama'
  ClientHeight = 237
  ClientWidth = 464
  Color = clBtnFace
  Constraints.MaxHeight = 276
  Constraints.MaxWidth = 480
  Constraints.MinHeight = 276
  Constraints.MinWidth = 480
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  OldCreateOrder = False
  Position = poScreenCenter
  OnCreate = FormCreate
  PixelsPerInch = 96
  TextHeight = 13
  object leyenda1: TLabel
    Left = 32
    Top = 164
    Width = 153
    Height = 49
    AutoSize = False
    Caption = 'Cambia el paciente a una cama ubicada en Quir'#243'fano'
    WordWrap = True
  end
  object leyenda2: TLabel
    Left = 279
    Top = 164
    Width = 153
    Height = 49
    AutoSize = False
    Caption = 'Cambia el paciente a una cama ubicada fuera de Quir'#243'fano'
    WordWrap = True
  end
  object Label1: TLabel
    Left = 32
    Top = 24
    Width = 400
    Height = 13
    Alignment = taCenter
    AutoSize = False
    Caption = 'Indique el sector a donde quiere mover este paciente'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'Tahoma'
    Font.Style = [fsBold]
    ParentFont = False
  end
  object botonCambioInterno: TBitBtn
    Left = 32
    Top = 72
    Width = 160
    Height = 75
    Caption = 'En el servicio'
    TabOrder = 0
    OnClick = botonCambioInternoClick
  end
  object botonCambioExterno: TBitBtn
    Left = 272
    Top = 72
    Width = 160
    Height = 75
    Caption = 'Fuera del servicio'
    TabOrder = 1
    OnClick = botonCambioExternoClick
  end
end
