program ControleFinanceiro;

uses
  Vcl.Forms,
  TelaPrincipal in 'View\TelaPrincipal.pas' {frmTelaPrincipal},
  DataModulePrincipal in 'DataModule\DataModulePrincipal.pas' {dtmPrincipal: TDataModule},
  Model.Conta in 'Model\Model.Conta.pas',
  Model.Lancamento in 'Model\Model.Lancamento.pas',
  Repository.Conta in 'Repository\Repository.Conta.pas',
  Repository.Lancamento in 'Repository\Repository.Lancamento.pas',
  Service.Conta in 'Service\Service.Conta.pas',
  Service.Lancamento in 'Service\Service.Lancamento.pas',
  Controller.Conta in 'Controller\Controller.Conta.pas',
  Controller.Lancamento in 'Controller\Controller.Lancamento.pas',
  Factory.Aplicacao in 'Factory\Factory.Aplicacao.pas',
  TelaCadastroLancamento in 'View\TelaCadastroLancamento.pas' {frmTelaCadastroLancamento},
  TelaCadastroConta in 'View\TelaCadastroConta.pas' {frmTelaCadastroConta},
  TelaContas in 'View\TelaContas.pas' {frmTelaContas},
  TelaCotacao in 'View\TelaCotacao.pas' {frmTelaCotacao},
  Model.Cotacao in 'Model\Model.Cotacao.pas',
  Service.Cotacao in 'Service\Service.Cotacao.pas',
  Controller.Cotacao in 'Controller\Controller.Cotacao.pas';

{$R *.res}

begin
  Application.Initialize;
  Application.MainFormOnTaskbar := True;
  Application.CreateForm(TdtmPrincipal, dtmPrincipal);
  Application.CreateForm(TfrmTelaPrincipal, frmTelaPrincipal);
  Application.Run;
end.
