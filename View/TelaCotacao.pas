unit TelaCotacao;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.ExtCtrls, Vcl.StdCtrls,
  Controller.Cotacao,
  Model.Cotacao;

type
  TfrmTelaCotacao = class(TForm)
    pnlEntrada: TPanel;
    pnlResultado: TPanel;
    lblValor: TLabel;
    edtValor: TEdit;
    lblMoedaOrigem: TLabel;
    cbbMoedaOrigem: TComboBox;
    lblMoedaDestino: TLabel;
    cbbMoedaDestino: TComboBox;
    btnConsultar: TButton;
    pnlNomeMoeda: TPanel;
    lblNomeMoedaTitulo: TLabel;
    lblNomeMoedaValor: TLabel;
    pnlCompra: TPanel;
    lblCompraTitulo: TLabel;
    lblCompraValor: TLabel;
    pnlVenda: TPanel;
    lblVendaTitulo: TLabel;
    lblVendaValor: TLabel;
    pnlVariacao: TPanel;
    lblVariacaoTitulo: TLabel;
    lblVariacaoValor: TLabel;
    pnlConvertido: TPanel;
    lblConvertidoTitulo: TLabel;
    lblConvertidoValor: TLabel;
    lblAtualizadoEm: TLabel;
    procedure FormCreate(Sender: TObject);
    procedure FormDestroy(Sender: TObject);
    procedure btnConsultarClick(Sender: TObject);
    procedure edtValorKeyPress(Sender: TObject; var Key: Char);
    procedure edtValorEnter(Sender: TObject);
    procedure edtValorExit(Sender: TObject);
    procedure cbbMoedaOrigemChange(Sender: TObject);
  private
    FController: TCotacaoController;
    procedure PopularListaMoedas(Combobox: TComboBox);
    procedure ExibirResultado(Cotacao: TCotacaoModel; ValorOrigem: Double);
    procedure LimparResultado;
    function ObterValorOrigem: Double;
    function ObterSiglaMoeda(Combobox: TComboBox): string;
    function ObterSufixoValor: string;
  public
  end;

var
  frmTelaCotacao: TfrmTelaCotacao;

implementation

{$R *.dfm}

uses
  Factory.Aplicacao;

