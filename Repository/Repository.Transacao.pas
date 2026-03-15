unit Repository.Transacao;

interface

uses
  System.SysUtils,
  System.Classes,
  System.Generics.Collections,
  FireDAC.Comp.Client,
  FireDAC.Stan.Param,
  Data.DB,
  Model.Transacao,
  DataModule.Conexao;

type
  TTransacaoRepository = class
  private
    FDM: TDMConexao;
    function CarregarListaDe(AQry: TFDQuery): TObjectList<TTransacao>;

  public
    constructor Create(ADM: TDMConexao);
    destructor Destroy; override;

    function Inserir(ATransacao: TTransacao): Boolean;
    function BuscarPorConta(const AContaId: Integer): TObjectList<TTransacao>;
    function BuscarPorPeriodo(
      const AContaId: Integer;
      const ADataInicio,
      ADataFim: TDateTime
    ): TObjectList<TTransacao>;

    function BuscarUltimas(
      const AContaId: Integer;
      const AQuantidade: Integer
    ): TObjectList<TTransacao>;

    function BuscarComFiltro(
      const AContaId: Integer;
      const ADataInicio, ADataFim: TDateTime;
      const ATipoFiltro: Integer
    ): TObjectList<TTransacao>;
  end;

implementation

{ TTransacaoRepository }

constructor TTransacaoRepository.Create(ADM: TDMConexao);
begin
  inherited Create;
  FDM := ADM;
end;

destructor TTransacaoRepository.Destroy;
begin
  inherited;
end;

function TTransacaoRepository.Inserir(ATransacao: TTransacao): Boolean;
var
  TipoStr, StatusStr: string;
  qry: TFDQuery;
begin
  Result := False;

  case ATransacao.TipoTransacao of
    ttDebito:  TipoStr := 'DEBITO';
    ttCredito: TipoStr := 'CREDITO';
    ttPix:     TipoStr := 'PIX';
    ttTed:     TipoStr := 'TED';
    ttBoleto:  TipoStr := 'BOLETO';
  end;

  case ATransacao.Status of
    stPendente:    StatusStr := 'PENDENTE';
    stProcessando: StatusStr := 'PROCESSANDO';
    stConcluida:   StatusStr := 'CONCLUIDA';
    stCancelada:   StatusStr := 'CANCELADA';
    stEstornada:   StatusStr := 'ESTORNADA';
  end;

  qry := TFDQuery.Create(nil);

  try

    qry.Connection := FDM.FDConnection;

    qry.SQL.Text :=
      'INSERT INTO transacoes ('+
      'conta_id, tipo_transacao, valor, descricao, documento,'+
      'status, saldo_anterior, saldo_posterior, chave_pix, conta_destino,'+
      'data_transacao'+
      ') VALUES ('+
      ':conta_id, :tipo_transacao, :valor, :descricao, :documento,'+
      ':status, :saldo_anterior, :saldo_posterior, :chave_pix, :conta_destino,'+
      ':data_transacao'+
      ') RETURNING id';

    qry.ParamByName('conta_id').AsInteger        := ATransacao.ContaId;
    qry.ParamByName('tipo_transacao').AsString   := TipoStr;
    qry.ParamByName('valor').AsCurrency          := ATransacao.Valor;
    qry.ParamByName('descricao').AsString        := ATransacao.Descricao;
    qry.ParamByName('documento').AsString        := ATransacao.Documento;
    qry.ParamByName('status').AsString           := StatusStr;
    qry.ParamByName('saldo_anterior').AsCurrency := ATransacao.SaldoAnterior;
    qry.ParamByName('saldo_posterior').AsCurrency:= ATransacao.SaldoPosterior;
    qry.ParamByName('chave_pix').AsString        := ATransacao.ChavePix;
    qry.ParamByName('conta_destino').AsString    := ATransacao.ContaDestino;
    qry.ParamByName('data_transacao').AsDateTime := ATransacao.DataTransacao;

    qry.Open;

    if not qry.IsEmpty then
      ATransacao.Id := qry.Fields[0].AsInteger;

    Result := True;

  finally
    qry.Free;
  end;

end;

function TTransacaoRepository.CarregarListaDe(AQry: TFDQuery): TObjectList<TTransacao>;
var
  Transacao: TTransacao;
  TipoStr: string;
begin
  Result := TObjectList<TTransacao>.Create(True);

  while not AQry.Eof do
  begin
    Transacao := TTransacao.Create;
    Transacao.Id            := AQry.FieldByName('id').AsInteger;
    Transacao.ContaId       := AQry.FieldByName('conta_id').AsInteger;
    Transacao.Valor         := AQry.FieldByName('valor').AsCurrency;
    Transacao.Descricao     := AQry.FieldByName('descricao').AsString;
    Transacao.Documento     := AQry.FieldByName('documento').AsString;
    Transacao.DataTransacao := AQry.FieldByName('data_transacao').AsDateTime;
    Transacao.SaldoAnterior := AQry.FieldByName('saldo_anterior').AsCurrency;
    Transacao.SaldoPosterior:= AQry.FieldByName('saldo_posterior').AsCurrency;

    TipoStr := UpperCase(Trim(AQry.FieldByName('tipo_transacao').AsString));
    if TipoStr = 'CREDITO' then
      Transacao.TipoTransacao := ttCredito
    else if TipoStr = 'PIX' then
      Transacao.TipoTransacao := ttPix
    else if TipoStr = 'TED' then
      Transacao.TipoTransacao := ttTed
    else if TipoStr = 'BOLETO' then
      Transacao.TipoTransacao := ttBoleto
    else
      Transacao.TipoTransacao := ttDebito;

    Result.Add(Transacao);
    AQry.Next;
  end;
