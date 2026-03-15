unit Service.Transacao;

interface

uses
  System.SysUtils,
  System.Generics.Collections,
  FireDAC.Comp.Client,
  FireDAC.Stan.Param,
  Model.Transacao,
  Model.Conta,
  Repository.Transacao,
  DataModule.Conexao;

type
  TTransacaoService = class
  private
    FTransacaoRepository: TTransacaoRepository;
    FDM: TDMConexao;

    procedure ValidarContaLogada(AConta: TConta);
    function CreditarContaInterna(
      const AChaveOuConta: string;
      const AValor: Currency;
      const ADescricao: string): Boolean;
  public
    constructor Create(ADM: TDMConexao);
    destructor Destroy; override;

    function RealizarPix(
      AConta: TConta;
      const AChavePix: string;
      const AValor: Currency;
      const AMensagem: string;
      const AData: TDateTime
    ): Boolean;

    function RealizarTed(
      AConta: TConta;
      const AContaDestino,
      ABanco,
      AAgencia: string;
      const AValor: Currency;
      const AData: TDateTime
    ): Boolean;

    function ObterExtrato(const AContaId: Integer): TObjectList<TTransacao>;

    function ObterExtratoPorPeriodo(
      const AContaId: Integer;
      const ADataInicio,
      ADataFim: TDateTime
    ): TObjectList<TTransacao>;

    function ObterUltimasTransacoes(
      const AContaId: Integer;
      const AQuantidade: Integer
    ): TObjectList<TTransacao>;

    function ObterExtratoPorFiltro(
      const AContaId: Integer;
      const ADataInicio, ADataFim: TDateTime;
      const ATipoFiltro: Integer
    ): TObjectList<TTransacao>;
  end;

implementation

{ TTransacaoService }

constructor TTransacaoService.Create(ADM: TDMConexao);
begin
  inherited Create;
  FDM := ADM;
  FTransacaoRepository := TTransacaoRepository.Create(ADM);
end;

destructor TTransacaoService.Destroy;
begin
  FTransacaoRepository.Free;
  inherited;
end;

procedure TTransacaoService.ValidarContaLogada(AConta: TConta);
begin
  if not Assigned(AConta) then
    raise Exception.Create('Conta não logada.');

  if AConta.Id = 0 then
    raise Exception.Create('Conta inválida.');

  if not AConta.Ativa then
    raise Exception.Create('Conta inativa.');
end;

function TTransacaoService.CreditarContaInterna(
  const AChaveOuConta: string;
  const AValor: Currency;
  const ADescricao: string): Boolean;
var
  qryBusca, qryUpdate: TFDQuery;
  ContaDestinoId: Integer;
  SaldoDestino: Currency;
  TransacaoCredito: TTransacao;
begin
  Result := False;

  qryBusca := TFDQuery.Create(nil);
  qryUpdate := TFDQuery.Create(nil);
  TransacaoCredito := TTransacao.Create;
  try
    qryBusca.Connection := FDM.FDConnection;
    qryBusca.FormatOptions.OwnMapRules := True;
    qryBusca.FormatOptions.MapRules.Clear;
    qryBusca.SQL.Text :=
      'SELECT id, saldo FROM contas ' +
      'WHERE numero_conta = :chave OR ' +
      '      CONCAT(numero_conta, ''-'', digito) = :chave ' +
      'AND ativa = TRUE LIMIT 1';
    qryBusca.ParamByName('chave').AsString := AChaveOuConta;
    qryBusca.Open;

    if qryBusca.IsEmpty then
      Exit;

    ContaDestinoId := qryBusca.FieldByName('id').AsInteger;
    SaldoDestino   := qryBusca.FieldByName('saldo').AsCurrency;

    qryUpdate.Connection := FDM.FDConnection;
    qryUpdate.SQL.Text :=
      'UPDATE contas SET saldo = :saldo WHERE id = :id';
    qryUpdate.ParamByName('saldo').AsCurrency := SaldoDestino + AValor;
    qryUpdate.ParamByName('id').AsInteger := ContaDestinoId;
    qryUpdate.ExecSQL;

    TransacaoCredito.ContaId       := ContaDestinoId;
    TransacaoCredito.TipoTransacao := ttCredito;
    TransacaoCredito.Valor         := AValor;
    TransacaoCredito.Descricao     := ADescricao;
    TransacaoCredito.SaldoAnterior := SaldoDestino;
    TransacaoCredito.SaldoPosterior:= SaldoDestino + AValor;
    TransacaoCredito.Status        := stConcluida;
    FTransacaoRepository.Inserir(TransacaoCredito);

    Result := True;
  finally
    qryBusca.Free;
    qryUpdate.Free;
    TransacaoCredito.Free;
  end;
end;

function TTransacaoService.RealizarPix(
  AConta: TConta;
  const AChavePix: string;
  const AValor: Currency;
  const AMensagem: string;
  const AData: TDateTime): Boolean;

var
  Transacao: TTransacao;
  qryUpdate: TFDQuery;

