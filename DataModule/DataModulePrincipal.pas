unit DataModulePrincipal;

interface

uses
  System.SysUtils, System.Classes, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Error, FireDAC.UI.Intf, FireDAC.Phys.Intf, FireDAC.Stan.Def,
  FireDAC.Stan.Pool, FireDAC.Stan.Async, FireDAC.Phys, FireDAC.Phys.PG,
  FireDAC.Phys.PGDef, FireDAC.VCLUI.Wait, FireDAC.Stan.Param, FireDAC.DatS,
  FireDAC.DApt.Intf, FireDAC.DApt, Data.DB, FireDAC.Comp.DataSet,
  FireDAC.Comp.Client;

type
  TdtmPrincipal = class(TDataModule)
    fdConnection: TFDConnection;
    fdDriverLink: TFDPhysPgDriverLink;
    fdTableConta: TFDTable;
    fdTableLancamento: TFDTable;
    dtsConta: TDataSource;
    fdTableContaid: TIntegerField;
    fdTableContanome: TWideStringField;
    fdTableContanumero_conta: TWideStringField;
    fdTableContasaldo_inicial: TBCDField;
    fdTableContaativo: TBooleanField;
    fdTableContacriado_em: TSQLTimeStampField;
    fdTableLancamentoid: TIntegerField;
    fdTableLancamentoconta_id: TIntegerField;
    fdTableLancamentotipo: TWideStringField;
    fdTableLancamentodescricao: TWideStringField;
    fdTableLancamentovalor: TBCDField;
    fdTableLancamentodata_lancamento: TDateField;
    fdTableLancamentocriado_em: TSQLTimeStampField;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  dtmPrincipal: TdtmPrincipal;

implementation

{%CLASSGROUP 'Vcl.Controls.TControl'}

{$R *.dfm}

end.
