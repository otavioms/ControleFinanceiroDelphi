unit Model.Conta;

interface

uses
  Model.Lancamento,
  Generics.Collections,
  System.Classes;

type
  TContaModel = class
  private
    FId: Integer;
    FNome: String;
    FNumeroConta: String;
    FSaldoInicial: Double;
    FAtivo: Boolean;
    FCriadoEm: TDateTime;
    FLancamentos: TObjectList<TLancamentoModel>;
  public
    constructor Create;
    destructor Destroy; override;

    property Id: Integer read FId write FId;
    property Nome: String read FNome write FNome;
    property NumeroConta: String read FNumeroConta write FNumeroConta;
    property SaldoInicial: Double read FSaldoInicial write FSaldoInicial;
    property Ativo: Boolean read FAtivo write FAtivo;
    property CriadoEm: TDateTime read FCriadoEm write FCriadoEm;
    property Lancamentos: TObjectList<TLancamentoModel> read FLancamentos write FLancamentos;
  end;

implementation

{ TContaModel }

constructor TContaModel.Create;
begin
  FLancamentos := TObjectList<TLancamentoModel>.Create;
end;

destructor TContaModel.Destroy;
begin
  FLancamentos.Free;
  inherited;
end;

end.