end;

function TTransacaoRepository.BuscarPorConta(
  const AContaId: Integer): TObjectList<TTransacao>;
var
  qry: TFDQuery;
begin
  qry := TFDQuery.Create(nil);
  try
    qry.Connection := FDM.FDConnection;
    qry.FormatOptions.OwnMapRules := True;
    qry.FormatOptions.MapRules.Clear;
    qry.SQL.Text :=
      'SELECT id, conta_id, tipo_transacao, valor, descricao, documento, ' +
      'data_transacao, saldo_anterior, saldo_posterior ' +
      'FROM transacoes ' +
      'WHERE conta_id = :conta_id ' +
      'ORDER BY data_transacao DESC';
    qry.ParamByName('conta_id').AsInteger := AContaId;
    qry.Open;
    Result := CarregarListaDe(qry);
  finally
    qry.Free;
  end;
end;

function TTransacaoRepository.BuscarPorPeriodo(
  const AContaId: Integer;
  const ADataInicio,
  ADataFim: TDateTime): TObjectList<TTransacao>;
var
  qry: TFDQuery;
begin
  qry := TFDQuery.Create(nil);
  try
    qry.Connection := FDM.FDConnection;
    qry.FormatOptions.OwnMapRules := True;
    qry.FormatOptions.MapRules.Clear;
    qry.SQL.Text :=
      'SELECT id, conta_id, tipo_transacao, valor, descricao, documento, ' +
      'data_transacao, saldo_anterior, saldo_posterior ' +
      'FROM transacoes ' +
      'WHERE conta_id = :conta_id ' +
      'AND data_transacao BETWEEN :data_inicio AND :data_fim ' +
      'ORDER BY data_transacao DESC';
    qry.ParamByName('conta_id').AsInteger := AContaId;
    qry.ParamByName('data_inicio').AsDateTime := ADataInicio;
    qry.ParamByName('data_fim').AsDateTime := ADataFim;
    qry.Open;
    Result := CarregarListaDe(qry);
  finally
    qry.Free;
  end;
end;

function TTransacaoRepository.BuscarUltimas(
  const AContaId,
  AQuantidade: Integer): TObjectList<TTransacao>;
var
  qry: TFDQuery;
begin
  qry := TFDQuery.Create(nil);
  try
    qry.Connection := FDM.FDConnection;
    qry.FormatOptions.OwnMapRules := True;
    qry.FormatOptions.MapRules.Clear;
    qry.SQL.Text :=
      'SELECT id, conta_id, tipo_transacao, valor, descricao, documento, ' +
      'data_transacao, saldo_anterior, saldo_posterior ' +
      'FROM transacoes ' +
      'WHERE conta_id = :conta_id ' +
      'ORDER BY data_transacao DESC ' +
      'LIMIT :quantidade';
    qry.ParamByName('conta_id').AsInteger := AContaId;
    qry.ParamByName('quantidade').AsInteger := AQuantidade;
    qry.Open;
    Result := CarregarListaDe(qry);
  finally
    qry.Free;
  end;
end;

function TTransacaoRepository.BuscarComFiltro(
  const AContaId: Integer;
  const ADataInicio, ADataFim: TDateTime;
  const ATipoFiltro: Integer): TObjectList<TTransacao>;
var
  qry: TFDQuery;
  SQL: string;
begin
  qry := TFDQuery.Create(nil);
  try
    qry.Connection := FDM.FDConnection;
    qry.FormatOptions.OwnMapRules := True;
    qry.FormatOptions.MapRules.Clear;

    SQL :=
      'SELECT id, conta_id, tipo_transacao, valor, descricao, documento, ' +
      'data_transacao, saldo_anterior, saldo_posterior ' +
      'FROM transacoes ' +
      'WHERE conta_id = :conta_id ' +
      'AND data_transacao BETWEEN :data_inicio AND :data_fim';

    if ATipoFiltro = 1 then
      SQL := SQL + ' AND tipo_transacao = ''CREDITO''';

    if ATipoFiltro = 2 then
      SQL := SQL + ' AND tipo_transacao IN (''DEBITO'',''PIX'',''TED'',''BOLETO'')';

    SQL := SQL + ' ORDER BY data_transacao DESC';

    qry.SQL.Text := SQL;
    qry.ParamByName('conta_id').AsInteger := AContaId;
    qry.ParamByName('data_inicio').AsDateTime := ADataInicio;
    qry.ParamByName('data_fim').AsDateTime := ADataFim;
    qry.Open;
    Result := CarregarListaDe(qry);
  finally
    qry.Free;
  end;
end;

end.
