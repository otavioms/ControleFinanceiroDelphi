unit Repository.Lancamento;

interface

uses
  Model.Lancamento,
  DataModulePrincipal,
  Generics.Collections,
  System.SysUtils;

type
  ILancamentoRepository = interface
    function ObterLancamentosPorConta(IdConta: Integer): TObjectList<TLancamentoModel>;
    procedure SalvarLancamento(IdConta: Integer; Lancamento: TLancamentoModel);
    procedure AtualizarLancamento(Lancamento: TLancamentoModel);
    procedure ExcluirLancamento(Id: Integer);
    function PossuiLancamentos(IdConta: Integer): Boolean;
  end;

  TLancamentoRepository = class(TInterfacedObject, ILancamentoRepository)
  public
    function ObterLancamentosPorConta(IdConta: Integer): TObjectList<TLancamentoModel>;
    procedure SalvarLancamento(IdConta: Integer; Lancamento: TLancamentoModel);
    procedure AtualizarLancamento(Lancamento: TLancamentoModel);
    procedure ExcluirLancamento(Id: Integer);
    function PossuiLancamentos(IdConta: Integer): Boolean;
  end;

implementation

{ TLancamentoRepository }

function TLancamentoRepository.ObterLancamentosPorConta(IdConta: Integer): TObjectList<TLancamentoModel>;
begin
  Result := TObjectList<TLancamentoModel>.Create;

  dtmPrincipal.fdTableConta.Locate('id', IdConta, []);

  dtmPrincipal.fdTableLancamento.First;

  while not dtmPrincipal.fdTableLancamento.Eof do
  begin
    var Lancamento := TLancamentoModel.Create;
    Lancamento.Id := dtmPrincipal.fdTableLancamentoId.AsInteger;
    Lancamento.IdConta := dtmPrincipal.fdTableLancamentoConta_Id.AsInteger;
    Lancamento.Tipo := dtmPrincipal.fdTableLancamentoTipo.AsString;
    Lancamento.Descricao := dtmPrincipal.fdTableLancamentoDescricao.AsString;
    Lancamento.Valor := dtmPrincipal.fdTableLancamentoValor.AsFloat;
    Lancamento.DataLancamento := dtmPrincipal.fdTableLancamentoData_Lancamento.AsDateTime;
    Lancamento.CriadoEm := dtmPrincipal.fdTableLancamentoCriado_Em.AsDateTime;
    Result.Add(Lancamento);
    dtmPrincipal.fdTableLancamento.Next;
  end;
end;

procedure TLancamentoRepository.SalvarLancamento(IdConta: Integer; Lancamento: TLancamentoModel);
begin
  dtmPrincipal.fdTableLancamento.Append;
  dtmPrincipal.fdTableLancamentoConta_Id.AsInteger := IdConta;
  dtmPrincipal.fdTableLancamentoTipo.AsString := Lancamento.Tipo;
  dtmPrincipal.fdTableLancamentoDescricao.AsString := Lancamento.Descricao;
  dtmPrincipal.fdTableLancamentoValor.AsFloat := Lancamento.Valor;
  dtmPrincipal.fdTableLancamentoData_Lancamento.AsDateTime := Lancamento.DataLancamento;
  dtmPrincipal.fdTableLancamento.Post;
  Lancamento.Id := dtmPrincipal.fdTableLancamentoId.AsInteger;
end;

procedure TLancamentoRepository.AtualizarLancamento(Lancamento: TLancamentoModel);
begin
  if dtmPrincipal.fdTableLancamento.Locate('id', Lancamento.Id, []) then
  begin
    dtmPrincipal.fdTableLancamento.Edit;
    dtmPrincipal.fdTableLancamentoTipo.AsString := Lancamento.Tipo;
    dtmPrincipal.fdTableLancamentoDescricao.AsString := Lancamento.Descricao;
    dtmPrincipal.fdTableLancamentoValor.AsFloat := Lancamento.Valor;
    dtmPrincipal.fdTableLancamentoData_Lancamento.AsDateTime := Lancamento.DataLancamento;
    dtmPrincipal.fdTableLancamento.Post;
  end;
end;

procedure TLancamentoRepository.ExcluirLancamento(Id: Integer);
begin
  if dtmPrincipal.fdTableLancamento.Locate('id', Id, []) then
    dtmPrincipal.fdTableLancamento.Delete;
end;

function TLancamentoRepository.PossuiLancamentos(IdConta: Integer): Boolean;
begin
  dtmPrincipal.fdTableConta.Locate('id', IdConta, []);
  Result := not dtmPrincipal.fdTableLancamento.IsEmpty;
end;

end.
