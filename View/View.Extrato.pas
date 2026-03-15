unit View.Extrato;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes,
  System.Generics.Collections,
  Vcl.Graphics, Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, Vcl.ExtCtrls,
  Vcl.Grids, Banking.Interfaces, Model.Transacao;

type
  TfrmExtrato = class(TForm, IBankingView)
    pnlFiltros: TPanel;
    lblPeriodo: TLabel;
    cbbPeriodo: TComboBox;
    lblTipoLancamento: TLabel;
    cbbTipoLancamento: TComboBox;
    btnFiltrar: TButton;
    btnExportarPDF: TButton;
    pnlGridContainer: TPanel;
    lblTituloGrid: TLabel;
    dbgExtrato: TStringGrid;
    procedure FormCreate(Sender: TObject);
    procedure FormDestroy(Sender: TObject);
    procedure btnFiltrarClick(Sender: TObject);
    procedure btnExportarPDFClick(Sender: TObject);
    procedure dbgExtratoDrawCell(Sender: TObject; ACol, ARow: Integer;
      Rect: TRect; State: TGridDrawState);
  private
    FTransacaoService: TObject; // TTransacaoService
    procedure AtualizarDados;
    procedure CarregarExtrato;
    procedure ConfigurarGrid;
    procedure PreencherCabecalho;
  public
  end;

var
  frmExtrato: TfrmExtrato;

implementation

{$R *.dfm}

uses
  Service.Transacao, Service.Autenticacao, DataModule.Conexao,
  System.DateUtils;

{ TfrmExtrato }

procedure TfrmExtrato.FormCreate(Sender: TObject);
begin
  FTransacaoService := TTransacaoService.Create(DMConexao);

  ConfigurarGrid;

  cbbPeriodo.Items.Clear;
  cbbPeriodo.Items.Add('Últimos 7 dias');
  cbbPeriodo.Items.Add('Últimos 15 dias');
  cbbPeriodo.Items.Add('Últimos 30 dias');
  cbbPeriodo.Items.Add('Mês atual');
  cbbPeriodo.Items.Add('Personalizado...');
  cbbPeriodo.ItemIndex := 2;

  cbbTipoLancamento.Items.Clear;
  cbbTipoLancamento.Items.Add('Todos os lançamentos');
  cbbTipoLancamento.Items.Add('Apenas Entradas');
  cbbTipoLancamento.Items.Add('Apenas Saídas');
  cbbTipoLancamento.ItemIndex := 0;

  AtualizarDados;
end;

procedure TfrmExtrato.FormDestroy(Sender: TObject);
begin
  if Assigned(FTransacaoService) then
    FTransacaoService.Free;
end;

procedure TfrmExtrato.ConfigurarGrid;
begin
  dbgExtrato.FixedCols := 0;
  dbgExtrato.FixedRows := 1;
  dbgExtrato.ColCount := 5;
  dbgExtrato.RowCount := 2;
  dbgExtrato.Options := [goFixedVertLine, goFixedHorzLine, goVertLine, goHorzLine, goRowSelect];
  dbgExtrato.DefaultRowHeight := 40;

  dbgExtrato.ColWidths[0] := 100;  // Data
  dbgExtrato.ColWidths[1] := 100;  // Documento
  dbgExtrato.ColWidths[2] := 350;  // Descrição
  dbgExtrato.ColWidths[3] := 120;  // Valor
  dbgExtrato.ColWidths[4] := 120;  // Saldo
end;

procedure TfrmExtrato.PreencherCabecalho;
begin
  dbgExtrato.Cells[0, 0] := 'Data';
  dbgExtrato.Cells[1, 0] := 'Documento';
  dbgExtrato.Cells[2, 0] := 'Descrição';
  dbgExtrato.Cells[3, 0] := 'Valor (R$)';
  dbgExtrato.Cells[4, 0] := 'Saldo (R$)';
end;

procedure TfrmExtrato.AtualizarDados;
begin
  CarregarExtrato;
end;

procedure TfrmExtrato.CarregarExtrato;
var
  Transacoes: TObjectList<TTransacao>;
  Transacao: TTransacao;
  ContaId: Integer;
  I: Integer;
  ValorStr: string;
  IsCredito: Boolean;
  DataInicio, DataFim: TDateTime;
  TipoFiltro: Integer;
