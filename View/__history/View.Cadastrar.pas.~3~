unit View.Cadastrar;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes,
  Vcl.Graphics, Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.ExtCtrls, Vcl.StdCtrls,
  System.UITypes;

type
  TfrmCadastrar = class(TForm)
    pnlPrincipal: TPanel;
    pnlHeader: TPanel;
    lblTitulo: TLabel;
    pnlFormulario: TPanel;
    lblNome: TLabel;
    edtNome: TEdit;
    lblEmail: TLabel;
    edtEmail: TEdit;
    lblAgencia: TLabel;
    edtAgencia: TEdit;
    lblConta: TLabel;
    edtConta: TEdit;
    lblSenha: TLabel;
    edtSenha: TEdit;
    lblConfirmarSenha: TLabel;
    edtConfirmarSenha: TEdit;
    pnlBotoes: TPanel;
    btnCadastrar: TButton;
    btnCancelar: TButton;
    pnlRodape: TPanel;
    lblInfo: TLabel;
    procedure FormCreate(Sender: TObject);
    procedure btnCadastrarClick(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
  private
    function ValidarCampos: Boolean;
    function ValidarEmail(const AEmail: string): Boolean;
    procedure LimparFormulario;
    procedure ConfigurarUI;
  public
  end;

var
  frmCadastrar: TfrmCadastrar;

implementation

{$R *.dfm}

uses
  DataModule.Conexao, Model.Usuario, Repository.Usuario;

procedure TfrmCadastrar.FormCreate(Sender: TObject);
begin
  // DataModule já foi criado no projeto principal
  // Apenas verificar se existe
  if not Assigned(DMConexao) then
    raise Exception.Create('DataModule não foi inicializado');
end;

procedure TfrmCadastrar.FormShow(Sender: TObject);
begin
  ConfigurarUI;
  LimparFormulario;
  
  // Verificar se DataModule está conectado
  if not Assigned(DMConexao) then
  begin
    ShowMessage('Erro: DataModule não inicializado');
    Self.Close;
    Exit;
  end;
  
  // Verificar conexão com banco
  if not DMConexao.Conectado then
  begin
    try
      if not DMConexao.Conectar then
      begin
        ShowMessage('Erro ao conectar ao banco de dados');
        btnCadastrar.Enabled := False;
        Exit;
      end;
    except
      on E: Exception do
      begin
        ShowMessage('Erro ao conectar ao banco de dados: ' + E.Message);
        btnCadastrar.Enabled := False;
      end;
    end;
  end;
end;

procedure TfrmCadastrar.ConfigurarUI;
begin
  // Configurar aparência
  pnlPrincipal.Color := clWhite;
  pnlHeader.Color := TColor(RGB(85, 140, 255));
  pnlFormulario.Color := clWhite;
  pnlBotoes.Color := clWhite;
  pnlRodape.Color := TColor(RGB(240, 240, 240));
  
  // Configurar título
  lblTitulo.Font.Size := 18;
  lblTitulo.Font.Color := clWhite;
  lblTitulo.Font.Style := [fsBold];
  
  // Configurar senha
  edtSenha.PasswordChar := '*';
  edtConfirmarSenha.PasswordChar := '*';
  
  // Configurar placeholders
  edtNome.TextHint := 'Digite seu nome completo';
  edtEmail.TextHint := 'exemplo@email.com';
  edtAgencia.TextHint := 'Ex: 1234';
  edtConta.TextHint := 'Ex: 12345-6';
  edtSenha.TextHint := 'Mínimo 6 caracteres';
  edtConfirmarSenha.TextHint := 'Digite a senha novamente';
  
  // Configurar botões
  btnCadastrar.Font.Size := 12;
  btnCadastrar.Font.Style := [fsBold];
  btnCancelar.Font.Size := 12;
end;

function TfrmCadastrar.ValidarEmail(const AEmail: string): Boolean;
begin
  Result := (Pos('@', AEmail) > 0) and (Pos('.', AEmail) > 0);
end;

function TfrmCadastrar.ValidarCampos: Boolean;
begin
  Result := False;
  
  // Validar nome
  if Trim(edtNome.Text) = '' then
  begin
    ShowMessage('Por favor, informe o nome completo');
    edtNome.SetFocus;
    Exit;
  end;
  
  if Length(Trim(edtNome.Text)) < 3 then
  begin
    ShowMessage('Nome deve ter no mínimo 3 caracteres');
    edtNome.SetFocus;
    Exit;
  end;
  
  // Validar email
  if Trim(edtEmail.Text) = '' then
  begin
    ShowMessage('Por favor, informe o email');
    edtEmail.SetFocus;
    Exit;
  end;
  
  if not ValidarEmail(edtEmail.Text) then
  begin
    ShowMessage('Email inválido');
    edtEmail.SetFocus;
    Exit;
  end;
  
  // Validar agência
  if Trim(edtAgencia.Text) = '' then
  begin
    ShowMessage('Por favor, informe a agência');
    edtAgencia.SetFocus;
    Exit;
  end;
  
  // Validar conta
  if Trim(edtConta.Text) = '' then
  begin
    ShowMessage('Por favor, informe o número da conta');
    edtConta.SetFocus;
    Exit;
  end;
  
  // Validar senha
  if Trim(edtSenha.Text) = '' then
  begin
    ShowMessage('Por favor, informe a senha');
    edtSenha.SetFocus;
    Exit;
  end;
  
  if Length(edtSenha.Text) < 6 then
  begin
    ShowMessage('Senha deve ter no mínimo 6 caracteres');
    edtSenha.SetFocus;
    Exit;
  end;
  
  // Validar confirmação de senha
  if edtSenha.Text <> edtConfirmarSenha.Text then
  begin
    ShowMessage('As senhas não coincidem');
    edtConfirmarSenha.SetFocus;
    Exit;
  end;
  
  Result := True;
end;

procedure TfrmCadastrar.btnCadastrarClick(Sender: TObject);
var
  Usuario: TUsuario;
  Repository: TUsuarioRepository;
begin
  if not ValidarCampos then
    Exit;
    
  Usuario := nil;
  Repository := nil;
  
  try
    // Criar usuário
    Usuario := TUsuario.Create;
    Usuario.Nome := Trim(edtNome.Text);
    Usuario.Email := Trim(edtEmail.Text);
    Usuario.Agencia := Trim(edtAgencia.Text);
    Usuario.Conta := Trim(edtConta.Text);
    Usuario.Senha := edtSenha.Text;
    Usuario.Ativo := True;
    
    // Validar email
    if not Usuario.ValidarEmail then
    begin
      ShowMessage('Email inválido');
      Exit;
    end;
    
    // Criar repository e inserir
    Repository := TUsuarioRepository.Create(DMConexao);
    
    // Verificar se email já existe
    if Assigned(Repository.BuscarPorEmail(Usuario.Email)) then
    begin
      ShowMessage('Este email já está cadastrado');
      edtEmail.SetFocus;
      Exit;
    end;
    
    // Inserir usuário
    if Repository.Inserir(Usuario) then
    begin
      ShowMessage('Usuário cadastrado com sucesso!' + sLineBreak +
                  'Agência: ' + Usuario.Agencia + sLineBreak +
                  'Conta: ' + Usuario.Conta);
      LimparFormulario;
      
      // Fechar formulário
      if MessageDlg('Deseja fazer login agora?', mtConfirmation, [mbYes, mbNo], 0) = mrYes then
        Self.Close;
    end
    else
      ShowMessage('Erro ao cadastrar usuário');
      
  except
    on E: Exception do
      ShowMessage('Erro ao cadastrar: ' + E.Message);
  end;
  
  // Liberar objetos
  if Assigned(Usuario) then
    Usuario.Free;
  if Assigned(Repository) then
    Repository.Free;
end;

procedure TfrmCadastrar.btnCancelarClick(Sender: TObject);
begin
  if MessageDlg('Deseja cancelar o cadastro?', mtConfirmation, [mbYes, mbNo], 0) = mrYes then
    Self.Close;
end;

procedure TfrmCadastrar.LimparFormulario;
begin
  edtNome.Clear;
  edtEmail.Clear;
  edtAgencia.Clear;
  edtConta.Clear;
  edtSenha.Clear;
  edtConfirmarSenha.Clear;
  edtNome.SetFocus;
end;

end.
