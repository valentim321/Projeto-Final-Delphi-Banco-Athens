unit Model.Conta;

interface

uses
  System.SysUtils;

type
  TTipoConta = (tcCorrente, tcPoupanca, tcSalario);
  
  TConta = class
  private
    FId: Integer;
    FUsuarioId: Integer;
    FAgencia: string;
    FNumeroConta: string;
    FDigito: string;
    FSaldo: Currency;
    FLimite: Currency;
    FTipoConta: TTipoConta;
    FAtiva: Boolean;
    FDataAbertura: TDateTime;
  public
    constructor Create;
    destructor Destroy; override;

    function Debitar(const AValor: Currency): Boolean;
    function Creditar(const AValor: Currency): Boolean;
    function VerificarSaldoDisponivel: Currency;
    function PodeRealizarTransacao(const AValor: Currency): Boolean;

    property Id: Integer read FId write FId;
    property UsuarioId: Integer read FUsuarioId write FUsuarioId;
    property Agencia: string read FAgencia write FAgencia;
    property NumeroConta: string read FNumeroConta write FNumeroConta;
    property Digito: string read FDigito write FDigito;
    property Saldo: Currency read FSaldo write FSaldo;
    property Limite: Currency read FLimite write FLimite;
    property TipoConta: TTipoConta read FTipoConta write FTipoConta;
    property Ativa: Boolean read FAtiva write FAtiva;
    property DataAbertura: TDateTime read FDataAbertura write FDataAbertura;
  end;

implementation

{ TConta }

constructor TConta.Create;
begin
  inherited Create;
  FId := 0;
  FSaldo := 0;
  FLimite := 0;
  FAtiva := True;
  FTipoConta := tcCorrente;
  FDataAbertura := Now;
end;

destructor TConta.Destroy;
begin
  inherited;
end;

function TConta.Debitar(const AValor: Currency): Boolean;
begin
  Result := False;
  
  if not FAtiva then
    raise Exception.Create('Conta inativa');
    
  if AValor <= 0 then
    raise Exception.Create('Valor inválido para débito');
    
  if not PodeRealizarTransacao(AValor) then
    raise Exception.Create('Saldo insuficiente');
    
  FSaldo := FSaldo - AValor;
  Result := True;
end;

function TConta.Creditar(const AValor: Currency): Boolean;
begin
  Result := False;
  
  if not FAtiva then
    raise Exception.Create('Conta inativa');
    
  if AValor <= 0 then
    raise Exception.Create('Valor inválido para crédito');
    
  FSaldo := FSaldo + AValor;
  Result := True;
end;

function TConta.VerificarSaldoDisponivel: Currency;
begin
  Result := FSaldo + FLimite;
end;

function TConta.PodeRealizarTransacao(const AValor: Currency): Boolean;
begin
  Result := VerificarSaldoDisponivel >= AValor;
end;

end.
