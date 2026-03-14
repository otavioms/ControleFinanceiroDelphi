unit Controller.Lancamento;

interface

uses
  Model.Lancamento,
  Service.Lancamento,
  Generics.Collections,
  System.SysUtils,
  Vcl.Dialogs;

type
  TLancamentoController = class
  private
    FService: ILancamentoService;
  public
    constructor Create(Service: ILancamentoService);
    function ObterLancamentosPorConta(IdConta: Integer): TObjectList<TLancamentoModel>;
    procedure Salvar(IdConta: Integer; Lancamento: TLancamentoModel; ContaAtiva: Boolean);
    procedure Atualizar(Lancamento: TLancamentoModel; ContaAtiva: Boolean);
    procedure Excluir(Id: Integer);
  end;

implementation

{ TLancamentoController }

constructor TLancamentoController.Create(Service: ILancamentoService);
begin
  FService := Service;
end;

function TLancamentoController.ObterLancamentosPorConta(IdConta: Integer): TObjectList<TLancamentoModel>;
begin
  Result := FService.ObterLancamentosPorConta(IdConta);
end;

procedure TLancamentoController.Salvar(IdConta: Integer; Lancamento: TLancamentoModel; ContaAtiva: Boolean);
begin
  FService.Salvar(IdConta, Lancamento, ContaAtiva);
end;

procedure TLancamentoController.Atualizar(Lancamento: TLancamentoModel; ContaAtiva: Boolean);
begin
  FService.Atualizar(Lancamento, ContaAtiva);
end;

procedure TLancamentoController.Excluir(Id: Integer);
begin
  FService.Excluir(Id);
end;

end.
