unit Service.Conta;

interface

uses
  Model.Conta,
  Repository.Conta,
  Repository.Lancamento,
  System.SysUtils,
  Generics.Collections;

type
  IContaService = interface
    function ObterContas: TObjectList<TContaModel>;
    procedure Salvar(Conta: TContaModel);
    procedure Excluir(Id: Integer);
  end;

  TContaService = class(TInterfacedObject, IContaService)
  private
    FRepository: IContaRepository;
    FLancamentoRepository: ILancamentoRepository;
    procedure Validar(Conta: TContaModel);
  public
    constructor Create(Repository: IContaRepository; LancamentoRepository: ILancamentoRepository);
    function ObterContas: TObjectList<TContaModel>;
    procedure Salvar(Conta: TContaModel);
    procedure Excluir(Id: Integer);
  end;

implementation

{ TContaService }

constructor TContaService.Create(Repository: IContaRepository; LancamentoRepository: ILancamentoRepository);
begin
  FRepository := Repository;
  FLancamentoRepository := LancamentoRepository;
end;

function TContaService.ObterContas: TObjectList<TContaModel>;
begin
  Result := FRepository.ObterContas;
end;

procedure TContaService.Validar(Conta: TContaModel);
begin
  if Conta.Nome = '' then
    raise Exception.Create('Nome da conta não informado.');
  if Conta.NumeroConta = '' then
    raise Exception.Create('Número da conta não informado.');
end;

procedure TContaService.Salvar(Conta: TContaModel);
begin
  Validar(Conta);
  FRepository.Salvar(Conta);
end;

procedure TContaService.Excluir(Id: Integer);
begin
  if FLancamentoRepository.PossuiLancamentos(Id) then
    raise Exception.Create('Não é possível excluir a conta pois ela possui lançamentos vinculados.');
  FRepository.Excluir(Id);
end;

end.
