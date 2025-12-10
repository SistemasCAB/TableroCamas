object form_AlertaAlta: Tform_AlertaAlta
  Left = 0
  Top = 0
  BorderIcons = []
  BorderStyle = bsNone
  ClientHeight = 533
  ClientWidth = 968
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  FormStyle = fsStayOnTop
  OldCreateOrder = False
  Position = poScreenCenter
  OnCreate = FormCreate
  PixelsPerInch = 96
  TextHeight = 13
  object Panel1: TPanel
    Left = 0
    Top = 0
    Width = 968
    Height = 533
    Align = alClient
    Color = clRed
    ParentBackground = False
    TabOrder = 0
    ExplicitLeft = -8
    ExplicitHeight = 622
    object Label1: TLabel
      Left = 120
      Top = 80
      Width = 729
      Height = 40
      Caption = #191'ESTAS SEGURO QUE ES ALTA DEFINITIVA?'
      Color = clWhite
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWhite
      Font.Height = -33
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentColor = False
      ParentFont = False
    end
    object Label2: TLabel
      Left = 128
      Top = 168
      Width = 701
      Height = 80
      Alignment = taCenter
      Caption = 'Si el paciente ser'#225' cambiado a otra cama, '#161#161#161'NO ES AC'#193'!!!'
      Color = clWhite
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWhite
      Font.Height = -33
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentColor = False
      ParentFont = False
      WordWrap = True
    end
    object botonAlta: TBitBtn
      Left = 528
      Top = 296
      Width = 241
      Height = 121
      Caption = 'SI, El paciente se va de la CAB'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -16
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ModalResult = 6
      ParentFont = False
      TabOrder = 0
      OnClick = botonAltaClick
    end
    object botonCancelar: TBitBtn
      Left = 184
      Top = 296
      Width = 233
      Height = 121
      Caption = 'CANCELAR'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -16
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ModalResult = 7
      ParentFont = False
      TabOrder = 1
      OnClick = botonCancelarClick
    end
  end
end
