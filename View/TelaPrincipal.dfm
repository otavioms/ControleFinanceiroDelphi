object frmTelaPrincipal: TfrmTelaPrincipal
  Left = 0
  Top = 0
  BorderIcons = [biSystemMenu, biMinimize]
  Caption = 'Controle financeiro - Lan'#231'amentos'
  ClientHeight = 564
  ClientWidth = 720
  Color = clWhite
  Font.Charset = DEFAULT_CHARSET
  Font.Color = 3554117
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
    Width = 720
    Height = 50
    Align = alTop
    BevelOuter = bvNone
    Color = 3554117
    ParentBackground = False
    TabOrder = 0
    object lblSeparadorBotoes: TLabel
      Left = 380
      Top = 8
      Width = 1
      Height = 34
      AutoSize = False
      Color = 5593960
      ParentColor = False
      Transparent = False
    end
    object pnlBotoesLancamentos: TPanel
      Left = 0
      Top = 0
      Width = 380
      Height = 50
      Align = alLeft
      BevelOuter = bvNone
      Color = 3554117
      ParentBackground = False
      TabOrder = 0
      object btnAdicionarLancamento: TButton
        Left = 8
        Top = 10
        Width = 110
        Height = 30
        Caption = 'Adicionar'
        Enabled = False
        TabOrder = 0
        OnClick = btnAdicionarLancamentoClick
      end
      object btnEditarLancamento: TButton
        Left = 124
        Top = 10
        Width = 80
        Height = 30
        Caption = 'Editar'
        Enabled = False
        TabOrder = 1
        OnClick = btnEditarLancamentoClick
      end
      object btnExcluir: TButton
        Left = 210
        Top = 10
        Width = 80
        Height = 30
        Caption = 'Excluir'
        Enabled = False
        TabOrder = 2
        OnClick = btnExcluirClick
      end
    end
    object pnlBotoesContas: TPanel
      Left = 380
      Top = 0
      Width = 340
      Height = 50
      Align = alClient
      BevelOuter = bvNone
      Color = 3554117
      ParentBackground = False
      TabOrder = 1
      object lblSeparadorCotacoes: TLabel
        Left = 104
        Top = 8
        Width = 1
        Height = 34
        AutoSize = False
        Color = 5593960
        ParentColor = False
        Transparent = False
      end
      object btnContas: TButton
        Left = 8
        Top = 10
        Width = 90
        Height = 30
        Caption = 'Contas'
        TabOrder = 0
        OnClick = btnContasClick
      end
      object btnCotacoes: TButton
        Left = 112
        Top = 10
        Width = 100
        Height = 30
        Caption = 'Cota'#231#245'es'
        TabOrder = 1
        OnClick = btnCotacoesClick
      end
    end
  end
  object pnlPrincipal: TPanel
    Left = 0
    Top = 50
    Width = 720
    Height = 514
    Align = alClient
    BevelOuter = bvNone
    Color = clWhite
    TabOrder = 1
    object pnlFiltros: TPanel
      Left = 0
      Top = 0
      Width = 720
      Height = 50
      Align = alTop
      BevelOuter = bvNone
      Color = clWhitesmoke
      TabOrder = 0
      object lblConta: TLabel
        Left = 16
        Top = 17
        Width = 35
        Height = 15
        Caption = 'Conta:'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = 3554117
        Font.Height = -12
        Font.Name = 'Segoe UI'
        Font.Style = []
        ParentFont = False
      end
      object lblContaInativa: TLabel
        Left = 263
        Top = 17
        Width = 88
        Height = 15
        Caption = #9888' Conta inativa'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = 3552969
        Font.Height = -12
        Font.Name = 'Segoe UI'
        Font.Style = [fsBold]
        ParentFont = False
        Visible = False
      end
      object lblFiltroDataDe: TLabel
        Left = 376
        Top = 17
        Width = 17
        Height = 13
        Caption = 'De:'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = 8947848
        Font.Height = -11
        Font.Name = 'Segoe UI'
        Font.Style = []
        ParentFont = False
      end
      object lblFiltroDataAte: TLabel
        Left = 508
        Top = 17
        Width = 20
        Height = 13
        Caption = 'At'#233':'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = 8947848
        Font.Height = -11
        Font.Name = 'Segoe UI'
        Font.Style = []
        ParentFont = False
      end
      object cbbConta: TComboBox
        Left = 60
        Top = 14
        Width = 195
        Height = 23
        Style = csDropDownList
        TabOrder = 0
        OnChange = cbbContaChange
      end
      object dtpFiltroDataDe: TDateTimePicker
        Left = 400
        Top = 13
        Width = 100
        Height = 23
        Date = 45658.000000000000000000
        Time = 45658.000000000000000000
        TabOrder = 1
        OnChange = dtpFiltroDataDeChange
      end
      object dtpFiltroDataAte: TDateTimePicker
        Left = 534
        Top = 13
        Width = 100
        Height = 23
        Date = 45658.000000000000000000
        Time = 45658.000000000000000000
        TabOrder = 2
        OnChange = dtpFiltroDataAteChange
      end
      object btnLimparFiltro: TButton
        Left = 642
        Top = 13
        Width = 68
        Height = 23
        Caption = 'Limpar'
        TabOrder = 3
        OnClick = btnLimparFiltroClick
      end
    end
    object grdLancamentos: TDBGrid
      Left = 0
      Top = 50
      Width = 720
      Height = 431
      Align = alClient
      BorderStyle = bsNone
      DataSource = dtsLancamentos
      ReadOnly = True
      TabOrder = 1
      TitleFont.Charset = DEFAULT_CHARSET
      TitleFont.Color = 3554117
      TitleFont.Height = -12
      TitleFont.Name = 'Segoe UI'
      TitleFont.Style = []
      OnDrawColumnCell = grdLancamentosDrawColumnCell
      Columns = <
        item
          Expanded = False
          FieldName = 'Tipo'
          Title.Color = 3554117
          Width = 80
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'Descricao'
          Title.Caption = 'Descri'#231#227'o'
          Title.Color = 3554117
          Width = 346
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'Valor'
          Title.Color = 3554117
          Width = 149
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'DataLancamento'
          Title.Caption = 'Data'
          Title.Color = 3554117
          Visible = True
        end>
    end
    object pnlValores: TPanel
      Left = 0
      Top = 481
      Width = 720
      Height = 33
      Align = alBottom
      BevelOuter = bvNone
      Color = clWhitesmoke
      TabOrder = 2
      object pnlSaldoInicial: TPanel
        Left = 0
        Top = 0
        Width = 180
        Height = 33
        Align = alLeft
        BevelOuter = bvNone
        Color = clWhitesmoke
        ParentBackground = False
        TabOrder = 0
        object lblSaldoInicialTitulo: TLabel
          Left = 0
          Top = 0
          Width = 76
          Height = 33
          Align = alLeft
          Alignment = taCenter
          AutoSize = False
          Caption = 'Saldo inicial:'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = 8947848
          Font.Height = -11
          Font.Name = 'Segoe UI'
          Font.Style = []
          ParentFont = False
          Layout = tlCenter
        end
        object lblSaldoInicialValor: TLabel
          Left = 76
          Top = 0
          Width = 104
          Height = 33
          Align = alClient
          Alignment = taCenter
          AutoSize = False
          Caption = 'R$ 0,00'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = 3554117
          Font.Height = -14
          Font.Name = 'Segoe UI'
          Font.Style = [fsBold]
          ParentFont = False
          Layout = tlCenter
        end
      end
      object pnlReceitas: TPanel
        Left = 180
        Top = 0
        Width = 180
        Height = 33
        Align = alLeft
        BevelOuter = bvNone
        Color = clWhitesmoke
        ParentBackground = False
        TabOrder = 1
        object lblReceitas: TLabel
          Left = 0
          Top = 0
          Width = 60
          Height = 33
          Align = alLeft
          Alignment = taCenter
          AutoSize = False
          Caption = 'Receitas:'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = 8947848
          Font.Height = -11
          Font.Name = 'Segoe UI'
          Font.Style = []
          ParentFont = False
          Layout = tlCenter
        end
        object lblReceitasValor: TLabel
          Left = 60
          Top = 0
          Width = 120
          Height = 33
          Align = alClient
          Alignment = taCenter
          AutoSize = False
          Caption = 'R$ 0,00'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = 5413694
          Font.Height = -14
          Font.Name = 'Segoe UI'
          Font.Style = [fsBold]
          ParentFont = False
          Layout = tlCenter
        end
      end
      object pnlDespesas: TPanel
        Left = 360
        Top = 0
        Width = 180
        Height = 33
        Align = alLeft
        BevelOuter = bvNone
        Color = clWhitesmoke
        ParentBackground = False
        TabOrder = 2
        object lblDespesas: TLabel
          Left = 0
          Top = 0
          Width = 62
          Height = 33
          Align = alLeft
          Alignment = taCenter
          AutoSize = False
          Caption = 'Despesas:'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = 8947848
          Font.Height = -11
          Font.Name = 'Segoe UI'
          Font.Style = []
          ParentFont = False
          Layout = tlCenter
        end
        object lblDespesasValor: TLabel
          Left = 62
          Top = 0
          Width = 118
          Height = 33
          Align = alClient
          Alignment = taCenter
          AutoSize = False
          Caption = 'R$ 0,00'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = 1381831
          Font.Height = -14
          Font.Name = 'Segoe UI'
          Font.Style = [fsBold]
          ParentFont = False
          Layout = tlCenter
        end
      end
      object pnlSaldo: TPanel
        Left = 540
        Top = 0
        Width = 180
        Height = 33
        Align = alClient
        BevelOuter = bvNone
        Color = clWhitesmoke
        ParentBackground = False
        TabOrder = 3
        object lblSaldo: TLabel
          Left = 0
          Top = 0
          Width = 48
          Height = 33
          Align = alLeft
          Alignment = taCenter
          AutoSize = False
          Caption = 'Saldo:'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = 8947848
          Font.Height = -11
          Font.Name = 'Segoe UI'
          Font.Style = []
          ParentFont = False
          Layout = tlCenter
        end
        object lblSaldoValor: TLabel
          Left = 48
          Top = 0
          Width = 132
          Height = 33
          Align = alClient
          Alignment = taCenter
          AutoSize = False
          Caption = 'R$ 0,00'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = 3554117
          Font.Height = -14
          Font.Name = 'Segoe UI'
          Font.Style = [fsBold]
          ParentFont = False
          Layout = tlCenter
        end
      end
    end
  end
  object cdsLancamentos: TClientDataSet
    Aggregates = <>
    Params = <>
    Left = 420
    Top = 320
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
      Size = 255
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
    Left = 300
    Top = 320
  end
end
