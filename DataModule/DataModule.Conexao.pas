unit DataModule.Conexao;

interface

uses
  System.SysUtils, System.Classes, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Error, FireDAC.UI.Intf, FireDAC.Phys.Intf, FireDAC.Stan.Def,
  FireDAC.Stan.Pool, FireDAC.Stan.Async, FireDAC.Phys, FireDAC.Phys.PG,
  FireDAC.Phys.PGDef, FireDAC.VCLUI.Wait, Data.DB, FireDAC.Comp.Client,
  FireDAC.Stan.Param, FireDAC.DatS, FireDAC.DApt.Intf, FireDAC.DApt,
  FireDAC.Comp.DataSet;

type
  TDMConexao = class(TDataModule)
    FDConnection: TFDConnection;
    FDPhysPgDriverLink: TFDPhysPgDriverLink;
    qryUsuarios: TFDQuery;
    qryUsuariosid: TIntegerField;
    qryUsuariosnome: TStringField;
    qryUsuariosemail: TStringField;
    qryUsuariossenha: TStringField;
    qryUsuariosagencia: TStringField;
    qryUsuariosconta: TStringField;
    qryUsuariosativo: TBooleanField;
    qryUsuariosdata_criacao: TDateTimeField;
    qryUsuariosultimo_acesso: TDateTimeField;
    qryContas: TFDQuery;
    qryTransacoes: TFDQuery;
    qryContasid: TIntegerField;
    qryContasusuario_id: TIntegerField;
    qryContasagencia: TStringField;
    qryContasnumero_conta: TStringField;
    qryContasdigito: TStringField;
    qryContassaldo: TBCDField;
    qryContaslimite: TBCDField;
    qryContastipo_conta: TStringField;
    qryContasativa: TBooleanField;
    qryContasdata_abertura: TDateTimeField;
    dsUsuarios: TDataSource;
    dsContas: TDataSource;
    dsTransacoes: TDataSource;
    procedure DataModuleCreate(Sender: TObject);
    procedure DataModuleDestroy(Sender: TObject);
  private
    FConectado: Boolean;
    procedure ConfigurarConexao;
    procedure CriarTabelas;
  public
    function Conectar: Boolean;
    procedure Desconectar;
    function TestarConexao: Boolean;
    procedure IniciarTransacao;
    procedure ConfirmarTransacao;
    procedure CancelarTransacao;
    
    property Conectado: Boolean read FConectado;
  end;

var
  DMConexao: TDMConexao;

implementation

{%CLASSGROUP 'Vcl.Controls.TControl'}

{$R *.dfm}

{ TDMConexao }

procedure TDMConexao.DataModuleCreate(Sender: TObject);
begin
  FConectado := False;
  ConfigurarConexao;
end;

procedure TDMConexao.DataModuleDestroy(Sender: TObject);
begin
  if FConectado then
    Desconectar;
end;

procedure TDMConexao.ConfigurarConexao;
begin
  FDConnection.Connected := False;

  FDConnection.Params.Clear;
  FDConnection.Params.Add('DriverID=PG');
  FDConnection.Params.Add('Server=localhost');
  FDConnection.Params.Add('Port=5432');
  FDConnection.Params.Add('Database=banco_athens');
  FDConnection.Params.Add('User_Name=postgres');
  FDConnection.Params.Add('Password=senha');
  FDConnection.Params.Add('CharacterSet=UTF8');
  FDPhysPgDriverLink.VendorLib := 'libpq.dll';

  FDConnection.FormatOptions.MapRules.Clear;
  FDConnection.FormatOptions.OwnMapRules := True;

  qryUsuarios.FormatOptions.OwnMapRules := True;
  qryUsuarios.FormatOptions.MapRules.Clear;
  qryContas.FormatOptions.OwnMapRules := True;
  qryContas.FormatOptions.MapRules.Clear;
  qryTransacoes.FormatOptions.OwnMapRules := True;
  qryTransacoes.FormatOptions.MapRules.Clear;
end;

function TDMConexao.Conectar: Boolean;
begin
  Result := False;
  try
    if not FDConnection.Connected then
    begin
      FDConnection.Connected := True;
      FConectado := True;

      qryUsuarios.FormatOptions.StrsTrim := False;
      qryUsuarios.FormatOptions.StrsEmpty2Null := False;
      qryContas.FormatOptions.StrsTrim := False;
      qryContas.FormatOptions.StrsEmpty2Null := False;
      qryTransacoes.FormatOptions.StrsTrim := False;
      qryTransacoes.FormatOptions.StrsEmpty2Null := False;
      
      CriarTabelas;
      Result := True;
    end;
  except
    on E: Exception do
    begin
      FConectado := False;
      raise Exception.Create('Erro ao conectar ao banco de dados: ' + E.Message);
    end;
  end;
end;

procedure TDMConexao.Desconectar;
begin
  try
    if FDConnection.Connected then
    begin
      qryUsuarios.Close;
      qryContas.Close;
      qryTransacoes.Close;
      FDConnection.Connected := False;
      FConectado := False;
    end;
  except
    on E: Exception do
      raise Exception.Create('Erro ao desconectar: ' + E.Message);
  end;
end;

function TDMConexao.TestarConexao: Boolean;
begin
  Result := False;
  try
    Result := Conectar;
  except
    Result := False;
  end;
end;

