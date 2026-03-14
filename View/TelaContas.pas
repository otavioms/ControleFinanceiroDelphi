unit TelaContas;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Data.DB, Vcl.Grids, Vcl.DBGrids,
  Vcl.ExtCtrls, Vcl.StdCtrls, Datasnap.DBClient,
  Model.Conta,
  Controller.Conta,
  Generics.Collections;

type
  TfrmTelaContas = class(TForm)
    pnlBotoes: TPanel;
    pnlContas: TPanel;
    grdContas: TDBGrid;
    btnAdicionar: TButton;
    btnEditar: TButton;
    btnExcluir: TButton;
    cdsContas: TClientDataSet;
    dtsContas: TDataSource;
    cdsContasId: TIntegerField;
    cdsContasNome: TStringField;
    cdsContasNumeroConta: TStringField;
    cdsContasSaldoInicial: TFloatField;
    cdsContasAtivo: TBooleanField;
    cdsContasCriadoEm: TDateTimeField;
    procedure FormCreate(Sender: TObject);
    procedure FormDestroy(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure btnAdicionarClick(Sender: TObject);
    procedure btnEditarClick(Sender: TObject);
    procedure btnExcluirClick(Sender: TObject);
    procedure grdContasCellClick(Column: TColumn);
    procedure grdContasDrawColumnCell(Sender: TObject; const Rect: TRect;
      DataCol: Integer; Column: TColumn; State: TGridDrawState);
  private
    FController: TContaController;
    FContas: TObjectList<TContaModel>;
    procedure CarregarContas;
    function ObterContaNaLinha: TContaModel;
    procedure AtualizarBotoes;
  public
  end;

var
  frmTelaContas: TfrmTelaContas;

implementation

{$R *.dfm}

uses
  Factory.Aplicacao,
  TelaCadastroConta;

procedure TfrmTelaContas.FormCreate(Sender: TObject);
begin
  FController := TContaController.Create(TAplicacaoFactory.CriarContaService);
  FContas := TObjectList<TContaModel>.Create;
  cdsContas.CreateDataSet;
end;

procedure TfrmTelaContas.FormDestroy(Sender: TObject);
begin
  FController.Free;
  FContas.Free;
end;

procedure TfrmTelaContas.FormShow(Sender: TObject);
begin
  CarregarContas;
end;

procedure TfrmTelaContas.CarregarContas;
begin
  FContas.Free;
  FContas := FController.ObterContas;

  cdsContas.EmptyDataSet;

  for var Conta in FContas do
  begin
    cdsContas.Append;
    cdsContasId.AsInteger := Conta.Id;
    cdsContasNome.AsString := Conta.Nome;
    cdsContasNumeroConta.AsString := Conta.NumeroConta;
    cdsContasSaldoInicial.AsFloat := Conta.SaldoInicial;
    cdsContasAtivo.AsBoolean := Conta.Ativo;
    cdsContasCriadoEm.AsDateTime := Conta.CriadoEm;
    cdsContas.Post;
  end;

  AtualizarBotoes;
end;

function TfrmTelaContas.ObterContaNaLinha: TContaModel;
var
  IdDaLinha: Integer;
begin
  Result := nil;
  if cdsContas.IsEmpty then
    Exit;

  IdDaLinha := cdsContasId.AsInteger;
  for var Conta in FContas do
  begin
    if Conta.Id = IdDaLinha then
    begin
      Result := Conta;
      Break;
    end;
  end;
end;

procedure TfrmTelaContas.AtualizarBotoes;
begin
  btnEditar.Enabled := not cdsContas.IsEmpty;
  btnExcluir.Enabled := not cdsContas.IsEmpty;
end;

procedure TfrmTelaContas.grdContasCellClick(Column: TColumn);
begin
  AtualizarBotoes;
end;

procedure TfrmTelaContas.grdContasDrawColumnCell(Sender: TObject;
  const Rect: TRect; DataCol: Integer; Column: TColumn; State: TGridDrawState);
var
  Texto: string;
  LinhaImpar: Boolean;
  CorFundo: TColor;
begin
  if gdSelected in State then
  begin
    grdContas.DefaultDrawColumnCell(Rect, DataCol, Column, State);
    Exit;
  end;

  LinhaImpar := (cdsContas.RecNo mod 2) = 1;
  if LinhaImpar then
    CorFundo := clWhite
  else
    CorFundo := $00F8F8F8;

  grdContas.Canvas.Brush.Color := CorFundo;
  grdContas.Canvas.Font.Color := $00363B45;
  grdContas.Canvas.FillRect(Rect);

  if Column.FieldName = 'SaldoInicial' then
    Texto := FormatFloat('"R$" #,##0.00', Column.Field.AsFloat)
  else
    Texto := Column.Field.AsString;

  grdContas.Canvas.TextRect(Rect, Rect.Left + 4, Rect.Top + 3, Texto);
end;

procedure TfrmTelaContas.btnAdicionarClick(Sender: TObject);
var
  TelaCadastro: TfrmTelaCadastroConta;
  NovaConta: TContaModel;
begin
  TelaCadastro := TfrmTelaCadastroConta.Create(Self);
  try
    TelaCadastro.chkContaAtiva.Enabled := True;
    TelaCadastro.chkContaAtiva.Checked := True;

    if TelaCadastro.ShowModal = mrOk then
    begin
      NovaConta := TContaModel.Create;
      try
        NovaConta.Id := 0;
        NovaConta.Nome := TelaCadastro.edtNome.Text;
        NovaConta.NumeroConta := TelaCadastro.edtNumero.Text;
        NovaConta.SaldoInicial := TelaCadastro.ValorSaldoInicial;
        NovaConta.Ativo := TelaCadastro.chkContaAtiva.Checked;

        try
          FController.Salvar(NovaConta);
          CarregarContas;
        except
          on Erro: Exception do
            ShowMessage(Erro.Message);
        end;
      finally
        NovaConta.Free;
      end;
    end;
  finally
    TelaCadastro.Free;
  end;
end;

procedure TfrmTelaContas.btnEditarClick(Sender: TObject);
var
  ContaOriginal: TContaModel;
  TelaCadastro: TfrmTelaCadastroConta;
  ContaEditada: TContaModel;
begin
  ContaOriginal := ObterContaNaLinha;
  if not Assigned(ContaOriginal) then
    Exit;

  TelaCadastro := TfrmTelaCadastroConta.Create(Self);
  try
    TelaCadastro.edtNome.Text := ContaOriginal.Nome;
    TelaCadastro.edtNumero.Text := ContaOriginal.NumeroConta;
    TelaCadastro.edtSaldoInicial.Text := FormatFloat('"R$" #,##0.00', ContaOriginal.SaldoInicial);
    TelaCadastro.chkContaAtiva.Checked := ContaOriginal.Ativo;
    TelaCadastro.chkContaAtiva.Enabled := True;

    if TelaCadastro.ShowModal = mrOk then
    begin
      ContaEditada := TContaModel.Create;
      try
        ContaEditada.Id := ContaOriginal.Id;
        ContaEditada.Nome := TelaCadastro.edtNome.Text;
        ContaEditada.NumeroConta := TelaCadastro.edtNumero.Text;
        ContaEditada.SaldoInicial := TelaCadastro.ValorSaldoInicial;
        ContaEditada.Ativo := TelaCadastro.chkContaAtiva.Checked;

        try
          FController.Salvar(ContaEditada);
          CarregarContas;
        except
          on Erro: Exception do
            ShowMessage(Erro.Message);
        end;
      finally
        ContaEditada.Free;
      end;
    end;
  finally
    TelaCadastro.Free;
  end;
end;

procedure TfrmTelaContas.btnExcluirClick(Sender: TObject);
var
  ContaParaExcluir: TContaModel;
begin
  ContaParaExcluir := ObterContaNaLinha;
  if not Assigned(ContaParaExcluir) then
    Exit;

  if MessageDlg('Deseja excluir a conta "' + ContaParaExcluir.Nome + '"?', mtConfirmation, [mbYes, mbNo], 0) = mrYes then
  begin
    try
      FController.Excluir(ContaParaExcluir.Id);
      CarregarContas;
    except
      on Erro: Exception do
        ShowMessage(Erro.Message);
    end;
  end;
end;

end.
