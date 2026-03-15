unit Model.Usuario;

interface

uses
  System.SysUtils;

type
  TUsuario = class
  private
    FId: Integer;
    FNome: string;
    FEmail: string;
    FSenha: string;
    FAgencia: string;
    FConta: string;
    FAtivo: Boolean;
    FDataCriacao: TDateTime;
    FUltimoAcesso: TDateTime;
  public
    constructor Create;
    destructor Destroy; override;

    function ValidarEmail: Boolean;
    procedure AtualizarUltimoAcesso;

    property Id: Integer read FId write FId;
    property Nome: string read FNome write FNome;
    property Email: string read FEmail write FEmail;
    property Senha: string read FSenha write FSenha;
    property Agencia: string read FAgencia write FAgencia;
    property Conta: string read FConta write FConta;
    property Ativo: Boolean read FAtivo write FAtivo;
    property DataCriacao: TDateTime read FDataCriacao write FDataCriacao;
    property UltimoAcesso: TDateTime read FUltimoAcesso write FUltimoAcesso;
  end;

implementation

uses
  System.RegularExpressions;

{ TUsuario }

constructor TUsuario.Create;
begin
  inherited Create;
  FId := 0;
  FAtivo := True;
  FDataCriacao := Now;
  FUltimoAcesso := Now;
end;

destructor TUsuario.Destroy;
begin
  inherited;
end;

function TUsuario.ValidarEmail: Boolean;
const
  EMAIL_PATTERN = '^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$';
begin
  Result := TRegEx.IsMatch(FEmail, EMAIL_PATTERN);
end;

procedure TUsuario.AtualizarUltimoAcesso;
begin
  FUltimoAcesso := Now;
end;

end.
