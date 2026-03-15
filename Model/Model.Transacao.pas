unit Model.Transacao;

interface

uses
  System.SysUtils;

type
  TTipoTransacao = (ttDebito, ttCredito, ttPix, ttTed, ttBoleto);
  TStatusTransacao = (stPendente, stProcessando, stConcluida, stCancelada, stEstornada);
  
  TTransacao = class
  private
    FId: Integer;
    FContaId: Integer;
    FTipoTransacao: TTipoTransacao;
    FValor: Currency;
    FDescricao: string;
    FDocumento: string;
    FDataTransacao: TDateTime;
    FStatus: TStatusTransacao;
    FSaldoAnterior: Currency;
    FSaldoPosterior: Currency;
    FChavePix: string;
    FContaDestino: string;
  public
    constructor Create;
    destructor Destroy; override;

    property Id: Integer read FId write FId;
    property ContaId: Integer read FContaId write FContaId;
    property TipoTransacao: TTipoTransacao read FTipoTransacao write FTipoTransacao;
    property Valor: Currency read FValor write FValor;
    property Descricao: string read FDescricao write FDescricao;
    property Documento: string read FDocumento write FDocumento;
    property DataTransacao: TDateTime read FDataTransacao write FDataTransacao;
    property Status: TStatusTransacao read FStatus write FStatus;
    property SaldoAnterior: Currency read FSaldoAnterior write FSaldoAnterior;
    property SaldoPosterior: Currency read FSaldoPosterior write FSaldoPosterior;
    property ChavePix: string read FChavePix write FChavePix;
    property ContaDestino: string read FContaDestino write FContaDestino;
  end;

implementation

{ TTransacao }

constructor TTransacao.Create;
begin
  inherited Create;
  FId := 0;
  FDataTransacao := Now;
  FStatus := stPendente;
  FValor := 0;
end;

destructor TTransacao.Destroy;
begin
  inherited;
end;

end.