begin
  PreencherCabecalho;

  try
    ContaId := AutenticacaoService.ObterContaLogada.Id;
  except
    dbgExtrato.RowCount := 2;
    dbgExtrato.Cells[0, 1] := '';
    dbgExtrato.Cells[2, 1] := 'Faça o login para ver o extrato';
    Exit;
  end;

  // Calcula período com base no combo
  DataFim := Now;
  case cbbPeriodo.ItemIndex of
    0: DataInicio := Now - 7;
    1: DataInicio := Now - 15;
    2: DataInicio := Now - 30;
    3: DataInicio := StartOfAMonth(YearOf(Now), MonthOf(Now));
  else
    DataInicio := Now - 30;
  end;

  // 0=todos, 1=entradas, 2=saídas
  TipoFiltro := cbbTipoLancamento.ItemIndex;

  Transacoes := TTransacaoService(FTransacaoService)
    .ObterExtratoPorFiltro(ContaId, DataInicio, DataFim, TipoFiltro);
  try
    if Transacoes.Count = 0 then
    begin
      dbgExtrato.RowCount := 2;
      dbgExtrato.Cells[0, 1] := '';
      dbgExtrato.Cells[1, 1] := '';
      dbgExtrato.Cells[2, 1] := 'Nenhuma transação encontrada';
      dbgExtrato.Cells[3, 1] := '';
      dbgExtrato.Cells[4, 1] := '';
      Exit;
    end;

    dbgExtrato.RowCount := Transacoes.Count + 1;

    for I := 0 to Transacoes.Count - 1 do
    begin
      Transacao := Transacoes[I];

      IsCredito := Transacao.TipoTransacao = ttCredito;

      dbgExtrato.Cells[0, I + 1] :=
        FormatDateTime('dd/mm/yyyy', Transacao.DataTransacao);

      dbgExtrato.Cells[1, I + 1] := Transacao.Documento;

      dbgExtrato.Cells[2, I + 1] := Transacao.Descricao;

      if IsCredito then
        ValorStr := FormatFloat('#,##0.00', Transacao.Valor)
      else
        ValorStr := '-' + FormatFloat('#,##0.00', Transacao.Valor);

      dbgExtrato.Cells[3, I + 1] := ValorStr;

      dbgExtrato.Cells[4, I + 1] :=
        FormatFloat('#,##0.00', Transacao.SaldoPosterior);

      if IsCredito then
        dbgExtrato.Objects[3, I + 1] := TObject(1)
      else
        dbgExtrato.Objects[3, I + 1] := TObject(0);
    end;

  finally
    Transacoes.Free;
  end;
end;

procedure TfrmExtrato.dbgExtratoDrawCell(Sender: TObject; ACol, ARow: Integer;
  Rect: TRect; State: TGridDrawState);
var
  Text: string;
  IsCredit: Boolean;
begin
  Text := dbgExtrato.Cells[ACol, ARow];

  with dbgExtrato.Canvas do
  begin
    if gdFixed in State then
    begin
      Brush.Color := $F0F0F0;
      Font.Style := [fsBold];
      Font.Color := $5F6368;
    end
    else if gdSelected in State then
      Brush.Color := $FFF8F0
    else
      Brush.Color := clWhite;

    FillRect(Rect);

    if (ACol = 3) and (ARow > 0) then
    begin
      IsCredit := Integer(dbgExtrato.Objects[ACol, ARow]) = 1;
      if IsCredit then
        Font.Color := $00AA00
      else
        Font.Color := $0000CC;
      Font.Style := [fsBold];
    end;

    if (ACol = 2) and (ARow > 0) then
      Font.Style := [fsBold];

    if ACol >= 3 then
      TextRect(Rect, Rect.Right - TextWidth(Text) - 10, Rect.Top + 12, Text)
    else
      TextRect(Rect, Rect.Left + 10, Rect.Top + 12, Text);
  end;
end;

procedure TfrmExtrato.btnFiltrarClick(Sender: TObject);
begin
  AtualizarDados;
end;

procedure TfrmExtrato.btnExportarPDFClick(Sender: TObject);
begin
  ShowMessage('Funcionalidade de exportação PDF em desenvolvimento');
end;

end.
