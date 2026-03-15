unit Repository.Usuario;

interface

uses
  System.SysUtils,
  FireDAC.Comp.Client,
  Model.Usuario,
  DataModule.Conexao;

type
  TUsuarioRepository = class
  private
    FDM: TDMConexao;
  public
    constructor Create(ADM: TDMConexao);

    function Autenticar(const AAgencia, AConta, ASenha: string): TUsuario;
    function BuscarPorEmail(const AEmail: string): TUsuario;
    function Inserir(AUsuario: TUsuario): Boolean;
    procedure AtualizarUltimoAcesso(const AId: Integer);
  end;

implementation

{ TUsuarioRepository }

constructor TUsuarioRepository.Create(ADM: TDMConexao);
begin
  inherited Create;
  FDM := ADM;
end;

function TUsuarioRepository.Autenticar(const AAgencia, AConta, ASenha: string): TUsuario;
var
  Q: TFDQuery;
begin
  Result := nil;

  Q := TFDQuery.Create(nil);
  try
    Q.Connection := FDM.FDConnection;

    Q.SQL.Text :=
      'SELECT * FROM usuarios ' +
      'WHERE agencia = :agencia ' +
      'AND conta = :conta ' +
      'AND senha = :senha ' +
      'AND ativo = TRUE';

    Q.ParamByName('agencia').Value := AAgencia;
    Q.ParamByName('conta').Value := AConta;
    Q.ParamByName('senha').Value := ASenha;

    Q.Open;

    if not Q.IsEmpty then
    begin
      Result := TUsuario.Create;
      Result.Id := Q.FieldByName('id').AsInteger;
      Result.Nome := Q.FieldByName('nome').AsString;
      Result.Email := Q.FieldByName('email').AsString;
      Result.Senha := Q.FieldByName('senha').AsString;
      Result.Agencia := Q.FieldByName('agencia').AsString;
      Result.Conta := Q.FieldByName('conta').AsString;
      Result.Ativo := Q.FieldByName('ativo').AsBoolean;
      Result.DataCriacao := Q.FieldByName('data_criacao').AsDateTime;
      Result.UltimoAcesso := Q.FieldByName('ultimo_acesso').AsDateTime;
    end;

  finally
    Q.Free;
  end;
end;

function TUsuarioRepository.BuscarPorEmail(const AEmail: string): TUsuario;
var
  Q: TFDQuery;
begin
  Result := nil;

  Q := TFDQuery.Create(nil);
  try
    Q.Connection := FDM.FDConnection;

    Q.SQL.Text :=
      'SELECT id, nome, email FROM usuarios WHERE email = :email';

    Q.ParamByName('email').Value := AEmail;

    Q.Open;

    if not Q.IsEmpty then
    begin
      Result := TUsuario.Create;
      Result.Id := Q.FieldByName('id').AsInteger;
      Result.Nome := Q.FieldByName('nome').AsString;
      Result.Email := Q.FieldByName('email').AsString;
    end;

  finally
    Q.Free;
  end;
end;

function TUsuarioRepository.Inserir(AUsuario: TUsuario): Boolean;
var
  Q: TFDQuery;
  NovoId: Integer;
  Agencia, NumeroConta, Digito: string;
  PosHifen: Integer;
begin
  Result := False;

  Q := TFDQuery.Create(nil);
  try
    Q.Connection := FDM.FDConnection;

    Q.SQL.Text :=
      'INSERT INTO usuarios (nome, email, senha, agencia, conta) ' +
      'VALUES (:nome, :email, :senha, :agencia, :conta) ' +
      'RETURNING id';

    Q.ParamByName('nome').Value    := AUsuario.Nome;
    Q.ParamByName('email').Value   := AUsuario.Email;
    Q.ParamByName('senha').Value   := AUsuario.Senha;
    Q.ParamByName('agencia').Value := AUsuario.Agencia;
    Q.ParamByName('conta').Value   := AUsuario.Conta;

    Q.Open;

    if not Q.IsEmpty then
    begin
      NovoId := Q.FieldByName('id').AsInteger;
      AUsuario.Id := NovoId;
      Q.Close;

      Agencia := AUsuario.Agencia;
      PosHifen := Pos('-', AUsuario.Conta);
      if PosHifen > 0 then
      begin
        NumeroConta := Copy(AUsuario.Conta, 1, PosHifen - 1);
        Digito      := Copy(AUsuario.Conta, PosHifen + 1, Length(AUsuario.Conta));
      end
      else
      begin
        NumeroConta := AUsuario.Conta;
        Digito      := '0';
      end;

      Q.SQL.Text :=
        'INSERT INTO contas (usuario_id, agencia, numero_conta, digito, saldo, limite, ativa) ' +
        'VALUES (:usuario_id, :agencia, :numero_conta, :digito, 20000.00, 0, TRUE)';

      Q.ParamByName('usuario_id').AsInteger  := NovoId;
      Q.ParamByName('agencia').AsString      := Agencia;
      Q.ParamByName('numero_conta').AsString := NumeroConta;
      Q.ParamByName('digito').AsString       := Digito;

      Q.ExecSQL;
    end;

    Result := True;

  finally
    Q.Free;
  end;
end;

procedure TUsuarioRepository.AtualizarUltimoAcesso(const AId: Integer);
var
  Q: TFDQuery;
begin
  Q := TFDQuery.Create(nil);
  try
    Q.Connection := FDM.FDConnection;

    Q.SQL.Text :=
      'UPDATE usuarios SET ultimo_acesso = CURRENT_TIMESTAMP WHERE id = :id';

    Q.ParamByName('id').Value := AId;

    Q.ExecSQL;

  finally
    Q.Free;
  end;
end;

end.
```

