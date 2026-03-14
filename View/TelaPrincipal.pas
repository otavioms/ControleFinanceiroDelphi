unit TelaPrincipal;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, Vcl.ExtCtrls, Data.DB,
  Vcl.Grids, Vcl.DBGrids, Vcl.ComCtrls, Datasnap.DBClient,
  DateUtils,
  Model.Conta,
  Model.Lancamento,
  Controller.Conta,
  Controller.Lancamento,
  Generics.Collections;

type
  TfrmTelaPrincipal = class(TForm)
    pnlBotoes: TPanel;
    pnlPrincipal: TPanel;
    pnlBotoesLancamentos: TPanel;
    pnlBotoesContas: TPanel;
    btnAdicionarLancamento: TButton;
    btnEditarLancamento: TButton;
    btnExcluir: TButton;
    btnContas: TButton;
    btnCotacoes: TButton;
    lblSeparadorBotoes: TLabel;
    lblSeparadorCotacoes: TLabel;
    pnlFiltros: TPanel;
    grdLancamentos: TDBGrid;
    pnlValores: TPanel;
    cbbConta: TComboBox;
    pnlReceitas: TPanel;
    lblReceitas: TLabel;
    lblReceitasValor: TLabel;
    pnlDespesas: TPanel;
    lblDespesas: TLabel;
    lblDespesasValor: TLabel;
    pnlSaldoInicial: TPanel;
    lblSaldoInicialTitulo: TLabel;
    lblSaldoInicialValor: TLabel;
    pnlSaldo: TPanel;
    lblSaldo: TLabel;
    lblSaldoValor: TLabel;
    lblConta: TLabel;
    lblContaInativa: TLabel;
    lblFiltroDataDe: TLabel;
    lblFiltroDataAte: TLabel;
    dtpFiltroDataDe: TDateTimePicker;
    dtpFiltroDataAte: TDateTimePicker;
    btnLimparFiltro: TButton;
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
    procedure btnCotacoesClick(Sender: TObject);
    procedure cdsLancamentosAfterPost(DataSet: TDataSet);
    procedure cdsLancamentosAfterDelete(DataSet: TDataSet);
    procedure grdLancamentosDrawColumnCell(Sender: TObject; const Rect: TRect;
      DataCol: Integer; Column: TColumn; State: TGridDrawState);
    procedure dtpFiltroDataDeChange(Sender: TObject);
    procedure dtpFiltroDataAteChange(Sender: TObject);
    procedure btnLimparFiltroClick(Sender: TObject);
  private
    FContaController: TContaController;
    FLancamentoController: TLancamentoController;
    FContas: TObjectList<TContaModel>;
    FFiltroAtivo: Boolean;
    function ObterContaSelecionada: TContaModel;
    procedure CarregarContas;
    procedure CarregarLancamentosDaConta(IdConta: Integer);
    procedure AplicarFiltroData;
    procedure AtualizarTotais;
    procedure AtualizarBotoes;
    procedure AtualizarIndicadorConta;
    procedure cdsLancamentosOnFilterRecord(DataSet: TDataSet; var Accept: Boolean);
  public
  end;

var
  frmTelaPrincipal: TfrmTelaPrincipal;

implementation

{$R *.dfm}

uses
  Factory.Aplicacao,
  TelaCadastroLancamento,
  TelaContas,
  TelaCotacao;

procedure TfrmTelaPrincipal.FormCreate(Sender: TObject);
begin
  FContaController := TContaController.Create(TAplicacaoFactory.CriarContaService);
  FLancamentoController := TLancamentoController.Create(TAplicacaoFactory.CriarLancamentoService);
  FContas := TObjectList<TContaModel>.Create;
  FFiltroAtivo := True;
  cdsLancamentos.CreateDataSet;
  cdsLancamentos.AfterPost := cdsLancamentosAfterPost;
  cdsLancamentos.AfterDelete := cdsLancamentosAfterDelete;
  dtpFiltroDataDe.Date := EncodeDate(YearOf(Now), MonthOf(Now), 1);
  dtpFiltroDataAte.Date := EncodeDate(YearOf(Now), MonthOf(Now), DaysInMonth(Now));
end;

