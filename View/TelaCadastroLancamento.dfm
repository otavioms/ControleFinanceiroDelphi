object frmTelaCadastroLancamento: TfrmTelaCadastroLancamento
  Left = 0
  Top = 0
  BorderStyle = bsDialog
  Caption = 'Cadastro de lan'#231'amento'
  ClientHeight = 265
  ClientWidth = 300
  Color = clWhite
  Font.Charset = DEFAULT_CHARSET
  Font.Color = $00363B45
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  OnCreate = FormCreate
  Position = poScreenCenter
  TextHeight = 15
  object pnlBotoes: TPanel
    Left = 0
    Top = 200
    Width = 300
    Height = 65
    Align = alBottom
    BevelOuter = bvNone
    Color = $00F5F5F5
    ParentBackground = False
    TabOrder = 0
    DesignSize = (
      300
      65)
    object btnCancelar: TButton
      Left = 98
      Top = 18
      Width = 90
      Height = 28
      Anchors = [akRight, akBottom]
      Caption = 'Cancelar'
      ModalResult = 2
      TabOrder = 0
    end
    object btnOk: TButton
      Left = 194
      Top = 18
      Width = 90
      Height = 28
      Anchors = [akRight, akBottom]
      Caption = 'OK'
      TabOrder = 1
      OnClick = btnOkClick
    end
  end
  object pnlPrincipal: TPanel
    Left = 0
    Top = 0
    Width = 300
    Height = 200
    Align = alClient
    BevelOuter = bvNone
    Color = clWhite
    TabOrder = 1
    object lblTipo: TLabel
      Left = 16
      Top = 14
      Width = 27
      Height = 15
      Caption = 'Tipo:'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = $00888888
      Font.Height = -11
      Font.Name = 'Segoe UI'
      Font.Style = []
      ParentFont = False
    end
    object lblDescricao: TLabel
      Left = 16
      Top = 70
      Width = 54
      Height = 15
      Caption = 'Descri'#231#227'o:'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = $00888888
      Font.Height = -11
      Font.Name = 'Segoe UI'
      Font.Style = []
      ParentFont = False
    end
    object lblValor: TLabel
      Left = 16
      Top = 124
      Width = 55
      Height = 15
      Caption = 'Valor (R$):'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = $00888888
      Font.Height = -11
      Font.Name = 'Segoe UI'
      Font.Style = []
      ParentFont = False
    end
    object lblData: TLabel
      Left = 155
      Top = 124
      Width = 109
      Height = 15
      Caption = 'Data de lan'#231'amento:'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = $00888888
      Font.Height = -11
      Font.Name = 'Segoe UI'
      Font.Style = []
      ParentFont = False
    end
    object edtDescricao: TEdit
      Left = 16
      Top = 91
      Width = 253
      Height = 26
      Ctl3D = False
      MaxLength = 255
      ParentCtl3D = False
      TabOrder = 0
    end
    object edtValor: TEdit
      Left = 16
      Top = 145
      Width = 121
      Height = 26
      Ctl3D = False
      ParentCtl3D = False
      Text = 'R$ 0,00'
      TabOrder = 1
      OnEnter = edtValorEnter
      OnExit = edtValorExit
      OnKeyPress = edtValorKeyPress
    end
    object cbbTipo: TComboBox
      Left = 16
      Top = 35
      Width = 130
      Height = 23
      Style = csDropDownList
      TabOrder = 2
      Items.Strings = (
        'Receita'
        'Despesa')
    end
    object edtLancamentoData: TDateTimePicker
      Left = 155
      Top = 145
      Width = 114
      Height = 23
      TabOrder = 3
    end
  end
end
