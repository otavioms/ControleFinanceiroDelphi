unit Service.Cotacao;

interface

uses
  Model.Cotacao,
  System.SysUtils,
  System.JSON,
  REST.Client,
  REST.Types;

type
  ICotacaoService = interface
    function ConsultarCotacao(MoedaOrigem: string; MoedaDestino: string): TCotacaoModel;
  end;

  TCotacaoService = class(TInterfacedObject, ICotacaoService)
  private
    FRESTClient: TRESTClient;
    FRESTRequest: TRESTRequest;
    FRESTResponse: TRESTResponse;
    function ExtrairCampoJSON(Objeto: TJSONObject; Campo: string): string;
    function ConverterDecimalAPI(Texto: string): Double;
  public
    constructor Create;
    destructor Destroy; override;
    function ConsultarCotacao(MoedaOrigem: string; MoedaDestino: string): TCotacaoModel;
  end;

implementation

{ TCotacaoService }

constructor TCotacaoService.Create;
begin
  FRESTClient := TRESTClient.Create('https://economia.awesomeapi.com.br');
  FRESTResponse := TRESTResponse.Create(nil);
  FRESTRequest := TRESTRequest.Create(nil);
  FRESTRequest.Client := FRESTClient;
  FRESTRequest.Response := FRESTResponse;
  FRESTRequest.Method := rmGET;
end;

destructor TCotacaoService.Destroy;
begin
  FRESTRequest.Free;
  FRESTResponse.Free;
  FRESTClient.Free;
  inherited;
end;

function TCotacaoService.ExtrairCampoJSON(Objeto: TJSONObject; Campo: string): string;
var
  Valor: TJSONValue;
begin
  Valor := Objeto.GetValue(Campo);
  if Assigned(Valor) then
    Result := Valor.Value
  else
    Result := '';
end;

function TCotacaoService.ConverterDecimalAPI(Texto: string): Double;
var
  TextoNormalizado: string;
begin
  TextoNormalizado := StringReplace(Texto, '.', FormatSettings.DecimalSeparator, [rfReplaceAll]);
  TextoNormalizado := StringReplace(TextoNormalizado, ',', FormatSettings.DecimalSeparator, [rfReplaceAll]);
  Result := StrToFloatDef(TextoNormalizado, 0);
end;

function TCotacaoService.ConsultarCotacao(MoedaOrigem: string; MoedaDestino: string): TCotacaoModel;
var
  ChavePar: string;
  ObjetoRaiz: TJSONObject;
  ObjetoCotacao: TJSONObject;
begin
  ChavePar := MoedaOrigem + MoedaDestino;

  FRESTRequest.Resource := 'json/last/' + MoedaOrigem + '-' + MoedaDestino;
  FRESTRequest.Params.Clear;

  try
    FRESTRequest.Execute;
  except
    on Erro: Exception do
      raise Exception.Create('Erro ao conectar com a API de cotação: ' + Erro.Message);
  end;

  if FRESTResponse.StatusCode <> 200 then
    raise Exception.Create('API retornou status ' + IntToStr(FRESTResponse.StatusCode) + '. Verifique o par de moedas informado.');

  ObjetoRaiz := TJSONObject.ParseJSONValue(FRESTResponse.Content) as TJSONObject;
  if not Assigned(ObjetoRaiz) then
    raise Exception.Create('Resposta inválida da API de cotação.');

  try
    ObjetoCotacao := ObjetoRaiz.GetValue(ChavePar) as TJSONObject;
    if not Assigned(ObjetoCotacao) then
      raise Exception.Create('Par de moedas "' + MoedaOrigem + '-' + MoedaDestino + '" não encontrado na resposta.');

    Result := TCotacaoModel.Create;
    Result.MoedaOrigem := ExtrairCampoJSON(ObjetoCotacao, 'code');
    Result.MoedaDestino := ExtrairCampoJSON(ObjetoCotacao, 'codein');
    Result.NomeMoeda := ExtrairCampoJSON(ObjetoCotacao, 'name');
    Result.ValorCompra := ConverterDecimalAPI(ExtrairCampoJSON(ObjetoCotacao, 'bid'));
    Result.ValorVenda := ConverterDecimalAPI(ExtrairCampoJSON(ObjetoCotacao, 'ask'));
    Result.Variacao := ConverterDecimalAPI(ExtrairCampoJSON(ObjetoCotacao, 'pctChange'));
    Result.DataConsulta := Now;
  finally
    ObjetoRaiz.Free;
  end;
end;

end.
