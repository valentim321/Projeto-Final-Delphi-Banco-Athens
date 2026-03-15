unit View.Main;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes,
  Vcl.Graphics, Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.ExtCtrls, Vcl.StdCtrls,
  System.UITypes, Banking.Interfaces;

type
  TfrmMain = class(TForm)
    pnlSidebar: TPanel;
    pnlSidebarHeader: TPanel;
    lblBankName: TLabel;
    pnlMenuContainer: TPanel;
    lblMenuTitle: TLabel;
    btnDashboard: TButton;
    btnExtrato: TButton;
    btnTransferencia: TButton;
    pnlSidebarFooter: TPanel;
    btnSair: TButton;
    pnlHeader: TPanel;
    lblUltimoAcesso: TLabel;
    lblUserName: TLabel;
    lblUserAccount: TLabel;
    pnlUserAvatar: TPanel;
    pnlMainContainer: TPanel;
    procedure FormCreate(Sender: TObject);
    procedure btnDashboardClick(Sender: TObject);
    procedure btnExtratoClick(Sender: TObject);
    procedure btnTransferenciaClick(Sender: TObject);
    procedure btnSairClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
  private
    FFormAtivo: TForm;
    procedure NavegarPara(AFormClass: TFormClass);
    procedure HighlightButton(AButton: TButton);
    procedure CarregarDadosUsuario;
  public
  end;

var
  frmMain: TfrmMain;

implementation

{$R *.dfm}

uses
  View.Dashboard, View.Extrato, View.Transferencia, Service.Autenticacao,
  Model.Usuario;

procedure TfrmMain.FormCreate(Sender: TObject);
begin
  FFormAtivo := nil;
end;

procedure TfrmMain.FormShow(Sender: TObject);
begin
  CarregarDadosUsuario;

  NavegarPara(TfrmDashboard);
  HighlightButton(btnDashboard);
end;

procedure TfrmMain.CarregarDadosUsuario;
var
  Usuario: TUsuario;
begin
  if not Assigned(AutenticacaoService) then
  begin
    ShowMessage('Erro: Serviço de autenticação não inicializado');
    Exit;
  end;
  
  if not AutenticacaoService.UsuarioEstaLogado then
  begin
    ShowMessage('Erro: Nenhum usuário logado');
    Application.Terminate;
    Exit;
  end;
  
  try
    Usuario := AutenticacaoService.ObterUsuarioLogado;

    lblUserName.Caption := Usuario.Nome;
    lblUserAccount.Caption := 'Ag: ' + Usuario.Agencia + ' | CC: ' + Usuario.Conta;

    lblUltimoAcesso.Caption := 'Último acesso: ' + 
                               FormatDateTime('dd/mm/yyyy', Usuario.UltimoAcesso) + 
                               ' às ' + 
                               FormatDateTime('hh:nn', Usuario.UltimoAcesso);
  except
    on E: Exception do
    begin
      ShowMessage('Erro ao carregar dados do usuário: ' + E.Message);
      Application.Terminate;
    end;
  end;
end;

procedure TfrmMain.HighlightButton(AButton: TButton);
begin
  btnDashboard.Font.Color := $C0C0C0;
  btnExtrato.Font.Color := $C0C0C0;
  btnTransferencia.Font.Color := $C0C0C0;

  AButton.Font.Color := clWhite;
end;

procedure TfrmMain.NavegarPara(AFormClass: TFormClass);
var
  BankingView: IBankingView;
begin
  if Assigned(FFormAtivo) and (FFormAtivo.ClassType = AFormClass) then
    Exit;

  if Assigned(FFormAtivo) then
  begin
    FFormAtivo.Close;
    FreeAndNil(FFormAtivo);
  end;

  FFormAtivo := AFormClass.Create(Self);
  FFormAtivo.BorderStyle := bsNone;
  FFormAtivo.Parent := pnlMainContainer;
  FFormAtivo.Align := alClient;
  FFormAtivo.Show;

  if Supports(FFormAtivo, IBankingView, BankingView) then
    BankingView.AtualizarDados;
end;

procedure TfrmMain.btnDashboardClick(Sender: TObject);
begin
  NavegarPara(TfrmDashboard);
  HighlightButton(btnDashboard);
end;

procedure TfrmMain.btnExtratoClick(Sender: TObject);
begin
  NavegarPara(TfrmExtrato);
  HighlightButton(btnExtrato);
end;

procedure TfrmMain.btnTransferenciaClick(Sender: TObject);
begin
  NavegarPara(TfrmTransferencia);
  HighlightButton(btnTransferencia);
end;

procedure TfrmMain.btnSairClick(Sender: TObject);
begin
  if MessageDlg('Deseja realmente sair do sistema?', mtConfirmation, [mbYes, mbNo], 0) = mrYes then
  begin
    // Fazer logout
    if Assigned(AutenticacaoService) then
      AutenticacaoService.Logout;
      
    Application.Terminate;
  end;
end;

end.
