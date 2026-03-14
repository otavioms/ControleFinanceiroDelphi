object frmTelaContas: TfrmTelaContas
  Left = 0
  Top = 0
  BorderStyle = bsDialog
  Caption = 'Contas'
  ClientHeight = 441
  ClientWidth = 562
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
    Width = 562
    Height = 50
    Align = alTop
    BevelOuter = bvNone
    Color = 3554117
    ParentBackground = False
    TabOrder = 0
    object btnAdicionar: TButton
      Left = 8
      Top = 10
      Width = 90
      Height = 30
      Caption = 'Adicionar'
      TabOrder = 0
      OnClick = btnAdicionarClick
    end
    object btnEditar: TButton
      Left = 104
      Top = 10
      Width = 75
      Height = 30
      Caption = 'Editar'
      Enabled = False
      TabOrder = 1
      OnClick = btnEditarClick
    end
    object btnExcluir: TButton
      Left = 185
      Top = 10
      Width = 75
      Height = 30
      Caption = 'Excluir'
      Enabled = False
      TabOrder = 2
      OnClick = btnExcluirClick
    end
  end
  object pnlContas: TPanel
    Left = 0
    Top = 50
    Width = 562
    Height = 391
    Align = alClient
    BevelOuter = bvNone
    Color = clWhite
    TabOrder = 1
    object grdContas: TDBGrid
      Left = 0
      Top = 0
      Width = 562
      Height = 391
      Align = alClient
      BorderStyle = bsNone
      DataSource = dtsContas
      ReadOnly = True
      TabOrder = 0
      TitleFont.Charset = DEFAULT_CHARSET
      TitleFont.Color = 3554117
      TitleFont.Height = -12
      TitleFont.Name = 'Segoe UI'
      TitleFont.Style = []
      OnCellClick = grdContasCellClick
      OnDrawColumnCell = grdContasDrawColumnCell
      Columns = <
        item
          Expanded = False
          FieldName = 'Nome'
          Title.Color = 3554117
          Width = 242
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'NumeroConta'
          Title.Caption = 'N'#250'mero da conta'
          Title.Color = 3554117
          Width = 116
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'SaldoInicial'
          Title.Caption = 'Saldo inicial'
          Title.Color = 3554117
          Width = 114
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'Ativo'
          Title.Caption = 'Ativa'
          Title.Color = 3554117
          Width = 55
          Visible = True
        end>
    end
  end
  object cdsContas: TClientDataSet
    Aggregates = <>
    Params = <>
    Left = 200
    Top = 208
    object cdsContasId: TIntegerField
      FieldName = 'Id'
    end
    object cdsContasNome: TStringField
      FieldName = 'Nome'
      Size = 200
    end
    object cdsContasNumeroConta: TStringField
      FieldName = 'NumeroConta'
      Size = 30
    end
    object cdsContasSaldoInicial: TFloatField
      FieldName = 'SaldoInicial'
    end
    object cdsContasAtivo: TBooleanField
      FieldName = 'Ativo'
    end
    object cdsContasCriadoEm: TDateTimeField
      FieldName = 'CriadoEm'
    end
  end
  object dtsContas: TDataSource
    DataSet = cdsContas
    Left = 112
    Top = 208
  end
end
