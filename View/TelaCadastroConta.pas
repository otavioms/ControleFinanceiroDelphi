unit TelaCadastroConta;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.ExtCtrls, Vcl.StdCtrls;

type
  TfrmTelaCadastroConta = class(TForm)
    pnlBotoes: TPanel;
    btnCancelar: TButton;
    btnOk: TButton;
    pnlPrincipal: TPanel;
    lblNome: TLabel;
    lblNumero: TLabel;
    edtNome: TEdit;
    edtNumero: TEdit;
    lblSaldoInicial: TLabel;
    edtSaldoInicial: TEdit;
    chkContaAtiva: TCheckBox;
    procedure btnOkClick(Sender: TObject);
    procedure edtSaldoInicialKeyPress(Sender: TObject; var Key: Char);
    procedure edtSaldoInicialExit(Sender: TObject);
    procedure edtSaldoInicialEnter(Sender: TObject);
  private
    function ObterValorSaldoInicial: Double;
  public
    property ValorSaldoInicial: Double read ObterValorSaldoInicial;
  end;

var
  frmTelaCadastroConta: TfrmTelaCadastroConta;

implementation

{$R *.dfm}

function TfrmTelaCadastroConta.ObterValorSaldoInicial: Double;
var
  TextoLimpo: string;
begin
  TextoLimpo := StringReplace(edtSaldoInicial.Text, 'R$ ', '', []);
  TextoLimpo := StringReplace(TextoLimpo, '.', '', [rfReplaceAll]);
  TextoLimpo := StringReplace(TextoLimpo, ',', FormatSettings.DecimalSeparator, []);
  Result := StrToFloatDef(TextoLimpo, 0);
end;

procedure TfrmTelaCadastroConta.edtSaldoInicialKeyPress(Sender: TObject; var Key: Char);
var
  TextoAtual: string;
begin
  if not (Key in ['0'..'9', ',', #8]) then
    Key := #0;
  TextoAtual := StringReplace(edtSaldoInicial.Text, 'R$ ', '', []);
  if (Key = ',') and (Pos(',', TextoAtual) > 0) then
    Key := #0;
end;

procedure TfrmTelaCadastroConta.edtSaldoInicialEnter(Sender: TObject);
var
  Valor: Double;
  TextoLimpo: string;
begin
  TextoLimpo := StringReplace(edtSaldoInicial.Text, 'R$ ', '', []);
  TextoLimpo := StringReplace(TextoLimpo, '.', '', [rfReplaceAll]);
  TextoLimpo := StringReplace(TextoLimpo, ',', FormatSettings.DecimalSeparator, []);
  Valor := StrToFloatDef(TextoLimpo, 0);
  if Valor = 0 then
    edtSaldoInicial.Text := ''
  else
    edtSaldoInicial.Text := StringReplace(FloatToStr(Valor), '.', ',', [rfReplaceAll]);
end;

procedure TfrmTelaCadastroConta.edtSaldoInicialExit(Sender: TObject);
var
  Valor: Double;
  TextoLimpo: string;
begin
  TextoLimpo := Trim(edtSaldoInicial.Text);
  if TextoLimpo = '' then
  begin
    edtSaldoInicial.Text := 'R$ 0,00';
    Exit;
  end;
  TextoLimpo := StringReplace(TextoLimpo, '.', '', [rfReplaceAll]);
  TextoLimpo := StringReplace(TextoLimpo, ',', FormatSettings.DecimalSeparator, []);
  Valor := StrToFloatDef(TextoLimpo, 0);
  edtSaldoInicial.Text := FormatFloat('"R$" #,##0.00', Valor);
end;

procedure TfrmTelaCadastroConta.btnOkClick(Sender: TObject);
var
  TextoLimpo: string;
begin
  if Trim(edtNome.Text) = '' then
  begin
    ShowMessage('Informe o nome da conta.');
    edtNome.SetFocus;
    Exit;
  end;

  if Trim(edtNumero.Text) = '' then
  begin
    ShowMessage('Informe o n' + #250 + 'mero da conta.');
    edtNumero.SetFocus;
    Exit;
  end;

  TextoLimpo := StringReplace(edtSaldoInicial.Text, 'R$ ', '', []);
  TextoLimpo := StringReplace(TextoLimpo, '.', '', [rfReplaceAll]);
  TextoLimpo := StringReplace(TextoLimpo, ',', FormatSettings.DecimalSeparator, []);
  if (TextoLimpo <> '') and (StrToFloatDef(TextoLimpo, -1) < 0) then
  begin
    ShowMessage('Saldo inicial inv' + #225 + 'lido.');
    edtSaldoInicial.SetFocus;
    Exit;
  end;

  ModalResult := mrOk;
end;

end.
