unit Repository.Conta;

interface

uses
  Model.Conta,
  DataModulePrincipal,
  Generics.Collections,
  System.SysUtils;

type
  IContaRepository = interface
    function ObterContas: TObjectList<TContaModel>;
    procedure Salvar(Conta: TContaModel);
    procedure Excluir(Id: Integer);
  end;

  TContaRepository = class(TInterfacedObject, IContaRepository)
  public
    function ObterContas: TObjectList<TContaModel>;
    procedure Salvar(Conta: TContaModel);
    procedure Excluir(Id: Integer);
  end;

implementation

{ TContaRepository }

function TContaRepository.ObterContas: TObjectList<TContaModel>;
begin
  Result := TObjectList<TContaModel>.Create;

  dtmPrincipal.fdTableConta.First;

  while not dtmPrincipal.fdTableConta.Eof do
  begin
    var Conta := TContaModel.Create;
    Conta.Id := dtmPrincipal.fdTableContaId.AsInteger;
    Conta.Nome := dtmPrincipal.fdTableContaNome.AsString;
    Conta.NumeroConta := dtmPrincipal.fdTableContaNumero_Conta.AsString;
    Conta.SaldoInicial := dtmPrincipal.fdTableContaSaldo_Inicial.AsFloat;
    Conta.Ativo := dtmPrincipal.fdTableContaAtivo.AsBoolean;
    Conta.CriadoEm := dtmPrincipal.fdTableContaCriado_Em.AsDateTime;
    Result.Add(Conta);
    dtmPrincipal.fdTableConta.Next;
  end;
end;

procedure TContaRepository.Salvar(Conta: TContaModel);
begin
  if dtmPrincipal.fdTableConta.Locate('id', Conta.Id, []) then
    dtmPrincipal.fdTableConta.Edit
  else
    dtmPrincipal.fdTableConta.Append;

  dtmPrincipal.fdTableContaNome.AsString := Conta.Nome;
  dtmPrincipal.fdTableContaNumero_Conta.AsString := Conta.NumeroConta;
  dtmPrincipal.fdTableContaSaldo_Inicial.AsFloat := Conta.SaldoInicial;
  dtmPrincipal.fdTableContaAtivo.AsBoolean := Conta.Ativo;
  dtmPrincipal.fdTableConta.Post;

  Conta.Id := dtmPrincipal.fdTableContaId.AsInteger;
end;

procedure TContaRepository.Excluir(Id: Integer);
begin
  if dtmPrincipal.fdTableConta.Locate('id', Id, []) then
    dtmPrincipal.fdTableConta.Delete;
end;

end.
