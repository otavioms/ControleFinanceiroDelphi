object frmTelaPrincipalNovo: TfrmTelaPrincipalNovo
  Left = 0
  Top = 0
  Caption = 'Controle financeiro - Lan'#231'amentos'
  ClientHeight = 564
  ClientWidth = 648
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  Position = poScreenCenter
  OnCreate = FormCreate
  OnDestroy = FormDestroy
  OnShow = FormShow
  TextHeight = 15
  object pnlBotoes: TPanel
    Left = 0
    Top = 0
    Width = 648
    Height = 65
    Align = alTop
    TabOrder = 0
    object btnAdicionarLancamento: TButton
      Left = 16
      Top = 21
      Width = 120
      Height = 25
      Caption = 'Adicionar'
      Enabled = False
      TabOrder = 0
      OnClick = btnAdicionarLancamentoClick
    end
    object btnEditarLancamento: TButton
      Left = 142
      Top = 21
      Width = 75
      Height = 25
      Caption = 'Editar'
      Enabled = False
      TabOrder = 1
      OnClick = btnEditarLancamentoClick
    end
    object btnExcluir: TButton
      Left = 223
      Top = 21
      Width = 75
      Height = 25
      Caption = 'Excluir'
      Enabled = False
      TabOrder = 2
      OnClick = btnExcluirClick
    end
    object btnContas: TButton
      Left = 330
      Top = 21
      Width = 75
      Height = 25
      Caption = 'Contas'
      TabOrder = 3
      OnClick = btnContasClick
    end
  end
  object pnlPrincipal: TPanel
    Left = 0
    Top = 65
    Width = 648
    Height = 499
    Align = alClient
    TabOrder = 1
    object pnlFiltros: TPanel
      Left = 1
      Top = 1
      Width = 646
      Height = 48
      Align = alTop
      TabOrder = 0
      object lblConta: TLabel
        Left = 15
        Top = 16
        Width = 35
        Height = 15
        Caption = 'Conta:'
      end
      object cbbConta: TComboBox
        Left = 67
        Top = 13
        Width = 200
        Height = 23
        Style = csDropDownList
        TabOrder = 0
        OnChange = cbbContaChange
      end
    end
    object DBGrid1: TDBGrid
      Left = 1
      Top = 49
      Width = 646
      Height = 415
      Align = alClient
      DataSource = dtsLancamentos
      TabOrder = 1
      TitleFont.Charset = DEFAULT_CHARSET
      TitleFont.Color = clWindowText
      TitleFont.Height = -12
      TitleFont.Name = 'Segoe UI'
      TitleFont.Style = []
    end
    object pnlValores: TPanel
      Left = 1
      Top = 464
      Width = 646
      Height = 34
      Align = alBottom
      BevelOuter = bvNone
      TabOrder = 2
      object pnlReceitas: TPanel
        Left = 0
        Top = 0
        Width = 215
        Height = 34
        Align = alLeft
        BevelOuter = bvNone
        ParentBackground = False
        TabOrder = 0
        object lblReceitas: TLabel
          Left = 0
          Top = 0
          Width = 73
          Height = 34
          Align = alLeft
          Alignment = taCenter
          AutoSize = False
          Caption = 'Receitas:'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clCaptionText
          Font.Height = -11
          Font.Name = 'Segoe UI'
          Font.Style = []
          ParentFont = False
          Layout = tlCenter
          ExplicitHeight = 50
        end
        object lblReceitasValor: TLabel
          Left = 73
          Top = 0
          Width = 142
          Height = 34
          Align = alClient
          Alignment = taCenter
          AutoSize = False
          Caption = 'R$ 0,00'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = 5420123
          Font.Height = -16
          Font.Name = 'Segoe UI'
          Font.Style = [fsBold]
          ParentFont = False
          Layout = tlCenter
          ExplicitLeft = 104
          ExplicitTop = 30
          ExplicitWidth = 111
          ExplicitHeight = 20
        end
      end
      object pnlDespesas: TPanel
        Left = 215
        Top = 0
        Width = 216
        Height = 34
        Align = alLeft
        BevelOuter = bvNone
        ParentBackground = False
        TabOrder = 1
        object lblDespesas: TLabel
          Left = 0
          Top = 0
          Width = 73
          Height = 34
          Align = alLeft
          Alignment = taCenter
          AutoSize = False
          Caption = 'Despesas:'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clCaptionText
          Font.Height = -11
          Font.Name = 'Segoe UI'
          Font.Style = []
          ParentFont = False
          Layout = tlCenter
          ExplicitHeight = 50
        end
        object lblDespesasValor: TLabel
          Left = 73
          Top = 0
          Width = 143
          Height = 34
          Align = alClient
          Alignment = taCenter
          AutoSize = False
          Caption = 'R$ 0,00'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = 3749577
          Font.Height = -16
          Font.Name = 'Segoe UI'
          Font.Style = [fsBold]
          ParentFont = False
          Layout = tlCenter
          ExplicitLeft = 88
          ExplicitTop = 24
          ExplicitWidth = 128
          ExplicitHeight = 26
        end
      end
      object pnlSaldo: TPanel
        Left = 431
        Top = 0
        Width = 215
        Height = 34
        Align = alClient
        BevelOuter = bvNone
        ParentBackground = False
        TabOrder = 2
        object lblSaldo: TLabel
          Left = 0
          Top = 0
          Width = 58
          Height = 34
          Align = alLeft
          Alignment = taCenter
          AutoSize = False
          Caption = 'Saldo:'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clCaptionText
          Font.Height = -11
          Font.Name = 'Segoe UI'
          Font.Style = []
          ParentFont = False
          Layout = tlCenter
          ExplicitLeft = -6
        end
        object lblSaldoValor: TLabel
          Left = 58
          Top = 0
          Width = 157
          Height = 34
          Align = alClient
          Alignment = taCenter
          AutoSize = False
          Caption = 'R$ 0,00'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clCaptionText
          Font.Height = -16
          Font.Name = 'Segoe UI'
          Font.Style = [fsBold]
          ParentFont = False
          Layout = tlCenter
          ExplicitLeft = 64
          ExplicitTop = 30
          ExplicitWidth = 151
          ExplicitHeight = 20
        end
      end
    end
  end
  object cdsLancamentos: TClientDataSet
    Aggregates = <>
    Params = <>
    Left = 380
    Top = 304
    object cdsLancamentosId: TIntegerField
      FieldName = 'Id'
    end
    object cdsLancamentosIdConta: TIntegerField
      FieldName = 'IdConta'
    end
    object cdsLancamentosTipo: TStringField
      FieldName = 'Tipo'
    end
    object cdsLancamentosDescricao: TStringField
      FieldName = 'Descricao'
    end
    object cdsLancamentosValor: TFloatField
      FieldName = 'Valor'
    end
    object cdsLancamentosDataLancamento: TDateTimeField
      FieldName = 'DataLancamento'
    end
    object cdsLancamentosCriadoEm: TDateTimeField
      FieldName = 'CriadoEm'
    end
  end
  object dtsLancamentos: TDataSource
    DataSet = cdsLancamentos
    Left = 256
    Top = 304
  end
end
