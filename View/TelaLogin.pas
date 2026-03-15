unit TelaLogin;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes,
  Vcl.Graphics, Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.ExtCtrls, Vcl.StdCtrls,
  Vcl.Buttons, Vcl.Imaging.pngimage, Vcl.Imaging.jpeg, System.UITypes;

type
  TTelaDeLogin = class(TForm)
    pnlPincipal: TPanel;
    pnlrodape: TPanel;
    pnllog: TPanel;
    pnlRodapeName: TPanel;
    pnlLogin: TPanel;
    lblLogin: TLabel;
    pnlUser: TPanel;
    pnlPassword: TPanel;
    shpUser: TShape;
    shpPassword: TShape;
    edtUser: TEdit;
    edtPassword: TEdit;
    imgLogo: TImage;
    pbSingIn: TPaintBox;
    pbCadastrar: TPaintBox;
    lblNomeBanco: TLabel;
    lblNomeBanco2: TLabel;
    pnlAgencia: TPanel;
    shpAgencia: TShape;
    edtAgencia: TEdit;
    procedure ManipularStyleLogin;
    procedure MakeRounded(Control: TWinControl; Radius: Integer = 20);
    procedure Limpar(sender: TObject);
    procedure FormActivate(Sender: TObject);
    procedure pbSingInPaint(Sender: TObject);
    procedure pbCadastrarPaint(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure pbCadastrarClick(Sender: TObject);
    procedure pbSingInClick(Sender: TObject);
    procedure edtPasswordKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure edtUserKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure edtAgenciaKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
  private
    procedure DrawButton(PaintBox: TPaintBox; const Texto: string);
    procedure SetupUI;
    function ValidarCampos: Boolean;
  public
  end;

var
  TelaDeLogin: TTelaDeLogin;
  FFirstActivate: Boolean;

implementation

{$R *.dfm}

uses
  DataModule.Conexao, Service.Autenticacao, View.Main, View.Cadastrar;


procedure TTelaDeLogin.FormShow(Sender: TObject);
begin
  SetupUI;
  FFirstActivate := True;

  if not Assigned(DMConexao) then
  begin
    ShowMessage('ERRO CRÍTICO: DataModule não foi inicializado!' + sLineBreak +
                'O sistema será encerrado.');
    Application.Terminate;
    Exit;
  end;

  try
    if not DMConexao.Conectado then
    begin
      if not DMConexao.Conectar then
      begin
        ShowMessage('Falha ao conectar ao banco de dados.' + sLineBreak + sLineBreak +
                    'Verifique se:' + sLineBreak +
                    '1. O PostgreSQL está rodando' + sLineBreak +
                    '2. O banco "banco_athens" existe' + sLineBreak +
                    '3. Usuário: postgres / Senha: postgres' + sLineBreak +
                    '4. Porta: 5432');
        Application.Terminate;
        Exit;
      end;
    end;

    if not Assigned(AutenticacaoService) then
      AutenticacaoService := TAutenticacaoService.Create(DMConexao);
      
  except
    on E: Exception do
    begin
      ShowMessage('Erro ao conectar ao banco de dados:' + sLineBreak + sLineBreak +
                  E.Message + sLineBreak + sLineBreak +
                  'Verifique se:' + sLineBreak +
                  '1. O PostgreSQL está instalado e rodando' + sLineBreak +
                  '2. O banco "banco_athens" existe' + sLineBreak +
                  '3. O usuário "postgres" existe com senha "postgres"' + sLineBreak +
                  '4. O PostgreSQL está aceitando conexões na porta 5432' + sLineBreak +
                  '5. O arquivo libpq.dll está acessível');
      Application.Terminate;
    end;
  end;
end;

procedure TTelaDeLogin.SetupUI;
begin
  ManipularStyleLogin;
  
  MakeRounded(pnlPassword, 15);
  MakeRounded(pnlUser, 15);
  MakeRounded(pnlAgencia, 15);
  
  pnlUser.TabStop := False;
  pnlPassword.TabStop := False;
  pnlAgencia.TabStop := False;

  edtAgencia.TextHint := 'Agência (ex: 1234)';
  edtUser.TextHint := 'Conta (ex: 56789-0)';
  edtPassword.TextHint := 'Senha';
  edtPassword.PasswordChar := '*';
end;

procedure TTelaDeLogin.DrawButton(PaintBox: TPaintBox; const Texto: string);
var
  Rect: TRect;
  Flags: Integer;
begin
  Rect := PaintBox.ClientRect;
  
  PaintBox.Canvas.Brush.Color := TColor(RGB(85, 140, 255));
  PaintBox.Canvas.Pen.Color := PaintBox.Canvas.Brush.Color;
  
  PaintBox.Canvas.RoundRect(Rect.Left, Rect.Top, Rect.Right, Rect.Bottom, 20, 20);
  
  PaintBox.Canvas.Font.Color := clWhite;
  PaintBox.Canvas.Font.Size := 14;
  
  Flags := DT_CENTER or DT_VCENTER or DT_SINGLELINE;
  
  DrawText(PaintBox.Canvas.Handle, PChar(Texto), Length(Texto), Rect, Flags);
end;

function TTelaDeLogin.ValidarCampos: Boolean;
begin
  Result := False;
  
  if Trim(edtAgencia.Text) = '' then
  begin
    ShowMessage('Por favor, informe a agência');
    edtAgencia.SetFocus;
    Exit;
  end;
  
  if Trim(edtUser.Text) = '' then
  begin
    ShowMessage('Por favor, informe a conta');
    edtUser.SetFocus;
    Exit;
  end;
  
  if Trim(edtPassword.Text) = '' then
  begin
    ShowMessage('Por favor, informe a senha');
    edtPassword.SetFocus;
    Exit;
  end;
  
  Result := True;
end;

procedure TTelaDeLogin.pbSingInClick(Sender: TObject);
begin
  if not ValidarCampos then
    Exit;

  if not Assigned(AutenticacaoService) then
  begin
    ShowMessage('Erro: Serviço de autenticação não foi inicializado.' + sLineBreak +
                'Tente reiniciar o sistema.');
    Exit;
  end;
    
  try
    if AutenticacaoService.Login(edtAgencia.Text, edtUser.Text, edtPassword.Text) then
    begin
      if not Assigned(frmMain) then
        frmMain := TfrmMain.Create(nil);
        
      frmMain.Show;
      Self.Hide;
    end;
  except
    on E: Exception do
      ShowMessage('Erro ao fazer login: ' + E.Message);
  end;
end;

procedure TTelaDeLogin.edtAgenciaKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = VK_RETURN then
  begin
    Key := 0;
    edtUser.SetFocus;
  end;
end;

procedure TTelaDeLogin.edtUserKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = VK_RETURN then
  begin
    Key := 0;
    edtPassword.SetFocus;
  end;
end;

procedure TTelaDeLogin.edtPasswordKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = VK_RETURN then
  begin
    Key := 0;
    pbSingInClick(pbSingIn);
  end;
end;

procedure TTelaDeLogin.FormActivate(Sender: TObject);
begin
  if FFirstActivate then
  begin
    FFirstActivate := False;
    pnlPincipal.SetFocus;
  end;
end;


procedure TTelaDeLogin.Limpar(Sender: TObject);
var
  Edit: TEdit;
begin
  if not (Sender is TEdit) then
    Exit;
    
  Edit := Sender as TEdit;
  
  if (Edit = edtAgencia) and (Edit.Text = 'Agencia') then
  begin
    Edit.Text := '';
    Edit.Font.Color := clBlack;
  end;
  
  if (Edit = edtUser) and (Edit.Text = 'User') then
  begin
    Edit.Text := '';
    Edit.Font.Color := clBlack;
  end;
  
  if (Edit = edtPassword) and (Edit.Text = 'Password') then
  begin
    Edit.Text := '';
    edtPassword.PasswordChar := '*';
    Edit.Font.Color := clBlack;
  end;
end;

procedure TTelaDeLogin.MakeRounded(Control: TWinControl; Radius: Integer = 20);
var
  R: TRect;
  Rgn: HRGN;
begin
  if not Assigned(Control) then Exit;
  R := Control.ClientRect;
  Rgn := CreateRoundRectRgn(R.Left, R.Top, R.Right, R.Bottom, Radius, Radius);
  SetWindowRgn(Control.Handle, Rgn, True);
  Control.Invalidate;
end;

procedure TTelaDeLogin.ManipularStyleLogin;
begin
  LblLogin.Caption := 'Login';
  LblLogin.Font.Name := 'Segoe UI Semibold';
  LblLogin.Font.Size := 32;
  LblLogin.Font.Color := clWhite;
  LblLogin.Alignment := taCenter;
  LblLogin.AutoSize := False;
  LblLogin.Transparent := True;
end;

procedure TTelaDeLogin.pbCadastrarClick(Sender: TObject);
var
  FormCadastro: TfrmCadastrar;
begin
  try
    FormCadastro := TfrmCadastrar.Create(nil);
    try
      FormCadastro.ShowModal;
    finally
      FormCadastro.Free;
    end;
  except
    on E: Exception do
      ShowMessage('Erro ao abrir tela de cadastro: ' + E.Message);
  end;
end;

procedure TTelaDeLogin.pbSingInPaint(Sender: TObject);
begin
  DrawButton(pbSingIn, 'Sign In');
end;

procedure TTelaDeLogin.pbCadastrarPaint(Sender: TObject);
begin
  DrawButton(pbCadastrar, 'Register');
end;

end.