procedure TfrmTelaPrincipal.FormDestroy(Sender: TObject);
begin
  FContaController.Free;
  FLancamentoController.Free;
  FContas.Free;
end;

procedure TfrmTelaPrincipal.FormShow(Sender: TObject);
begin
  CarregarContas;
end;

procedure TfrmTelaPrincipal.CarregarContas;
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

  AtualizarIndicadorConta;
  AtualizarBotoes;
end;

function TfrmTelaPrincipal.ObterContaSelecionada: TContaModel;
begin
  Result := nil;
  if cbbConta.ItemIndex >= 0 then
    Result := TContaModel(cbbConta.Items.Objects[cbbConta.ItemIndex]);
end;

procedure TfrmTelaPrincipal.cbbContaChange(Sender: TObject);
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
  AtualizarIndicadorConta;
  AtualizarBotoes;
end;

procedure TfrmTelaPrincipal.AtualizarIndicadorConta;
var
  Conta: TContaModel;
begin
  Conta := ObterContaSelecionada;
  lblContaInativa.Visible := Assigned(Conta) and (not Conta.Ativo);
end;

procedure TfrmTelaPrincipal.CarregarLancamentosDaConta(IdConta: Integer);
var
  Lancamentos: TObjectList<TLancamentoModel>;
begin
  cdsLancamentos.Filtered := False;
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

  if FFiltroAtivo then
    AplicarFiltroData;

  AtualizarTotais;
  AtualizarBotoes;
end;

procedure TfrmTelaPrincipal.cdsLancamentosOnFilterRecord(DataSet: TDataSet; var Accept: Boolean);
var
  DataLancamento: TDateTime;
  DataInicio: TDateTime;
  DataFim: TDateTime;
begin
  DataInicio := Trunc(dtpFiltroDataDe.Date);
  DataFim := Trunc(dtpFiltroDataAte.Date);
  DataLancamento := Trunc(cdsLancamentosDataLancamento.AsDateTime);
  Accept := (DataLancamento >= DataInicio) and (DataLancamento <= DataFim);
end;

procedure TfrmTelaPrincipal.AplicarFiltroData;
var
  DataInicio: TDateTime;
  DataFim: TDateTime;