procedure TDMConexao.CriarTabelas;
var
  SQL: TStringList;
begin
  SQL := TStringList.Create;
  try
    SQL.Clear;
    SQL.Add('CREATE TABLE IF NOT EXISTS usuarios (');
    SQL.Add('  id SERIAL PRIMARY KEY,');
    SQL.Add('  nome VARCHAR(100) NOT NULL,');
    SQL.Add('  email VARCHAR(100) UNIQUE NOT NULL,');
    SQL.Add('  senha VARCHAR(255) NOT NULL,');
    SQL.Add('  agencia VARCHAR(10) NOT NULL,');
    SQL.Add('  conta VARCHAR(20) NOT NULL,');
    SQL.Add('  ativo BOOLEAN DEFAULT TRUE,');
    SQL.Add('  data_criacao TIMESTAMP DEFAULT CURRENT_TIMESTAMP,');
    SQL.Add('  ultimo_acesso TIMESTAMP DEFAULT CURRENT_TIMESTAMP');
    SQL.Add(')');
    FDConnection.ExecSQL(SQL.Text);


    SQL.Clear;
    SQL.Add('CREATE TABLE IF NOT EXISTS contas (');
    SQL.Add('  id SERIAL PRIMARY KEY,');
    SQL.Add('  usuario_id INTEGER NOT NULL,');
    SQL.Add('  agencia VARCHAR(10) NOT NULL,');
    SQL.Add('  numero_conta VARCHAR(20) NOT NULL,');
    SQL.Add('  digito VARCHAR(2) NOT NULL,');
    SQL.Add('  saldo DECIMAL(15,2) DEFAULT 0,');
    SQL.Add('  limite DECIMAL(15,2) DEFAULT 0,');
    SQL.Add('  tipo_conta VARCHAR(20) DEFAULT ''CORRENTE'',');
    SQL.Add('  ativa BOOLEAN DEFAULT TRUE,');
    SQL.Add('  data_abertura TIMESTAMP DEFAULT CURRENT_TIMESTAMP,');
    SQL.Add('  FOREIGN KEY (usuario_id) REFERENCES usuarios(id) ON DELETE CASCADE');
    SQL.Add(')');
    FDConnection.ExecSQL(SQL.Text);

    SQL.Clear;
    SQL.Add('CREATE TABLE IF NOT EXISTS transacoes (');
    SQL.Add('  id SERIAL PRIMARY KEY,');
    SQL.Add('  conta_id INTEGER NOT NULL,');
    SQL.Add('  tipo_transacao VARCHAR(20) NOT NULL,');
    SQL.Add('  valor DECIMAL(15,2) NOT NULL,');
    SQL.Add('  descricao VARCHAR(255),');
    SQL.Add('  documento VARCHAR(50),');
    SQL.Add('  data_transacao TIMESTAMP DEFAULT CURRENT_TIMESTAMP,');
    SQL.Add('  status VARCHAR(20) DEFAULT ''CONCLUIDA'',');
    SQL.Add('  saldo_anterior DECIMAL(15,2),');
    SQL.Add('  saldo_posterior DECIMAL(15,2),');
    SQL.Add('  chave_pix VARCHAR(100),');
    SQL.Add('  conta_destino VARCHAR(50),');
    SQL.Add('  FOREIGN KEY (conta_id) REFERENCES contas(id) ON DELETE CASCADE');
    SQL.Add(')');
    FDConnection.ExecSQL(SQL.Text);

    FDConnection.ExecSQL('CREATE INDEX IF NOT EXISTS idx_contas_usuario ON contas(usuario_id)');
    FDConnection.ExecSQL('CREATE INDEX IF NOT EXISTS idx_transacoes_conta ON transacoes(conta_id)');
    FDConnection.ExecSQL('CREATE INDEX IF NOT EXISTS idx_transacoes_data ON transacoes(data_transacao)');

    SQL.Clear;
    SQL.Add('INSERT INTO usuarios (nome, email, senha, agencia, conta)');
    SQL.Add('SELECT ''Desenvolvedor Delphi'', ''dev@athens.com'', ''123456'', ''1234'', ''56789-0''');
    SQL.Add('WHERE NOT EXISTS (SELECT 1 FROM usuarios WHERE email = ''dev@athens.com'')');
    FDConnection.ExecSQL(SQL.Text);

    SQL.Clear;
    SQL.Add('INSERT INTO contas (usuario_id, agencia, numero_conta, digito, saldo, limite)');
    SQL.Add('SELECT id, ''1234'', ''56789'', ''0'', 20000.00, 5000.00');
    SQL.Add('FROM usuarios WHERE email = ''dev@athens.com''');
    SQL.Add('AND NOT EXISTS (SELECT 1 FROM contas WHERE usuario_id = (SELECT id FROM usuarios WHERE email = ''dev@athens.com''))');
    FDConnection.ExecSQL(SQL.Text);
    
  finally
    SQL.Free;
  end;
end;

procedure TDMConexao.IniciarTransacao;
begin
  if FDConnection.Connected then
    FDConnection.StartTransaction;
end;

procedure TDMConexao.ConfirmarTransacao;
begin
  if FDConnection.Connected and FDConnection.InTransaction then
    FDConnection.Commit;
end;

procedure TDMConexao.CancelarTransacao;
begin
  if FDConnection.Connected and FDConnection.InTransaction then
    FDConnection.Rollback;
end;

end.
