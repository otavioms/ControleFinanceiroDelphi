unit Controller.Cotacao;

interface

uses
  Model.Cotacao,
  Service.Cotacao,
  System.SysUtils;

type
  TCotacaoController = class
  private
    FService: ICotacaoService;
  public
    constructor Create(Service: ICotacaoService);
    function ConsultarCotacao(MoedaOrigem: string; MoedaDestino: string): TCotacaoModel;
  end;

implementation

{ TCotacaoController }

constructor TCotacaoController.Create(Service: ICotacaoService);
begin
  FService := Service;
end;

function TCotacaoController.ConsultarCotacao(MoedaOrigem: string; MoedaDestino: string): TCotacaoModel;
begin
  Result := FService.ConsultarCotacao(MoedaOrigem, MoedaDestino);
end;

end.
