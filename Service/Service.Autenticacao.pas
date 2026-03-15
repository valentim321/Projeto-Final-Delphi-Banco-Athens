unit Service.Autenticacao;

interface

uses
  System.SysUtils,
  FireDAC.Comp.Client,
  Model.Usuario,
  Model.Conta,
  Repository.Usuario,
  DataModule.Conexao;

type
  TAutenticacaoService = class
  private
    FUsuarioRepository: TUsuarioRepository;
    FUsuarioLogado: TUsuario;
    FContaLogada: TConta;
    FDM: TDMConexao;

    procedure CarregarContaUsuario;

  public
    constructor Create(ADM: TDMConexao);
    destructor Destroy; override;

    function Login(const AAgencia, AConta, ASenha: string): Boolean;
    procedure Logout;

    function UsuarioEstaLogado: Boolean;
    function ObterUsuarioLogado: TUsuario;
    function ObterContaLogada: TConta;

    procedure AtualizarSaldoConta;

    property UsuarioLogado: TUsuario read FUsuarioLogado;
    property ContaLogada: TConta read FContaLogada;
  end;

var
  AutenticacaoService: TAutenticacaoService;

implementation

{ TAutenticacaoService }

constructor TAutenticacaoService.Create(ADM: TDMConexao);
begin
  inherited Create;

  FDM := ADM;
  FUsuarioRepository := TUsuarioRepository.Create(ADM);

  FUsuarioLogado := nil;
  FContaLogada := nil;
end;

destructor TAutenticacaoService.Destroy;
begin
  if Assigned(FUsuarioLogado) then
    FreeAndNil(FUsuarioLogado);

  if Assigned(FContaLogada) then
    FreeAndNil(FContaLogada);

  FUsuarioRepository.Free;

  inherited;
end;

function TAutenticacaoService.Login(
  const AAgencia,
  AConta,
  ASenha: string): Boolean;
begin
  Result := False;

  if Trim(AAgencia) = '' then
    raise Exception.Create('Agência não informada');

  if Trim(AConta) = '' then
    raise Exception.Create('Conta não informada');

  if Trim(ASenha) = '' then
    raise Exception.Create('Senha não informada');

  try

    if Assigned(FUsuarioLogado) then
      FreeAndNil(FUsuarioLogado);

    FUsuarioLogado :=
      FUsuarioRepository.Autenticar(AAgencia, AConta, ASenha);

    if Assigned(FUsuarioLogado) then
    begin

      FUsuarioRepository.AtualizarUltimoAcesso(FUsuarioLogado.Id);

      FUsuarioLogado.AtualizarUltimoAcesso;

      CarregarContaUsuario;

      Result := True;

    end
    else
      raise Exception.Create('Agência, conta ou senha inválidos');

  except
    on E: Exception do
    begin
      if Assigned(FUsuarioLogado) then
        FreeAndNil(FUsuarioLogado);

      raise;
    end;
  end;
end;

procedure TAutenticacaoService.CarregarContaUsuario;
var
  qry: TFDQuery;
begin

  if not Assigned(FUsuarioLogado) then
    Exit;

  if Assigned(FContaLogada) then
    FreeAndNil(FContaLogada);

  qry := TFDQuery.Create(nil);

  try

    qry.Connection := FDM.FDConnection;

    qry.SQL.Text :=
      'SELECT * FROM contas ' +
      'WHERE usuario_id = :usuario_id ' +
      'AND ativa = TRUE ' +
      'LIMIT 1';

    qry.ParamByName('usuario_id').AsInteger := FUsuarioLogado.Id;

    qry.Open;

    if not qry.IsEmpty then
    begin

      FContaLogada := TConta.Create;

      FContaLogada.Id :=
        qry.FieldByName('id').AsInteger;

      FContaLogada.UsuarioId :=
        qry.FieldByName('usuario_id').AsInteger;

      FContaLogada.Agencia :=
        qry.FieldByName('agencia').AsString;

      FContaLogada.NumeroConta :=
        qry.FieldByName('numero_conta').AsString;

      FContaLogada.Digito :=
        qry.FieldByName('digito').AsString;

      FContaLogada.Saldo :=
        qry.FieldByName('saldo').AsCurrency;

      FContaLogada.Limite :=
        qry.FieldByName('limite').AsCurrency;

      FContaLogada.Ativa :=
        qry.FieldByName('ativa').AsBoolean;

      FContaLogada.DataAbertura :=
        qry.FieldByName('data_abertura').AsDateTime;

    end
    else
      raise Exception.Create('Conta não encontrada para o usuário');

  finally
    qry.Free;
  end;

end;

procedure TAutenticacaoService.AtualizarSaldoConta;
begin
  CarregarContaUsuario;
end;

procedure TAutenticacaoService.Logout;
begin

  if Assigned(FUsuarioLogado) then
    FreeAndNil(FUsuarioLogado);

  if Assigned(FContaLogada) then
    FreeAndNil(FContaLogada);

end;

function TAutenticacaoService.UsuarioEstaLogado: Boolean;
begin
  Result := Assigned(FUsuarioLogado);
end;

function TAutenticacaoService.ObterUsuarioLogado: TUsuario;
begin

  if not UsuarioEstaLogado then
    raise Exception.Create('Nenhum usuário logado');

  Result := FUsuarioLogado;

end;

function TAutenticacaoService.ObterContaLogada: TConta;
begin

  if not Assigned(FContaLogada) then
    raise Exception.Create('Conta não encontrada. Faça o login novamente.');

  Result := FContaLogada;

end;

end.
