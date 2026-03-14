unit Model.Lancamento;

interface

type
  TLancamentoModel = class
  private
    FId: Integer;
    FIdConta: Integer;
    FTipo: String;
    FDescricao: String;
    FValor: Double;
    FDataLancamento: TDateTime;
    FCriadoEm: TDateTime;
  public
    property Id: Integer read FId write FId;
    property IdConta: Integer read FIdConta write FIdConta;
    property Tipo: String read FTipo write FTipo;
    property Descricao: String read FDescricao write FDescricao;
    property Valor: Double read FValor write FValor;
    property DataLancamento: TDateTime read FDataLancamento write FDataLancamento;
    property CriadoEm: TDateTime read FCriadoEm write FCriadoEm;
  end;

implementation

end.
