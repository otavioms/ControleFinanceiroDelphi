object frmTelaCadastroConta: TfrmTelaCadastroConta
  Left = 0
  Top = 0
  BorderStyle = bsDialog
  Caption = 'Cadastro de conta'
  ClientHeight = 196
  ClientWidth = 420
  Color = clWhite
  Font.Charset = DEFAULT_CHARSET
  Font.Color = $00363B45
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  Position = poScreenCenter
  TextHeight = 15
  object pnlBotoes: TPanel
    Left = 0
    Top = 137
    Width = 420
    Height = 59
    Align = alBottom
    BevelOuter = bvNone
    Color = $00F5F5F5
    ParentBackground = False
    TabOrder = 0
    DesignSize = (
      420
      59)
    object btnCancelar: TButton
      Left = 218
      Top = 16
      Width = 90
      Height = 28
      Anchors = [akRight, akBottom]
      Caption = 'Cancelar'
      ModalResult = 2
      TabOrder = 0
    end
    object btnOk: TButton
      Left = 314
      Top = 16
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
    Width = 420
    Height = 137
    Align = alClient
    BevelOuter = bvNone
    Color = clWhite
    TabOrder = 1
    object lblNome: TLabel
      Left = 16
      Top = 14
      Width = 85
      Height = 15
      Caption = 'Nome da conta:'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = $00888888
      Font.Height = -11
      Font.Name = 'Segoe UI'
      Font.Style = []
      ParentFont = False
    end
    object lblNumero: TLabel
      Left = 16
      Top = 72
      Width = 96
      Height = 15
      Caption = 'N'#250'mero da conta:'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = $00888888
      Font.Height = -11
      Font.Name = 'Segoe UI'
      Font.Style = []
      ParentFont = False
    end
    object lblSaldoInicial: TLabel
      Left = 227
      Top = 72
      Width = 100
      Height = 15
      Caption = 'Saldo inicial (R$):'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = $00888888
      Font.Height = -11
      Font.Name = 'Segoe UI'
      Font.Style = []
      ParentFont = False
    end
    object edtNome: TEdit
      Left = 16
      Top = 33
      Width = 271
      Height = 26
      BorderStyle = bsSingle
      Ctl3D = False
      MaxLength = 200
      ParentCtl3D = False
      TabOrder = 0
    end
    object edtNumero: TEdit
      Left = 16
      Top = 91
      Width = 195
      Height = 26
      Ctl3D = False
      MaxLength = 30
      ParentCtl3D = False
      TabOrder = 1
    end
    object edtSaldoInicial: TEdit
      Left = 227
      Top = 91
      Width = 145
      Height = 26
      Ctl3D = False
      ParentCtl3D = False
      Text = 'R$ 0,00'
      TabOrder = 2
      OnEnter = edtSaldoInicialEnter
      OnExit = edtSaldoInicialExit
      OnKeyPress = edtSaldoInicialKeyPress
    end
    object chkContaAtiva: TCheckBox
      Left = 307
      Top = 37
      Width = 90
      Height = 17
      Caption = 'Conta ativa'
      Enabled = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = $00363B45
      Font.Height = -12
      Font.Name = 'Segoe UI'
      Font.Style = []
      ParentFont = False
      TabOrder = 3
    end
  end
end
