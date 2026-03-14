unit Controller.Conta;

interface

uses
  Model.Conta,
  Service.Conta,
  Generics.Collections,
  System.SysUtils,
  Vcl.Dialogs;

type
  TContaController = class
  private
    FService: IContaService;
  public
    constructor Create(Service: IContaService);
    function ObterContas: TObjectList<TContaModel>;
    procedure Salvar(Conta: TContaModel);
    procedure Excluir(Id: Integer);
  end;

implementation

{ TContaController }

constructor TContaController.Create(Service: IContaService);
begin
  FService := Service;
end;

function TContaController.ObterContas: TObjectList<TContaModel>;
begin
  Result := FService.ObterContas;
end;

procedure TContaController.Salvar(Conta: TContaModel);
begin
  FService.Salvar(Conta);
end;

procedure TContaController.Excluir(Id: Integer);
begin
  FService.Excluir(Id);
end;

end.
