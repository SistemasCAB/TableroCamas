object form_DetallesAlerta: Tform_DetallesAlerta
  Left = 0
  Top = 0
  BorderIcons = []
  Caption = 'Detalle de Alerta'
  ClientHeight = 421
  ClientWidth = 384
  Color = clBtnFace
  Constraints.MinHeight = 460
  Constraints.MinWidth = 400
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  OldCreateOrder = False
  Position = poScreenCenter
  DesignSize = (
    384
    421)
  PixelsPerInch = 96
  TextHeight = 13
  object Label1: TLabel
    Left = 70
    Top = 13
    Width = 43
    Height = 13
    Caption = 'ID Alerta'
  end
  object Label2: TLabel
    Left = 70
    Top = 32
    Width = 52
    Height = 13
    Caption = 'Tipo Alerta'
  end
  object icono: TImage
    Left = 4
    Top = 5
    Width = 56
    Height = 53
    Center = True
    Proportional = True
    Stretch = True
  end
  object lb_idAlerta: TLabel
    Left = 128
    Top = 13
    Width = 14
    Height = 13
    Caption = '00'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'Tahoma'
    Font.Style = [fsBold]
    ParentFont = False
  end
  object lb_alerta: TLabel
    Left = 128
    Top = 32
    Width = 192
    Height = 13
    Caption = '. . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . '
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'Tahoma'
    Font.Style = [fsBold]
    ParentFont = False
  end
  object pnEpicrisis: TPanel
    Left = 851
    Top = 193
    Width = 385
    Height = 121
    BevelOuter = bvNone
    TabOrder = 1
    Visible = False
    object Label18: TLabel
      Left = 26
      Top = 14
      Width = 60
      Height = 13
      Caption = 'Tipo de alta:'
    end
    object epi_tipoAlta: TLabel
      Left = 122
      Top = 14
      Width = 256
      Height = 16
      Caption = '. . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . '
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label5: TLabel
      Left = 26
      Top = 65
      Width = 57
      Height = 13
      Caption = 'Profesional:'
    end
    object epi_ProfesionalAlta: TLabel
      Left = 122
      Top = 63
      Width = 256
      Height = 16
      Caption = '. . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . '
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label13: TLabel
      Left = 26
      Top = 39
      Width = 33
      Height = 13
      Caption = 'Fecha:'
    end
    object epi_fechaAlta: TLabel
      Left = 122
      Top = 38
      Width = 256
      Height = 16
      Caption = '. . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . '
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label3: TLabel
      Left = 26
      Top = 88
      Width = 94
      Height = 13
      Caption = 'Ultima modificaci'#243'n:'
    end
    object epi_ultimaModificacion: TLabel
      Left = 122
      Top = 85
      Width = 256
      Height = 16
      Caption = '. . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . '
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
    end
  end
  object pnReservaQuirofano: TPanel
    Left = 434
    Top = 38
    Width = 385
    Height = 155
    BevelOuter = bvNone
    TabOrder = 2
    Visible = False
    object Label4: TLabel
      Left = 26
      Top = 36
      Width = 63
      Height = 13
      Caption = 'Inicio cirug'#237'a:'
    end
    object rq_inicio: TLabel
      Left = 121
      Top = 35
      Width = 256
      Height = 16
      Caption = '. . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . '
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label7: TLabel
      Left = 26
      Top = 87
      Width = 42
      Height = 13
      Caption = 'Pr'#225'ctica:'
    end
    object rq_practica: TLabel
      Left = 121
      Top = 82
      Width = 256
      Height = 16
      Caption = '. . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . '
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label9: TLabel
      Left = 26
      Top = 61
      Width = 52
      Height = 13
      Caption = 'Fin cirug'#237'a:'
    end
    object rq_fin: TLabel
      Left = 121
      Top = 58
      Width = 256
      Height = 16
      Caption = '. . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . '
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label11: TLabel
      Left = 26
      Top = 110
      Width = 44
      Height = 13
      Caption = 'Cirujano:'
    end
    object rq_cirujano: TLabel
      Left = 121
      Top = 105
      Width = 256
      Height = 16
      Caption = '. . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . '
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label6: TLabel
      Left = 26
      Top = 132
      Width = 52
      Height = 13
      Caption = 'Quir'#243'fano:'
    end
    object rq_quirofano: TLabel
      Left = 121
      Top = 129
      Width = 256
      Height = 16
      Caption = '. . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . '
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label23: TLabel
      Left = 26
      Top = 12
      Width = 48
      Height = 13
      Caption = 'ID Orden:'
    end
    object rq_idorden: TLabel
      Left = 121
      Top = 12
      Width = 256
      Height = 16
      Caption = '. . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . '
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
    end
  end
  object pnPacienteAislado: TPanel
    Left = 851
    Top = 516
    Width = 385
    Height = 162
    BevelOuter = bvNone
    TabOrder = 3
    Visible = False
    object Label8: TLabel
      Left = 26
      Top = 14
      Width = 34
      Height = 13
      Caption = 'Desde:'
    end
    object pa_desde: TLabel
      Left = 122
      Top = 14
      Width = 256
      Height = 16
      Caption = '. . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . '
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label12: TLabel
      Left = 26
      Top = 63
      Width = 75
      Height = 13
      Caption = 'Registrado por:'
    end
    object pa_usuario: TLabel
      Left = 122
      Top = 63
      Width = 256
      Height = 16
      Caption = '. . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . '
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label15: TLabel
      Left = 26
      Top = 38
      Width = 32
      Height = 13
      Caption = 'Hasta:'
    end
    object pa_hasta: TLabel
      Left = 122
      Top = 38
      Width = 256
      Height = 16
      Caption = '. . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . '
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label17: TLabel
      Left = 26
      Top = 88
      Width = 75
      Height = 13
      Caption = 'Observaciones:'
    end
    object pa_observaciones: TLabel
      Left = 122
      Top = 85
      Width = 256
      Height = 16
      Caption = '. . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . '
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
      WordWrap = True
    end
  end
  object pnSalida: TPanel
    Left = 434
    Top = 213
    Width = 385
    Height = 50
    BevelOuter = bvNone
    TabOrder = 4
    Visible = False
    object Label22: TLabel
      Left = 26
      Top = 14
      Width = 78
      Height = 13
      Caption = 'Fecha de salida:'
    end
    object lb_fechaSalidaPaciente: TLabel
      Left = 110
      Top = 14
      Width = 256
      Height = 16
      Caption = '. . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . '
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
    end
  end
  object pnLimpieza: TPanel
    Left = 851
    Top = 345
    Width = 385
    Height = 145
    BevelOuter = bvNone
    TabOrder = 5
    Visible = False
    object Label30: TLabel
      Left = 26
      Top = 32
      Width = 68
      Height = 13
      Caption = 'Solicitada por:'
    end
    object lim_solicitada: TLabel
      Left = 122
      Top = 32
      Width = 256
      Height = 16
      Caption = '. . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . '
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label32: TLabel
      Left = 26
      Top = 80
      Width = 60
      Height = 13
      Caption = 'Iniciada por:'
    end
    object lim_iniciada_por: TLabel
      Left = 122
      Top = 78
      Width = 256
      Height = 16
      Caption = '. . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . '
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label34: TLabel
      Left = 26
      Top = 56
      Width = 52
      Height = 13
      Caption = 'Iniciada el:'
    end
    object lim_iniciada: TLabel
      Left = 122
      Top = 55
      Width = 256
      Height = 16
      Caption = '. . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . '
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label36: TLabel
      Left = 26
      Top = 104
      Width = 62
      Height = 13
      Caption = 'Finalizada el:'
    end
    object lim_finalizada: TLabel
      Left = 122
      Top = 101
      Width = 256
      Height = 16
      Caption = '. . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . '
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label38: TLabel
      Left = 26
      Top = 128
      Width = 70
      Height = 13
      Caption = 'Finalizada por:'
    end
    object lim_finalizada_por: TLabel
      Left = 122
      Top = 125
      Width = 256
      Height = 16
      Caption = '. . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . '
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label24: TLabel
      Left = 26
      Top = 7
      Width = 60
      Height = 13
      Caption = 'Solicitada el:'
    end
    object lim_solicitada_el: TLabel
      Left = 122
      Top = 10
      Width = 256
      Height = 16
      Caption = '. . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . '
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
    end
  end
  object pnMantenimiento: TPanel
    Left = 19
    Top = 625
    Width = 385
    Height = 135
    BevelOuter = bvNone
    TabOrder = 6
    Visible = False
    object Label40: TLabel
      Left = 26
      Top = 14
      Width = 51
      Height = 13
      Caption = 'Categor'#237'a:'
    end
    object man_categoria: TLabel
      Left = 122
      Top = 14
      Width = 256
      Height = 16
      Caption = '. . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . '
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label42: TLabel
      Left = 26
      Top = 65
      Width = 46
      Height = 13
      Caption = 'Prioridad:'
    end
    object man_prioridad: TLabel
      Left = 122
      Top = 63
      Width = 256
      Height = 16
      Caption = '. . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . '
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label44: TLabel
      Left = 26
      Top = 39
      Width = 54
      Height = 13
      Caption = 'Reparaci'#243'n'
    end
    object man_reparacion: TLabel
      Left = 122
      Top = 38
      Width = 256
      Height = 16
      Caption = '. . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . '
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object man_ticket: TLabel
      Left = 120
      Top = 89
      Width = 256
      Height = 16
      Caption = '. . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . '
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label19: TLabel
      Left = 25
      Top = 91
      Width = 62
      Height = 13
      Caption = 'N'#186' de Ticket:'
    end
  end
  object pnIngresoPaciente: TPanel
    Left = 434
    Top = 284
    Width = 385
    Height = 190
    BevelOuter = bvNone
    TabOrder = 7
    Visible = False
    object Label50: TLabel
      Left = 26
      Top = 14
      Width = 18
      Height = 13
      Caption = 'HC:'
    end
    object ing_hc: TLabel
      Left = 122
      Top = 14
      Width = 256
      Height = 16
      Caption = '. . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . '
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label52: TLabel
      Left = 26
      Top = 65
      Width = 69
      Height = 13
      Caption = 'Ingreso a CAB'
    end
    object ing_fecha_cab: TLabel
      Left = 122
      Top = 63
      Width = 256
      Height = 16
      Caption = '. . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . '
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label54: TLabel
      Left = 26
      Top = 39
      Width = 41
      Height = 13
      Caption = 'Nombre:'
    end
    object ing_nombre: TLabel
      Left = 122
      Top = 38
      Width = 256
      Height = 16
      Caption = '. . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . '
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object lb_Cobertura: TLabel
      Left = 26
      Top = 116
      Width = 53
      Height = 13
      Caption = 'Cobertura:'
    end
    object ing_cobertura: TLabel
      Left = 121
      Top = 114
      Width = 256
      Height = 16
      Caption = '. . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . '
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label16: TLabel
      Left = 26
      Top = 138
      Width = 24
      Height = 13
      Caption = 'Plan:'
    end
    object ing_plan: TLabel
      Left = 121
      Top = 136
      Width = 256
      Height = 16
      Caption = '. . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . '
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label20: TLabel
      Left = 26
      Top = 160
      Width = 62
      Height = 13
      Caption = 'Pac. Aislado:'
    end
    object ing_aislado: TLabel
      Left = 121
      Top = 158
      Width = 256
      Height = 16
      Caption = '. . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . '
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label10: TLabel
      Left = 26
      Top = 91
      Width = 89
      Height = 13
      Caption = 'Ingreso a la cama:'
    end
    object ing_fecha_cama: TLabel
      Left = 121
      Top = 89
      Width = 256
      Height = 16
      Caption = '. . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . '
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
    end
  end
  object botonLeida: TBitBtn
    Left = 244
    Top = 350
    Width = 120
    Height = 55
    Anchors = [akRight, akBottom]
    Caption = 'Leida'
    Glyph.Data = {
      060C0000424D060C0000000000003600000028000000240000001C0000000100
      180000000000D00B000000000000000000000000000000000000FFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFF428E4F2E883B328740FFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF3F97532D8F432D8D432D8E43
      449A58FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF3E9C59
      2D944A2D934A2D944A2D934A2D934A8BC49CFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFF3EA05E2D98502D99512D99512D99512D99512D99512E9951FFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFF3EA7652D9F572D9F572D9F572D9F572D9F
      572D9F572D9F572D9F575AB37BFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF3EAD6C2DA65F2DA6
      5F2DA65F2DA65F2DA65F2DA65F2DA65F2DA65F2DA65F2DA65FA9DBBEFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FF3EB2732DAC662DAC662DAC662DAC662DAC662DAC662DAC662DAC662DAC662D
      AC662DAC6637B06DFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFF3EB6772CAF6A2CAF6A2CAF6A2CAF6A2CAF6A2CAF6B28
      AE682BAF692CAF6B2CAF6A2CAF6A2CAF6A2CAF6A6DC898FFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF3CB87B2BB26F2BB26F2BB26F2B
      B26F2BB26F2BB26F28B16D43BC7F32B57429B26E2BB26F2BB26F2BB26F2BB26F
      2BB26FBBE7D1FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF3BBC7F2A
      B6742AB6742AB6742AB6742AB6742AB67425B57146C08577D1A44FC48B28B673
      2AB6742AB6742AB6742AB6742AB6743DBD81FFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFA0E0C32DBB7B26B97729BA7929BA7929BA7929BA7824B87645C388
      8CDAB6FFFFFFBBE9D33EC18525B97629BA7929BA7929BA7929BA7929BA7975D2
      A8FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFD4F2E450C9922ABE7F25BD7C28BE7D
      28BE7D23BC7B44C58C8CDBB7FFFFFFFFFFFFFFFFFF7DD7AE30C08125BD7C28BE
      7D28BE7D28BE7D28BE7D28BE7DB6E9D3FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      BFECD94FCA9429C0821EBE7D1FBE7E43C78E8CDCB9FFFFFFFFFFFFFFFFFFFFFF
      FFEAF9F24ECA9424BF7F26C08126C08126C08126C08126C08131C387FFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFBFECD950CB9642C7904AC99389DCB9FFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFB6E9D33BC68D1FC08124C18324C18324
      C18324C18324C18350CD9CFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFC1EE
      DC7FD9B599E2C4FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF7C
      D9B22CC48A1EC18522C28622C28622C28622C28622C28674D9B3FFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFECFAF551CE9D20C3891EC38820C38920C38920C389
      20C38920C38993E2C6FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFC4EEDE3FCA97
      19C48A1DC48B1DC48B1DC48B1DC48B1DC48B1EC48CA2E7CFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFF99E3C734CA9615C48D1CC68E1BC58E1BC58E1BC58E1BC5
      8E1CC68EAAEAD5FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF74DAB42AC99514C6
      8F1AC79119C7911AC79117C79016C69028CA97FFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFF5CD4AA23CA9611C79217C89410C7921DC99544CE9E79DEBCFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFDEF7EF53D2A72ACC9A17CA9633
      CD9C4DD0A298E5CCFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFCBF3E859D5AB4BD1A46FDBB8FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFEFFBF8CAF4E9FFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFF}
    TabOrder = 0
    OnClick = botonLeidaClick
  end
  object pnCambioCama: TPanel
    Left = 434
    Top = 500
    Width = 385
    Height = 109
    BevelOuter = bvNone
    TabOrder = 8
    Visible = False
    object Label14: TLabel
      Left = 26
      Top = 14
      Width = 33
      Height = 13
      Caption = 'Fecha:'
    end
    object cambioCama_fecha: TLabel
      Left = 122
      Top = 14
      Width = 256
      Height = 16
      Caption = '. . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . '
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label25: TLabel
      Left = 26
      Top = 65
      Width = 75
      Height = 13
      Caption = 'Autorizado por:'
    end
    object cambioCama_autorizado: TLabel
      Left = 122
      Top = 63
      Width = 256
      Height = 16
      Caption = '. . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . '
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label27: TLabel
      Left = 26
      Top = 39
      Width = 94
      Height = 13
      Caption = 'Cambiar a la cama: '
    end
    object cambioCama_cama: TLabel
      Left = 122
      Top = 38
      Width = 256
      Height = 16
      Caption = '. . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . '
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
    end
  end
  object alerta: TADOQuery
    Connection = form_DetalleCama.conexion
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      'EXEC tc_Alerta_verUna @id_alerta = 1')
    Left = 960
    Top = 16
    object alertaid_alerta: TAutoIncField
      FieldName = 'id_alerta'
      ReadOnly = True
    end
    object alertaid_tipo_alerta: TIntegerField
      FieldName = 'id_tipo_alerta'
    end
    object alertaid_cama: TIntegerField
      FieldName = 'id_cama'
    end
    object alertafecha: TDateTimeField
      FieldName = 'fecha'
    end
    object alertaid_reserva_de_quirofano: TIntegerField
      FieldName = 'id_reserva_de_quirofano'
    end
    object alertaid_tarea: TIntegerField
      FieldName = 'id_tarea'
    end
    object alertaid_paciente_aislado: TIntegerField
      FieldName = 'id_paciente_aislado'
    end
    object alertacod_epicrisis: TIntegerField
      FieldName = 'cod_epicrisis'
    end
    object alertatipo_epicrisis: TIntegerField
      FieldName = 'tipo_epicrisis'
    end
    object alertatipo_alerta: TStringField
      FieldName = 'tipo_alerta'
      Size = 50
    end
  end
  object epi: TADOQuery
    Connection = form_DetalleCama.conexion
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      'EXEC tc_epicrisis_ver @cod_epicrisis = 3474, @tipo_epicrisis= 2')
    Left = 1056
    Top = 20
    object epicod_epicrisis: TAutoIncField
      FieldName = 'cod_epicrisis'
      ReadOnly = True
    end
    object epicod_internacion: TIntegerField
      FieldName = 'cod_internacion'
    end
    object epifecha_ingreso: TStringField
      FieldName = 'fecha_ingreso'
      ReadOnly = True
      Size = 16
    end
    object epifecha_alta: TStringField
      FieldName = 'fecha_alta'
      ReadOnly = True
      Size = 16
    end
    object epitipo_alta: TStringField
      FieldName = 'tipo_alta'
      Size = 255
    end
    object epicod_usuario: TIntegerField
      FieldName = 'cod_usuario'
      ReadOnly = True
    end
    object epinombre_usuario: TStringField
      DisplayWidth = 255
      FieldName = 'nombre_usuario'
      ReadOnly = True
      Size = 255
    end
    object epiultima_modificacion: TStringField
      FieldName = 'ultima_modificacion'
      ReadOnly = True
      Size = 16
    end
  end
  object tc_alertasLog_nuevo: TADOStoredProc
    Connection = form_DetalleCama.conexion
    ProcedureName = 'tc_alertasLog_nuevo;1'
    Parameters = <
      item
        Name = 'RETURN_VALUE'
        DataType = ftInteger
        Direction = pdReturnValue
        Precision = 10
        Value = Null
      end
      item
        Name = 'id_alerta'
        Attributes = [paNullable]
        DataType = ftInteger
        Precision = 10
        Value = Null
      end
      item
        Name = 'cod_usuario'
        Attributes = [paNullable]
        DataType = ftInteger
        Precision = 10
        Value = Null
      end
      item
        Name = 'mensaje'
        Attributes = [paNullable]
        DataType = ftString
        Direction = pdOutput
        Size = 255
        Value = Null
      end>
    Left = 1056
    Top = 80
  end
end
