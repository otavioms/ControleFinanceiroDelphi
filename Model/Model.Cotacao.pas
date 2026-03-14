unit Model.Cotacao;

interface

type
  TCotacaoModel = class
  private
    FMoedaOrigem: string;
    FMoedaDestino: string;
    FNomeMoeda: string;
    FValorCompra: Double;
    FValorVenda: Double;
    FVariacao: Double;
    FDataConsulta: TDateTime;
  public
    property MoedaOrigem: string read FMoedaOrigem write FMoedaOrigem;
    property MoedaDestino: string read FMoedaDestino write FMoedaDestino;
    property NomeMoeda: string read FNomeMoeda write FNomeMoeda;
    property ValorCompra: Double read FValorCompra write FValorCompra;
    property ValorVenda: Double read FValorVenda write FValorVenda;
    property Variacao: Double read FVariacao write FVariacao;
    property DataConsulta: TDateTime read FDataConsulta write FDataConsulta;
  end;

implementation

end.