begin
  DataInicio := Trunc(dtpFiltroDataDe.Date);
  DataFim := Trunc(dtpFiltroDataAte.Date);

  if DataInicio > DataFim then
  begin
    ShowMessage('A data inicial n' + #227 + 'o pode ser maior que a data final.');
    Exit;
  end;

  cdsLancamentos.Filtered := False;
  cdsLancamentos.OnFilterRecord := cdsLancamentosOnFilterRecord;
  cdsLancamentos.Filtered := True;
  AtualizarTotais;
  AtualizarBotoes;
end;

procedure TfrmTelaPrincipal.dtpFiltroDataDeChange(Sender: TObject);
begin
  FFiltroAtivo := True;
  AplicarFiltroData;
end;

procedure TfrmTelaPrincipal.dtpFiltroDataAteChange(Sender: TObject);
begin
  FFiltroAtivo := True;
  AplicarFiltroData;
end;

procedure TfrmTelaPrincipal.btnLimparFiltroClick(Sender: TObject);
var
  Conta: TContaModel;
begin
  FFiltroAtivo := False;
  cdsLancamentos.Filtered := False;
  cdsLancamentos.OnFilterRecord := nil;
  dtpFiltroDataDe.Date := EncodeDate(YearOf(Now), MonthOf(Now), 1);
  dtpFiltroDataAte.Date := EncodeDate(YearOf(Now), MonthOf(Now), DaysInMonth(Now));
  Conta := ObterContaSelecionada;
  if Assigned(Conta) then
    CarregarLancamentosDaConta(Conta.Id);
end;

procedure TfrmTelaPrincipal.AtualizarTotais;
var
  TotalReceitas: Double;
  TotalDespesas: Double;
  Saldo: Double;
  Conta: TContaModel;
  SaldoInicial: Double;
begin
  TotalReceitas := 0;
  TotalDespesas := 0;
  SaldoInicial := 0;

  Conta := ObterContaSelecionada;
  if Assigned(Conta) then
    SaldoInicial := Conta.SaldoInicial;

  cdsLancamentos.First;
  while not cdsLancamentos.Eof do
  begin
    if cdsLancamentosTipo.AsString = 'Receita' then
      TotalReceitas := TotalReceitas + cdsLancamentosValor.AsFloat
    else
      TotalDespesas := TotalDespesas + cdsLancamentosValor.AsFloat;
    cdsLancamentos.Next;
  end;

  Saldo := SaldoInicial + TotalReceitas - TotalDespesas;

  lblSaldoInicialValor.Caption := FormatFloat('"R$" #,##0.00', SaldoInicial);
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

procedure TfrmTelaPrincipal.AtualizarBotoes;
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

procedure TfrmTelaPrincipal.cdsLancamentosAfterPost(DataSet: TDataSet);
begin
  AtualizarTotais;
  AtualizarBotoes;
end;

procedure TfrmTelaPrincipal.cdsLancamentosAfterDelete(DataSet: TDataSet);
begin
  AtualizarTotais;
  AtualizarBotoes;
end;

procedure TfrmTelaPrincipal.grdLancamentosDrawColumnCell(Sender: TObject;
  const Rect: TRect; DataCol: Integer; Column: TColumn; State: TGridDrawState);
var
  Texto: string;
  LinhaImpar: Boolean;
  CorFundo: TColor;
  CorTexto: TColor;
begin
  if gdSelected in State then
  begin
    grdLancamentos.DefaultDrawColumnCell(Rect, DataCol, Column, State);
    Exit;
  end;

  LinhaImpar := (cdsLancamentos.RecNo mod 2) = 1;

  if LinhaImpar then
    CorFundo := clWhite
  else
    CorFundo := $00F8F8F8;

  CorTexto := $00363B45;

  grdLancamentos.Canvas.Brush.Color := CorFundo;
  grdLancamentos.Canvas.Font.Color := CorTexto;
  grdLancamentos.Canvas.FillRect(Rect);

  if Column.FieldName = 'Valor' then
  begin
    Texto := FormatFloat('"R$" #,##0.00', Column.Field.AsFloat);
    grdLancamentos.Canvas.TextRect(Rect, Rect.Left + 4, Rect.Top + 3, Texto);
  end
  else if Column.FieldName = 'Tipo' then
  begin
    if Column.Field.AsString = 'Receita' then
      grdLancamentos.Canvas.Font.Color := $00529B3E
    else
      grdLancamentos.Canvas.Font.Color := $001515C7;
    grdLancamentos.Canvas.TextRect(Rect, Rect.Left + 4, Rect.Top + 3, Column.Field.AsString);
  end
  else
    grdLancamentos.Canvas.TextRect(Rect, Rect.Left + 4, Rect.Top + 3, Column.Field.AsString);
end;

procedure TfrmTelaPrincipal.btnAdicionarLancamentoClick(Sender: TObject);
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
        NovoLancamento.Valor := TelaCadastro.Valor;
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

procedure TfrmTelaPrincipal.btnEditarLancamentoClick(Sender: TObject);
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
    TelaCadastro.edtValor.Text := FormatFloat('"R$" #,##0.00', cdsLancamentosValor.AsFloat);
    TelaCadastro.edtLancamentoData.DateTime := cdsLancamentosDataLancamento.AsDateTime;

    if TelaCadastro.ShowModal = mrOk then
    begin
      LancamentoEditado := TLancamentoModel.Create;
      try
        LancamentoEditado.Id := cdsLancamentosId.AsInteger;
        LancamentoEditado.IdConta := cdsLancamentosIdConta.AsInteger;
        LancamentoEditado.Tipo := TelaCadastro.cbbTipo.Text;
        LancamentoEditado.Descricao := TelaCadastro.edtDescricao.Text;
        LancamentoEditado.Valor := TelaCadastro.Valor;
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

procedure TfrmTelaPrincipal.btnExcluirClick(Sender: TObject);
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

procedure TfrmTelaPrincipal.btnContasClick(Sender: TObject);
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

procedure TfrmTelaPrincipal.btnCotacoesClick(Sender: TObject);
var
  TelaDeCotacao: TfrmTelaCotacao;
begin
  TelaDeCotacao := TfrmTelaCotacao.Create(Self);
  try
    TelaDeCotacao.ShowModal;
  finally
    TelaDeCotacao.Free;
  end;
end;

end.