begin
  Result := False;

  ValidarContaLogada(AConta);

  if AValor <= 0 then
    raise Exception.Create('Valor inválido.');

  if Trim(AChavePix) = '' then
    raise Exception.Create('Chave PIX não informada.');

  if not AConta.PodeRealizarTransacao(AValor) then
    raise Exception.Create('Saldo insuficiente.');

  Transacao := TTransacao.Create;
  qryUpdate := TFDQuery.Create(nil);

  try

    qryUpdate.Connection := FDM.FDConnection;

    FDM.IniciarTransacao;

    try

      Transacao.ContaId := AConta.Id;
      Transacao.TipoTransacao := ttPix;
      Transacao.Valor := AValor;
      Transacao.Descricao := 'PIX - ' + AMensagem;
      Transacao.ChavePix := AChavePix;
      Transacao.SaldoAnterior := AConta.Saldo;
      Transacao.DataTransacao := AData;
      Transacao.Status := stProcessando;

      if AConta.Debitar(AValor) then
      begin

        Transacao.SaldoPosterior := AConta.Saldo;
        Transacao.Status := stConcluida;

        FTransacaoRepository.Inserir(Transacao);

        qryUpdate.SQL.Text :=
          'UPDATE contas SET saldo = :saldo WHERE id = :id';
        qryUpdate.ParamByName('saldo').AsCurrency := AConta.Saldo;
        qryUpdate.ParamByName('id').AsInteger := AConta.Id;
        qryUpdate.ExecSQL;

        CreditarContaInterna(AChavePix, AValor, 'PIX Recebido - ' + AMensagem);

        FDM.ConfirmarTransacao;

        Result := True;

      end;

    except
      on E: Exception do
      begin
        FDM.CancelarTransacao;
        raise Exception.Create('Erro ao realizar PIX: ' + E.Message);
      end;
    end;

  finally
    Transacao.Free;
    qryUpdate.Free;
  end;

end;

function TTransacaoService.RealizarTed(
  AConta: TConta;
  const AContaDestino,
  ABanco,
  AAgencia: string;
  const AValor: Currency;
  const AData: TDateTime): Boolean;

var
  Transacao: TTransacao;
  qryUpdate: TFDQuery;

begin
  Result := False;

  ValidarContaLogada(AConta);

  if AValor <= 0 then
    raise Exception.Create('Valor inválido.');

  if Trim(AContaDestino) = '' then
    raise Exception.Create('Conta destino não informada.');

  if not AConta.PodeRealizarTransacao(AValor) then
    raise Exception.Create('Saldo insuficiente.');

  Transacao := TTransacao.Create;
  qryUpdate := TFDQuery.Create(nil);

  try

    qryUpdate.Connection := FDM.FDConnection;

    FDM.IniciarTransacao;

    try

      Transacao.ContaId := AConta.Id;
      Transacao.TipoTransacao := ttTed;
      Transacao.Valor := AValor;

      Transacao.Descricao :=
        Format('TED - Banco %s Ag %s Conta %s',
        [ABanco, AAgencia, AContaDestino]);

      Transacao.ContaDestino := AContaDestino;
      Transacao.SaldoAnterior := AConta.Saldo;
      Transacao.DataTransacao := AData;
      Transacao.Status := stProcessando;

      if AConta.Debitar(AValor) then
      begin

        Transacao.SaldoPosterior := AConta.Saldo;
        Transacao.Status := stConcluida;

        FTransacaoRepository.Inserir(Transacao);

        qryUpdate.SQL.Text :=
          'UPDATE contas SET saldo = :saldo WHERE id = :id';

        qryUpdate.ParamByName('saldo').AsCurrency := AConta.Saldo;
        qryUpdate.ParamByName('id').AsInteger := AConta.Id;

        qryUpdate.ExecSQL;
        CreditarContaInterna(
          AContaDestino,
          AValor,
          Format('TED Recebido - Banco %s Ag %s', [ABanco, AAgencia])
        );

        FDM.ConfirmarTransacao;

        Result := True;

      end;

    except
      on E: Exception do
      begin
        FDM.CancelarTransacao;
        raise Exception.Create('Erro ao realizar TED: ' + E.Message);
      end;
    end;

  finally
    Transacao.Free;
    qryUpdate.Free;
  end;

end;

function TTransacaoService.ObterExtrato(
  const AContaId: Integer): TObjectList<TTransacao>;
begin
  Result := FTransacaoRepository.BuscarPorConta(AContaId);
end;

function TTransacaoService.ObterExtratoPorPeriodo(
  const AContaId: Integer;
  const ADataInicio,
  ADataFim: TDateTime): TObjectList<TTransacao>;
begin
  Result := FTransacaoRepository.BuscarPorPeriodo(AContaId, ADataInicio, ADataFim);
end;

function TTransacaoService.ObterUltimasTransacoes(
  const AContaId,
  AQuantidade: Integer): TObjectList<TTransacao>;
begin
  Result := FTransacaoRepository.BuscarUltimas(AContaId, AQuantidade);
end;

function TTransacaoService.ObterExtratoPorFiltro(
  const AContaId: Integer;
  const ADataInicio, ADataFim: TDateTime;
  const ATipoFiltro: Integer): TObjectList<TTransacao>;
begin
  Result := FTransacaoRepository.BuscarComFiltro(
    AContaId, ADataInicio, ADataFim, ATipoFiltro);
end;

end.
