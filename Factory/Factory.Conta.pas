unit Factory.Conta;

interface

uses
  Service.Conta,
  Service.Lancamento,
  Repository.Conta,
  Repository.Lancamento;

type
  TContaFactory = class
  public
    class function CriarContaService: IContaService;
    class function CriarLancamentoService: ILancamentoService;
    class function CriarContaRepository: IContaRepository;
    class function CriarLancamentoRepository: ILancamentoRepository;
  end;

implementation

{ TContaFactory }

class function TContaFactory.CriarLancamentoRepository: ILancamentoRepository;
begin
  Result := TLancamentoRepository.Create;
end;

class function TContaFactory.CriarContaRepository: IContaRepository;
begin
  Result := TContaRepository.Create;
end;

class function TContaFactory.CriarLancamentoService: ILancamentoService;
begin
  Result := TLancamentoService.Create(CriarLancamentoRepository);
end;

class function TContaFactory.CriarContaService: IContaService;
begin
  Result := TContaService.Create(CriarContaRepository, CriarLancamentoRepository);
end;

end.