procedure TfrmTelaCotacao.PopularListaMoedas(Combobox: TComboBox);
begin
  Combobox.Items.Clear;
  Combobox.Items.AddObject('Real brasileiro (BRL)', TObject(PChar('BRL')));
  Combobox.Items.AddObject('D' + #243 + 'lar americano (USD)', TObject(PChar('USD')));
  Combobox.Items.AddObject('Euro (EUR)', TObject(PChar('EUR')));
  Combobox.Items.AddObject('Libra esterlina (GBP)', TObject(PChar('GBP')));
  Combobox.Items.AddObject('Peso argentino (ARS)', TObject(PChar('ARS')));
  Combobox.Items.AddObject('D' + #243 + 'lar canadense (CAD)', TObject(PChar('CAD')));
  Combobox.Items.AddObject('Franco su' + #237 + #231 + 'o (CHF)', TObject(PChar('CHF')));
  Combobox.Items.AddObject('Iene japon' + #234 + 's (JPY)', TObject(PChar('JPY')));
  Combobox.Items.AddObject('Yuan chin' + #234 + 's (CNY)', TObject(PChar('CNY')));
  Combobox.Items.AddObject('D' + #243 + 'lar australiano (AUD)', TObject(PChar('AUD')));
end;

procedure TfrmTelaCotacao.FormCreate(Sender: TObject);
begin
  FController := TAplicacaoFactory.CriarCotacaoController;
  PopularListaMoedas(cbbMoedaOrigem);
  PopularListaMoedas(cbbMoedaDestino);
  cbbMoedaOrigem.ItemIndex := 0;
  cbbMoedaDestino.ItemIndex := 1;
  LimparResultado;
end;

procedure TfrmTelaCotacao.FormDestroy(Sender: TObject);
begin
  FController.Free;
end;

function TfrmTelaCotacao.ObterSiglaMoeda(Combobox: TComboBox): string;
begin
  Result := '';
  if Combobox.ItemIndex >= 0 then
    Result := string(PChar(Combobox.Items.Objects[Combobox.ItemIndex]));
end;

function TfrmTelaCotacao.ObterSufixoValor: string;
begin
  Result := ObterSiglaMoeda(cbbMoedaOrigem);
  if Result = '' then
    Result := '?';
end;

function TfrmTelaCotacao.ObterValorOrigem: Double;
var
  TextoLimpo: string;
begin
  TextoLimpo := edtValor.Text;
  TextoLimpo := StringReplace(TextoLimpo, '.', '', [rfReplaceAll]);
  TextoLimpo := StringReplace(TextoLimpo, ',', FormatSettings.DecimalSeparator, []);
  Result := StrToFloatDef(TextoLimpo, 0);
end;

procedure TfrmTelaCotacao.cbbMoedaOrigemChange(Sender: TObject);
begin
  edtValor.Text := '';
  lblValor.Caption := 'Valor em ' + ObterSufixoValor + ':';
  LimparResultado;
end;

procedure TfrmTelaCotacao.edtValorKeyPress(Sender: TObject; var Key: Char);
begin
  if not (Key in ['0'..'9', ',', #8]) then
    Key := #0;
  if (Key = ',') and (Pos(',', edtValor.Text) > 0) then
    Key := #0;
end;

procedure TfrmTelaCotacao.edtValorEnter(Sender: TObject);
var
  ValorNumerico: Double;
begin
  ValorNumerico := ObterValorOrigem;
  if ValorNumerico = 0 then
    edtValor.Text := ''
  else
    edtValor.Text := StringReplace(FloatToStr(ValorNumerico), '.', ',', [rfReplaceAll]);
end;

procedure TfrmTelaCotacao.edtValorExit(Sender: TObject);
var
  ValorNumerico: Double;
begin
  if Trim(edtValor.Text) = '' then
  begin
    edtValor.Text := '0,00';
    Exit;
  end;
  ValorNumerico := ObterValorOrigem;
  edtValor.Text := FormatFloat('#,##0.00', ValorNumerico);
end;

procedure TfrmTelaCotacao.LimparResultado;
begin
  lblNomeMoedaValor.Caption := '-';
  lblCompraValor.Caption := '-';
  lblVendaValor.Caption := '-';
  lblVariacaoValor.Caption := '-';
  lblConvertidoValor.Caption := '-';
  lblAtualizadoEm.Caption := '';
  lblVariacaoValor.Font.Color := clCaptionText;
end;

procedure TfrmTelaCotacao.ExibirResultado(Cotacao: TCotacaoModel; ValorOrigem: Double);
var
  SiglaDestino: string;
  ValorConvertido: Double;
begin
  SiglaDestino := Cotacao.MoedaDestino;

  lblNomeMoedaValor.Caption := Cotacao.NomeMoeda;
  lblCompraValor.Caption := FormatFloat('#,##0.0000', Cotacao.ValorCompra) + ' ' + SiglaDestino;
  lblVendaValor.Caption := FormatFloat('#,##0.0000', Cotacao.ValorVenda) + ' ' + SiglaDestino;

  lblVariacaoValor.Caption := FormatFloat('0.00"%"', Abs(Cotacao.Variacao));
  if Cotacao.Variacao > 0 then
  begin
    lblVariacaoValor.Caption := '+' + lblVariacaoValor.Caption;
    lblVariacaoValor.Font.Color := $0052B45B;
  end
  else if Cotacao.Variacao < 0 then
  begin
    lblVariacaoValor.Caption := '-' + lblVariacaoValor.Caption;
    lblVariacaoValor.Font.Color := $003936C9;
  end
  else
    lblVariacaoValor.Font.Color := clCaptionText;

  if ValorOrigem > 0 then
  begin
    ValorConvertido := ValorOrigem * Cotacao.ValorCompra;
    lblConvertidoValor.Caption := FormatFloat('#,##0.0000', ValorConvertido) + ' ' + SiglaDestino;
  end
  else
    lblConvertidoValor.Caption := '-';

  lblAtualizadoEm.Caption := 'Atualizado em: ' + FormatDateTime('dd/mm/yyyy hh:nn:ss', Cotacao.DataConsulta);
end;

procedure TfrmTelaCotacao.btnConsultarClick(Sender: TObject);
var
  Cotacao: TCotacaoModel;
  MoedaOrigem: string;
  MoedaDestino: string;
  ValorOrigem: Double;
begin
  if cbbMoedaOrigem.ItemIndex < 0 then
  begin
    ShowMessage('Selecione a moeda de origem.');
    cbbMoedaOrigem.SetFocus;
    Exit;
  end;

  if cbbMoedaDestino.ItemIndex < 0 then
  begin
    ShowMessage('Selecione a moeda de destino.');
    cbbMoedaDestino.SetFocus;
    Exit;
  end;

  MoedaOrigem := ObterSiglaMoeda(cbbMoedaOrigem);
  MoedaDestino := ObterSiglaMoeda(cbbMoedaDestino);

  if MoedaOrigem = MoedaDestino then
  begin
    ShowMessage('Selecione moedas diferentes para origem e destino.');
    Exit;
  end;

  ValorOrigem := ObterValorOrigem;

  btnConsultar.Enabled := False;
  btnConsultar.Caption := 'Consultando...';
  LimparResultado;
  Application.ProcessMessages;

  try
    Cotacao := FController.ConsultarCotacao(MoedaOrigem, MoedaDestino);
    try
      ExibirResultado(Cotacao, ValorOrigem);
    finally
      Cotacao.Free;
    end;
  except
    on Erro: Exception do
      ShowMessage(Erro.Message);
  end;

  btnConsultar.Enabled := True;
  btnConsultar.Caption := 'Consultar';
end;

end.
