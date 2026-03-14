unit TelaPrincipalNova;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, Vcl.ExtCtrls, Data.DB,
  Vcl.Grids, Vcl.DBGrids, Datasnap.DBClient,
  Model.Conta,
  Model.Lancamento,
  Controller.Conta,
  Controller.Lancamento,
  Generics.Collections;

type
  TfrmTelaPrincipalNovo = class(TForm)
    pnlBotoes: TPanel;
    pnlPrincipal: TPanel;
    btnAdicionarLancamento: TButton;
    btnEditarLancamento: TButton;
    btnExcluir: TButton;
    btnContas: TButton;
    pnlFiltros: TPanel;
    DBGrid1: TDBGrid;
    pnlValores: TPanel;
    cbbConta: TComboBox;
    pnlReceitas: TPanel;
    lblReceitas: TLabel;
    lblReceitasValor: TLabel;
    pnlDespesas: TPanel;
    lblDespesas: TLabel;
    lblDespesasValor: TLabel;
    pnlSaldo: TPanel;
    lblSaldo: TLabel;
    lblSaldoValor: TLabel;
    lblConta: TLabel;
    cdsLancamentos: TClientDataSet;
    cdsLancamentosId: TIntegerField;
    cdsLancamentosIdConta: TIntegerField;
    cdsLancamentosTipo: TStringField;
    cdsLancamentosDescricao: TStringField;
    cdsLancamentosValor: TFloatField;
    cdsLancamentosDataLancamento: TDateTimeField;
    cdsLancamentosCriadoEm: TDateTimeField;
    dtsLancamentos: TDataSource;
    procedure FormCreate(Sender: TObject);
    procedure FormDestroy(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure cbbContaChange(Sender: TObject);
    procedure btnAdicionarLancamentoClick(Sender: TObject);
    procedure btnEditarLancamentoClick(Sender: TObject);
    procedure btnExcluirClick(Sender: TObject);
    procedure btnContasClick(Sender: TObject);
    procedure cdsLancamentosAfterPost(DataSet: TDataSet);
    procedure cdsLancamentosAfterDelete(DataSet: TDataSet);
  private
    FContaController: TContaController;
    FLancamentoController: TLancamentoController;                         FContas: TObjectList<TContaModel>;
    function ObterContaSelecionada: TContaModel;
    procedure CarregarContas;
    procedure CarregarLancamentosDaConta(IdConta: Integer);
    procedure AtualizarTotais;
    procedure AtualizarBotoes;
  public
  end;

var
  frmTelaPrincipalNovo: TfrmTelaPrincipalNovo;

implementation

{$R *.dfm}

uses
  Factory.Conta,
  TelaCadastroLancamento,
  TelaContas;

procedure TfrmTelaPrincipalNovo.FormCreate(Sender: TObject);
begin
  FContaController := TContaController.Create(TContaFactory.CriarContaService);
  FLancamentoController := TLancamentoController.Create(TContaFactory.CriarLancamentoService);
  FContas := TObjectList<TContaModel>.Create;
  cdsLancamentos.CreateDataSet;
  cdsLancamentos.AfterPost := cdsLancamentosAfterPost;
  cdsLancamentos.AfterDelete := cdsLancamentosAfterDelete;
end;

procedure TfrmTelaPrincipalNovo.FormDestroy(Sender: TObject);
begin
  FContaController.Free;
  FLancamentoController.Free;
  FContas.Free;
end;

procedure TfrmTelaPrincipalNovo.FormShow(Sender: TObject);
begin
  CarregarContas;
end;

procedure TfrmTelaPrincipalNovo.CarregarContas;
var
  ContaAnteriorId: Integer;
  Conta: TContaModel;
begin
  ContaAnteriorId := 0;
  if cbbConta.ItemIndex >= 0 then
  begin
    Conta := ObterContaSelecionada;
    if Assigned(Conta) then
      ContaAnteriorId := Conta.Id;
  end;

  FContas.Free;
  FContas := FContaController.ObterContas;

  cbbConta.Items.BeginUpdate;
  try
    cbbConta.Items.Clear;
    for var ContaItem in FContas do
      cbbConta.Items.AddObject(ContaItem.Nome, ContaItem);
  finally
    cbbConta.Items.EndUpdate;
  end;

  cbbConta.ItemIndex := -1;

  if ContaAnteriorId > 0 then
  begin
    for var Indice := 0 to cbbConta.Items.Count - 1 do
    begin
      if TContaModel(cbbConta.Items.Objects[Indice]).Id = ContaAnteriorId then
      begin
        cbbConta.ItemIndex := Indice;
        Break;
      end;
    end;
  end;

  if cbbConta.ItemIndex = -1 then
  begin
    cdsLancamentos.EmptyDataSet;
    AtualizarTotais;
  end;

  AtualizarBotoes;
end;

function TfrmTelaPrincipalNovo.ObterContaSelecionada: TContaModel;
begin
  Result := nil;
  if cbbConta.ItemIndex >= 0 then
    Result := TContaModel(cbbConta.Items.Objects[cbbConta.ItemIndex]);
end;

procedure TfrmTelaPrincipalNovo.cbbContaChange(Sender: TObject);
var
  Conta: TContaModel;
begin
  Conta := ObterContaSelecionada;
  if Assigned(Conta) then
    CarregarLancamentosDaConta(Conta.Id)
  else
  begin
    cdsLancamentos.EmptyDataSet;
    AtualizarTotais;
  end;
  AtualizarBotoes;
end;

procedure TfrmTelaPrincipalNovo.CarregarLancamentosDaConta(IdConta: Integer);
var
  Lancamentos: TObjectList<TLancamentoModel>;
begin
  cdsLancamentos.EmptyDataSet;

  Lancamentos := FLancamentoController.ObterLancamentosPorConta(IdConta);
  try
    for var Lancamento in Lancamentos do
    begin
      cdsLancamentos.Append;
      cdsLancamentosId.AsInteger := Lancamento.Id;
      cdsLancamentosIdConta.AsInteger := Lancamento.IdConta;
      cdsLancamentosTipo.AsString := Lancamento.Tipo;
      cdsLancamentosDescricao.AsString := Lancamento.Descricao;
      cdsLancamentosValor.AsFloat := Lancamento.Valor;
      cdsLancamentosDataLancamento.AsDateTime := Lancamento.DataLancamento;
      cdsLancamentosCriadoEm.AsDateTime := Lancamento.CriadoEm;
      cdsLancamentos.Post;
    end;
  finally
    Lancamentos.Free;
  end;

  AtualizarTotais;
  AtualizarBotoes;
end;

procedure TfrmTelaPrincipalNovo.AtualizarTotais;
var
  TotalReceitas: Double;
  TotalDespesas: Double;
  Saldo: Double;
begin
  TotalReceitas := 0;
  TotalDespesas := 0;

  cdsLancamentos.First;
  while not cdsLancamentos.Eof do
  begin
    if cdsLancamentosTipo.AsString = 'Receita' then
      TotalReceitas := TotalReceitas + cdsLancamentosValor.AsFloat
    else
      TotalDespesas := TotalDespesas + cdsLancamentosValor.AsFloat;
    cdsLancamentos.Next;
  end;

  Saldo := TotalReceitas - TotalDespesas;

  lblReceitasValor.Caption := FormatFloat('"R$" #,##0.00', TotalReceitas);
  lblDespesasValor.Caption := FormatFloat('"R$" #,##0.00', TotalDespesas);
  lblSaldoValor.Caption := FormatFloat('"R$" #,##0.00', Saldo);

  if Saldo > 0 then
    lblSaldoValor.Font.Color := $0052B45B
  else if Saldo < 0 then
    lblSaldoValor.Font.Color := $003936C9
  else
    lblSaldoValor.Font.Color := clCaptionText;
end;

procedure TfrmTelaPrincipalNovo.AtualizarBotoes;
var
  ContaSelecionada: TContaModel;
  PossuiSelecao: Boolean;
begin
  ContaSelecionada := ObterContaSelecionada;
  PossuiSelecao := Assigned(ContaSelecionada);

  btnAdicionarLancamento.Enabled := PossuiSelecao and ContaSelecionada.Ativo;
  btnEditarLancamento.Enabled := PossuiSelecao and ContaSelecionada.Ativo and (not cdsLancamentos.IsEmpty);
  btnExcluir.Enabled := PossuiSelecao and ContaSelecionada.Ativo and (not cdsLancamentos.IsEmpty);
end;

procedure TfrmTelaPrincipalNovo.cdsLancamentosAfterPost(DataSet: TDataSet);
begin
  AtualizarTotais;
  AtualizarBotoes;
end;

procedure TfrmTelaPrincipalNovo.cdsLancamentosAfterDelete(DataSet: TDataSet);
begin
  AtualizarTotais;
  AtualizarBotoes;
end;

procedure TfrmTelaPrincipalNovo.btnAdicionarLancamentoClick(Sender: TObject);
var
  Conta: TContaModel;
  TelaCadastro: TfrmTelaCadastroLancamento;
  NovoLancamento: TLancamentoModel;
begin
  Conta := ObterContaSelecionada;
  if not Assigned(Conta) then
    Exit;

  TelaCadastro := TfrmTelaCadastroLancamento.Create(Self);
  try
    if TelaCadastro.ShowModal = mrOk then
    begin
      NovoLancamento := TLancamentoModel.Create;
      try
        NovoLancamento.Tipo := TelaCadastro.cbbTipo.Text;
        NovoLancamento.Descricao := TelaCadastro.edtDescricao.Text;
        NovoLancamento.Valor := StrToFloat(TelaCadastro.edtValor.Text);
        NovoLancamento.DataLancamento := TelaCadastro.edtLancamentoData.DateTime;

        try
          FLancamentoController.Salvar(Conta.Id, NovoLancamento, Conta.Ativo);
          CarregarLancamentosDaConta(Conta.Id);
        except
          on Erro: Exception do
            ShowMessage(Erro.Message);
        end;
      finally
        NovoLancamento.Free;
      end;
    end;
  finally
    TelaCadastro.Free;
  end;
end;

procedure TfrmTelaPrincipalNovo.btnEditarLancamentoClick(Sender: TObject);
var
  Conta: TContaModel;
  TelaCadastro: TfrmTelaCadastroLancamento;
  LancamentoEditado: TLancamentoModel;
begin
  Conta := ObterContaSelecionada;
  if not Assigned(Conta) then
    Exit;

  if cdsLancamentos.IsEmpty then
    Exit;

  TelaCadastro := TfrmTelaCadastroLancamento.Create(Self);
  try
    TelaCadastro.cbbTipo.ItemIndex := TelaCadastro.cbbTipo.Items.IndexOf(cdsLancamentosTipo.AsString);
    TelaCadastro.edtDescricao.Text := cdsLancamentosDescricao.AsString;
    TelaCadastro.edtValor.Text := FloatToStr(cdsLancamentosValor.AsFloat);
    TelaCadastro.edtLancamentoData.DateTime := cdsLancamentosDataLancamento.AsDateTime;

    if TelaCadastro.ShowModal = mrOk then
    begin
      LancamentoEditado := TLancamentoModel.Create;
      try
        LancamentoEditado.Id := cdsLancamentosId.AsInteger;
        LancamentoEditado.IdConta := cdsLancamentosIdConta.AsInteger;
        LancamentoEditado.Tipo := TelaCadastro.cbbTipo.Text;
        LancamentoEditado.Descricao := TelaCadastro.edtDescricao.Text;
        LancamentoEditado.Valor := StrToFloat(TelaCadastro.edtValor.Text);
        LancamentoEditado.DataLancamento := TelaCadastro.edtLancamentoData.DateTime;

        try
          FLancamentoController.Atualizar(LancamentoEditado, Conta.Ativo);
          CarregarLancamentosDaConta(Conta.Id);
        except
          on Erro: Exception do
            ShowMessage(Erro.Message);
        end;
      finally
        LancamentoEditado.Free;
      end;
    end;
  finally
    TelaCadastro.Free;
  end;
end;

procedure TfrmTelaPrincipalNovo.btnExcluirClick(Sender: TObject);
var
  Conta: TContaModel;
  IdLancamento: Integer;
begin
  Conta := ObterContaSelecionada;
  if not Assigned(Conta) then
    Exit;

  if cdsLancamentos.IsEmpty then
    Exit;

  if MessageDlg('Deseja excluir este lan' + #231 + 'amento?', mtConfirmation, [mbYes, mbNo], 0) = mrYes then
  begin
    IdLancamento := cdsLancamentosId.AsInteger;
    try
      FLancamentoController.Excluir(IdLancamento);
      CarregarLancamentosDaConta(Conta.Id);
    except
      on Erro: Exception do
        ShowMessage(Erro.Message);
    end;
  end;
end;

procedure TfrmTelaPrincipalNovo.btnContasClick(Sender: TObject);
var
  TelaDeContas: TfrmTelaContas;
begin
  TelaDeContas := TfrmTelaContas.Create(Self);
  try
    TelaDeContas.ShowModal;
    CarregarContas;
    if cbbConta.ItemIndex >= 0 then
      cbbContaChange(nil);
  finally
    TelaDeContas.Free;
  end;
end;

end.
