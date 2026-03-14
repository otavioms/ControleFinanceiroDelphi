unit Service.Lancamento;

interface

uses
  Model.Lancamento,
  Repository.Lancamento,
  Generics.Collections,
  System.SysUtils;

type
  ILancamentoService = interface
    function ObterLancamentosPorConta(IdConta: Integer): TObjectList<TLancamentoModel>;
    procedure Salvar(IdConta: Integer; Lancamento: TLancamentoModel; ContaAtiva: Boolean);
    procedure Atualizar(Lancamento: TLancamentoModel; ContaAtiva: Boolean);
    procedure Excluir(Id: Integer);
  end;

  TLancamentoService = class(TInterfacedObject, ILancamentoService)
  private
    FRepository: ILancamentoRepository;
    procedure Validar(Lancamento: TLancamentoModel);
  public
    constructor Create(Repository: ILancamentoRepository);
    function ObterLancamentosPorConta(IdConta: Integer): TObjectList<TLancamentoModel>;
    procedure Salvar(IdConta: Integer; Lancamento: TLancamentoModel; ContaAtiva: Boolean);
    procedure Atualizar(Lancamento: TLancamentoModel; ContaAtiva: Boolean);
    procedure Excluir(Id: Integer);
  end;

implementation

{ TLancamentoService }

constructor TLancamentoService.Create(Repository: ILancamentoRepository);
begin
  FRepository := Repository;
end;

function TLancamentoService.ObterLancamentosPorConta(IdConta: Integer): TObjectList<TLancamentoModel>;
begin
  Result := FRepository.ObterLancamentosPorConta(IdConta);
end;

procedure TLancamentoService.Validar(Lancamento: TLancamentoModel);
begin
  if Lancamento.Tipo = '' then
    raise Exception.Create('Tipo do lan' + #231 + 'amento n' + #227 + 'o informado.');
  if Lancamento.Descricao = '' then
    raise Exception.Create('Descri' + #231 + #227 + 'o do lan' + #231 + 'amento n' + #227 + 'o informada.');
  if Lancamento.Valor <= 0 then
    raise Exception.Create('Valor do lan' + #231 + 'amento deve ser maior que zero.');
  if Lancamento.DataLancamento = 0 then
    raise Exception.Create('Data do lan' + #231 + 'amento n' + #227 + 'o informada.');
end;

procedure TLancamentoService.Salvar(IdConta: Integer; Lancamento: TLancamentoModel; ContaAtiva: Boolean);
begin
  if not ContaAtiva then
    raise Exception.Create('N' + #227 + 'o ' + #233 + ' poss' + #237 + 'vel adicionar lan' + #231 + 'amentos em contas inativas.');
  Validar(Lancamento);
  FRepository.SalvarLancamento(IdConta, Lancamento);
end;

procedure TLancamentoService.Atualizar(Lancamento: TLancamentoModel; ContaAtiva: Boolean);
begin
  if not ContaAtiva then
    raise Exception.Create('N' + #227 + 'o ' + #233 + ' poss' + #237 + 'vel editar lan' + #231 + 'amentos em contas inativas.');
  Validar(Lancamento);
  FRepository.AtualizarLancamento(Lancamento);
end;

procedure TLancamentoService.Excluir(Id: Integer);
begin
  FRepository.ExcluirLancamento(Id);
end;

end.
