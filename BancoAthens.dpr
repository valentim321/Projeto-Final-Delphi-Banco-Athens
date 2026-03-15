program BancoAthens;

uses
  Vcl.Forms,
  TelaLogin in 'View\TelaLogin.pas' {TelaDeLogin},
  View.Main in 'View\View.Main.pas' {frmMain},
  View.Dashboard in 'View\View.Dashboard.pas' {frmDashboard},
  View.Extrato in 'View\View.Extrato.pas' {frmExtrato},
  View.Transferencia in 'View\View.Transferencia.pas' {frmTransferencia},
  View.Cadastrar in 'View\View.Cadastrar.pas' {frmCadastrar},
  Banking.Interfaces in 'Utils\Banking.Interfaces.pas',
  Model.Usuario in 'Model\Model.Usuario.pas',
  Model.Conta in 'Model\Model.Conta.pas',
  Model.Transacao in 'Model\Model.Transacao.pas',
  DataModule.Conexao in 'DataModule\DataModule.Conexao.pas' {DMConexao: TDataModule},
  Repository.Usuario in 'Repository\Repository.Usuario.pas',
  Repository.Transacao in 'Repository\Repository.Transacao.pas',
  Service.Autenticacao in 'Service\Service.Autenticacao.pas',
  Service.Transacao in 'Service\Service.Transacao.pas';

{$R *.res}

begin
  Application.Initialize;
  Application.MainFormOnTaskbar := True;

  Application.CreateForm(TDMConexao, DMConexao);

  Application.CreateForm(TTelaDeLogin, TelaDeLogin);
  
  Application.Run;
end.

