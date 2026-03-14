object frmTelaCotacao: TfrmTelaCotacao
  Left = 0
  Top = 0
  BorderStyle = bsDialog
  Caption = 'Cota'#231#227'o de moedas'
  ClientHeight = 333
  ClientWidth = 460
  Color = clWhite
  Font.Charset = DEFAULT_CHARSET
  Font.Color = 3554117
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  Position = poScreenCenter
  OnCreate = FormCreate
  OnDestroy = FormDestroy
  TextHeight = 15
  object pnlEntrada: TPanel
    Left = 0
    Top = 0
    Width = 460
    Height = 115
    Align = alTop
    BevelOuter = bvNone
    Color = clWhitesmoke
    ParentBackground = False
    TabOrder = 0
    object lblMoedaOrigem: TLabel
      Left = 16
      Top = 12
      Width = 94
      Height = 13
      Caption = 'Moeda de origem:'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = 8947848
      Font.Height = -11
      Font.Name = 'Segoe UI'
      Font.Style = []
      ParentFont = False
    end
    object lblMoedaDestino: TLabel
      Left = 16
      Top = 62
      Width = 97
      Height = 13
      Caption = 'Moeda de destino:'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = 8947848
      Font.Height = -11
      Font.Name = 'Segoe UI'
      Font.Style = []
      ParentFont = False
    end
    object lblValor: TLabel
      Left = 270
      Top = 12
      Width = 89
      Height = 13
      Caption = 'Valor a converter:'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = 8947848
      Font.Height = -11
      Font.Name = 'Segoe UI'
      Font.Style = []
      ParentFont = False
    end
    object cbbMoedaOrigem: TComboBox
      Left = 16
      Top = 33
      Width = 230
      Height = 23
      Style = csDropDownList
      TabOrder = 0
      OnChange = cbbMoedaOrigemChange
    end
    object cbbMoedaDestino: TComboBox
      Left = 16
      Top = 83
      Width = 230
      Height = 23
      Style = csDropDownList
      TabOrder = 1
    end
    object edtValor: TEdit
      Left = 270
      Top = 33
      Width = 174
      Height = 21
      Ctl3D = False
      ParentCtl3D = False
      TabOrder = 2
      Text = '0,00'
      OnEnter = edtValorEnter
      OnExit = edtValorExit
      OnKeyPress = edtValorKeyPress
    end
    object btnConsultar: TButton
      Left = 270
      Top = 83
      Width = 174
      Height = 26
      Caption = 'Consultar'
      TabOrder = 3
      OnClick = btnConsultarClick
    end
  end
  object pnlResultado: TPanel
    Left = 0
    Top = 115
    Width = 460
    Height = 218
    Align = alClient
    BevelOuter = bvNone
    Color = clWhite
    TabOrder = 1
    ExplicitHeight = 305
    object lblAtualizadoEm: TLabel
      Left = 16
      Top = 208
      Width = 428
      Height = 15
      Alignment = taCenter
      AutoSize = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = 11184810
      Font.Height = -10
      Font.Name = 'Segoe UI'
      Font.Style = []
      ParentFont = False
    end
    object pnlNomeMoeda: TPanel
      Left = 0
      Top = 0
      Width = 460
      Height = 42
      Align = alTop
      BevelOuter = bvNone
      Color = 3554117
      ParentBackground = False
      TabOrder = 0
      object lblNomeMoedaTitulo: TLabel
        Left = 0
        Top = 0
        Width = 30
        Height = 42
        Align = alLeft
        Alignment = taCenter
        AutoSize = False
        Caption = 'Par:'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = 11184810
        Font.Height = -11
        Font.Name = 'Segoe UI'
        Font.Style = []
        ParentFont = False
        Layout = tlCenter
        ExplicitLeft = 16
      end
      object lblNomeMoedaValor: TLabel
        Left = 30
        Top = 0
        Width = 430
        Height = 42
        Align = alClient
        AutoSize = False
        Caption = '-'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWhite
        Font.Height = -14
        Font.Name = 'Segoe UI'
        Font.Style = [fsBold]
        ParentFont = False
        Layout = tlCenter
        ExplicitLeft = 46
        ExplicitWidth = 414
      end
    end
    object pnlCompra: TPanel
      Left = 0
      Top = 42
      Width = 153
      Height = 65
      BevelOuter = bvNone
      Color = clWhite
      TabOrder = 1
      object lblCompraTitulo: TLabel
        Left = 0
        Top = 0
        Width = 153
        Height = 26
        Align = alTop
        Alignment = taCenter
        AutoSize = False
        Caption = 'Compra (bid)'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = 8947848
        Font.Height = -11
        Font.Name = 'Segoe UI'
        Font.Style = []
        ParentFont = False
        Layout = tlCenter
      end
      object lblCompraValor: TLabel
        Left = 0
        Top = 26
        Width = 153
        Height = 39
        Align = alClient
        Alignment = taCenter
        AutoSize = False
        Caption = '-'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = 5413694
        Font.Height = -15
        Font.Name = 'Segoe UI'
        Font.Style = [fsBold]
        ParentFont = False
        Layout = tlCenter
      end
    end
    object pnlVenda: TPanel
      Left = 153
      Top = 42
      Width = 153
      Height = 65
      BevelOuter = bvNone
      Color = clWhite
      TabOrder = 2
      object lblVendaTitulo: TLabel
        Left = 0
        Top = 0
        Width = 153
        Height = 26
        Align = alTop
        Alignment = taCenter
        AutoSize = False
        Caption = 'Venda (ask)'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = 8947848
        Font.Height = -11
        Font.Name = 'Segoe UI'
        Font.Style = []
        ParentFont = False
        Layout = tlCenter
      end
      object lblVendaValor: TLabel
        Left = 0
        Top = 26
        Width = 153
        Height = 39
        Align = alClient
        Alignment = taCenter
        AutoSize = False
        Caption = '-'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = 1381831
        Font.Height = -15
        Font.Name = 'Segoe UI'
        Font.Style = [fsBold]
        ParentFont = False
        Layout = tlCenter
      end
    end
    object pnlVariacao: TPanel
      Left = 306
      Top = 42
      Width = 154
      Height = 65
      BevelOuter = bvNone
      Color = clWhite
      TabOrder = 3
      object lblVariacaoTitulo: TLabel
        Left = 0
        Top = 0
        Width = 154
        Height = 26
        Align = alTop
        Alignment = taCenter
        AutoSize = False
        Caption = 'Varia'#231#227'o (24h)'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = 8947848
        Font.Height = -11
        Font.Name = 'Segoe UI'
        Font.Style = []
        ParentFont = False
        Layout = tlCenter
      end
      object lblVariacaoValor: TLabel
        Left = 0
        Top = 26
        Width = 154
        Height = 39
        Align = alClient
        Alignment = taCenter
        AutoSize = False
        Caption = '-'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = 3554117
        Font.Height = -15
        Font.Name = 'Segoe UI'
        Font.Style = [fsBold]
        ParentFont = False
        Layout = tlCenter
      end
    end
    object pnlConvertido: TPanel
      Left = 0
      Top = 107
      Width = 460
      Height = 90
      BevelOuter = bvNone
      Color = 3554117
      ParentBackground = False
      TabOrder = 4
      object lblConvertidoTitulo: TLabel
        Left = 0
        Top = 0
        Width = 460
        Height = 28
        Align = alTop
        Alignment = taCenter
        AutoSize = False
        Caption = 'Valor convertido'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = 11184810
        Font.Height = -11
        Font.Name = 'Segoe UI'
        Font.Style = []
        ParentFont = False
        Layout = tlCenter
      end
      object lblConvertidoValor: TLabel
        Left = 0
        Top = 28
        Width = 460
        Height = 62
        Align = alClient
        Alignment = taCenter
        AutoSize = False
        Caption = '-'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWhite
        Font.Height = -24
        Font.Name = 'Segoe UI'
        Font.Style = [fsBold]
        ParentFont = False
        Layout = tlCenter
      end
    end
  end
end
