unit Factory.Aplicacao;

interface

uses
  Service.Conta,
  Service.Lancamento,
  Service.Cotacao,
  Controller.Cotacao,
  Repository.Conta,
  Repository.Lancamento;

type
  TAplicacaoFactory = class
  public
    class function CriarContaService: IContaService;
    class function CriarLancamentoService: ILancamentoService;
    class function CriarContaRepository: IContaRepository;
    class function CriarLancamentoRepository: ILancamentoRepository;
    class function CriarCotacaoService: ICotacaoService;
    class function CriarCotacaoController: TCotacaoController;
  end;

implementation

{ TAplicacaoFactory }

class function TAplicacaoFactory.CriarLancamentoRepository: ILancamentoRepository;
begin
  Result := TLancamentoRepository.Create;
end;

class function TAplicacaoFactory.CriarContaRepository: IContaRepository;
begin
  Result := TContaRepository.Create;
end;

class function TAplicacaoFactory.CriarLancamentoService: ILancamentoService;
begin
  Result := TLancamentoService.Create(CriarLancamentoRepository);
end;

class function TAplicacaoFactory.CriarContaService: IContaService;
begin
  Result := TContaService.Create(CriarContaRepository, CriarLancamentoRepository);
end;

class function TAplicacaoFactory.CriarCotacaoService: ICotacaoService;
begin
  Result := TCotacaoService.Create;
end;

class function TAplicacaoFactory.CriarCotacaoController: TCotacaoController;
begin
  Result := TCotacaoController.Create(CriarCotacaoService);
end;

end.
