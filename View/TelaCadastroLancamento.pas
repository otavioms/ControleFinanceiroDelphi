unit TelaCadastroLancamento;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, Vcl.ExtCtrls, Vcl.ComCtrls;

type
  TfrmTelaCadastroLancamento = class(TForm)
    pnlBotoes: TPanel;
    pnlPrincipal: TPanel;
    btnCancelar: TButton;
    btnOk: TButton;
    lblTipo: TLabel;
    edtDescricao: TEdit;
    lblDescricao: TLabel;
    edtValor: TEdit;
    lblValor: TLabel;
    cbbTipo: TComboBox;
    lblData: TLabel;
    edtLancamentoData: TDateTimePicker;
    procedure FormCreate(Sender: TObject);
    procedure btnOkClick(Sender: TObject);
    procedure edtValorKeyPress(Sender: TObject; var Key: Char);
    procedure edtValorEnter(Sender: TObject);
    procedure edtValorExit(Sender: TObject);
  private
    function ObterValor: Double;
  public
    property Valor: Double read ObterValor;
  end;

var
  frmTelaCadastroLancamento: TfrmTelaCadastroLancamento;

implementation

{$R *.dfm}

function TfrmTelaCadastroLancamento.ObterValor: Double;
var
  TextoLimpo: string;
begin
  TextoLimpo := StringReplace(edtValor.Text, 'R$ ', '', []);
  TextoLimpo := StringReplace(TextoLimpo, '.', '', [rfReplaceAll]);
  TextoLimpo := StringReplace(TextoLimpo, ',', FormatSettings.DecimalSeparator, []);
  Result := StrToFloatDef(TextoLimpo, 0);
end;

procedure TfrmTelaCadastroLancamento.FormCreate(Sender: TObject);
begin
  edtLancamentoData.Date := Trunc(Now);
end;

procedure TfrmTelaCadastroLancamento.edtValorKeyPress(Sender: TObject; var Key: Char);
var
  TextoAtual: string;
begin
  if not (Key in ['0'..'9', ',', #8]) then
    Key := #0;
  TextoAtual := StringReplace(edtValor.Text, 'R$ ', '', []);
  if (Key = ',') and (Pos(',', TextoAtual) > 0) then
    Key := #0;
end;

procedure TfrmTelaCadastroLancamento.edtValorEnter(Sender: TObject);
var
  ValorNumerico: Double;
  TextoLimpo: string;
begin
  TextoLimpo := StringReplace(edtValor.Text, 'R$ ', '', []);
  TextoLimpo := StringReplace(TextoLimpo, '.', '', [rfReplaceAll]);
  TextoLimpo := StringReplace(TextoLimpo, ',', FormatSettings.DecimalSeparator, []);
  ValorNumerico := StrToFloatDef(TextoLimpo, 0);
  if ValorNumerico = 0 then
    edtValor.Text := ''
  else
    edtValor.Text := StringReplace(FloatToStr(ValorNumerico), '.', ',', [rfReplaceAll]);
end;

procedure TfrmTelaCadastroLancamento.edtValorExit(Sender: TObject);
var
  ValorNumerico: Double;
  TextoLimpo: string;
begin
  TextoLimpo := Trim(edtValor.Text);
  if TextoLimpo = '' then
  begin
    edtValor.Text := 'R$ 0,00';
    Exit;
  end;
  TextoLimpo := StringReplace(TextoLimpo, '.', '', [rfReplaceAll]);
  TextoLimpo := StringReplace(TextoLimpo, ',', FormatSettings.DecimalSeparator, []);
  ValorNumerico := StrToFloatDef(TextoLimpo, 0);
  edtValor.Text := FormatFloat('"R$" #,##0.00', ValorNumerico);
end;

procedure TfrmTelaCadastroLancamento.btnOkClick(Sender: TObject);
begin
  if cbbTipo.ItemIndex < 0 then
  begin
    ShowMessage('Selecione o tipo do lan' + #231 + 'amento.');
    cbbTipo.SetFocus;
    Exit;
  end;

  if Trim(edtDescricao.Text) = '' then
  begin
    ShowMessage('Informe a descri' + #231 + #227 + 'o do lan' + #231 + 'amento.');
    edtDescricao.SetFocus;
    Exit;
  end;

  if Valor <= 0 then
  begin
    ShowMessage('Informe um valor maior que zero.');
    edtValor.SetFocus;
    Exit;
  end;

  ModalResult := mrOk;
end;

end.
