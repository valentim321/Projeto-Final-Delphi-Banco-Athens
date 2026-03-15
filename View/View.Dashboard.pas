unit View.Dashboard;

interface

uses
  Winapi.Windows,
  Winapi.Messages,
  System.SysUtils,
  System.Variants,
  System.Classes,
  System.Generics.Collections,
  Vcl.Graphics,
  Vcl.Controls,
  Vcl.Forms,
  Vcl.Dialogs,
  Vcl.ExtCtrls,
  Vcl.StdCtrls,
  Vcl.Grids,
  Banking.Interfaces,
  Service.Autenticacao,
  Service.Transacao,
  Model.Conta,
  Model.Transacao,
  DataModule.Conexao;

type
  TfrmDashboard = class(TForm, IBankingView)
    pnlTopCards: TPanel;
    pnlCardSaldo: TPanel;
    lblTitSaldo: TLabel;
    lblValSaldo: TLabel;
    btnToggleSaldo: TButton;
    lblSaldoHoje: TLabel;

    pnlCardFatura: TPanel;
    lblTitFatura: TLabel;
    lblValFatura: TLabel;
    lblVencimento: TLabel;
    shpProgressBarFatura: TShape;

    pnlCardInvestimentos: TPanel;
    lblTitInvest: TLabel;
    lblValInvest: TLabel;
    lblRendimento: TLabel;
    btnVerCarteira: TButton;

    pnlLancamentos: TPanel;
    lblTitLancamentos: TLabel;
    btnVerExtrato: TButton;
    strGridRecentes: TStringGrid;

    procedure FormCreate(Sender: TObject);
    procedure FormDestroy(Sender: TObject);
    procedure btnToggleSaldoClick(Sender: TObject);
    procedure btnVerExtratoClick(Sender: TObject);
    procedure btnVerCarteiraClick(Sender: TObject);

  private
    FSaldoOculto: Boolean;
    FSaldoAtual: Double;
    FTransacaoService: TTransacaoService;

    procedure AtualizarDados;
    procedure CarregarLancamentosRecentes;
    procedure ConfigurarGrid;

  public

  end;

var
  frmDashboard: TfrmDashboard;

implementation

{$R *.dfm}

procedure TfrmDashboard.FormCreate(Sender: TObject);
begin
  FSaldoOculto := False;
  FSaldoAtual := 0;

  FTransacaoService := TTransacaoService.Create(DMConexao);

  ConfigurarGrid;
  AtualizarDados;
end;

procedure TfrmDashboard.FormDestroy(Sender: TObject);
begin
  FTransacaoService.Free;
end;

procedure TfrmDashboard.ConfigurarGrid;
begin
  strGridRecentes.FixedCols := 0;
  strGridRecentes.FixedRows := 0;
  strGridRecentes.ColCount := 3;
  strGridRecentes.RowCount := 5;

  strGridRecentes.ScrollBars := ssNone;
  strGridRecentes.Options := [goRowSelect];

  strGridRecentes.DefaultRowHeight := 60;
  strGridRecentes.GridLineWidth := 0;

  strGridRecentes.ColWidths[0] := 80;
  strGridRecentes.ColWidths[1] := 400;
  strGridRecentes.ColWidths[2] := 150;
end;

procedure TfrmDashboard.AtualizarDados;
var
  Conta: TConta;
begin
  try
    if Assigned(AutenticacaoService) and AutenticacaoService.UsuarioEstaLogado then
    begin
      AutenticacaoService.AtualizarSaldoConta;
      Conta := AutenticacaoService.ObterContaLogada;
      FSaldoAtual := Conta.Saldo;
    end;
  except
    FSaldoAtual := 0;
  end;

  if FSaldoOculto then
    lblValSaldo.Caption := 'R$ •••••••'
  else
    lblValSaldo.Caption := FormatFloat('R$ ,0.00', FSaldoAtual);

  lblSaldoHoje.Caption := '';
  lblValFatura.Caption := 'R$ 0,00';
  lblVencimento.Caption := 'Vence em 15/03/2026';
  lblValInvest.Caption := 'R$ 0,00';
  lblRendimento.Caption := 'Rendimento este mês: +0,0%';

  CarregarLancamentosRecentes;
end;

procedure TfrmDashboard.CarregarLancamentosRecentes;
var
  Lista: TObjectList<TTransacao>;
  Transacao: TTransacao;
  i: Integer;
begin
  if not Assigned(AutenticacaoService) then
    Exit;

  Lista := FTransacaoService.ObterUltimasTransacoes(
    AutenticacaoService.ObterContaLogada.Id,
    5
  );

  try

    if (Lista <> nil) and (Lista.Count > 0) then
    begin
      strGridRecentes.RowCount := Lista.Count;

      for i := 0 to Lista.Count - 1 do
      begin
        Transacao := Lista[i];

        strGridRecentes.Cells[0, i] :=
          FormatDateTime('dd mmm', Transacao.DataTransacao);

        strGridRecentes.Cells[1, i] :=
          Transacao.Descricao;

        strGridRecentes.Cells[2, i] :=
          FormatFloat('R$ ,0.00', Transacao.Valor);
      end;
    end
    else
    begin
      // DADOS FAKE PARA APRESENTAÇÃO

      strGridRecentes.Cells[0, 0] := '07 Mar';
      strGridRecentes.Cells[1, 0] := 'PIX Recebido - João Silva';
      strGridRecentes.Cells[2, 0] := 'R$ 1.250,00';

      strGridRecentes.Cells[0, 1] := '06 Mar';
      strGridRecentes.Cells[1, 1] := 'Pagamento Boleto - Energia';
      strGridRecentes.Cells[2, 1] := '-R$ 245,30';

      strGridRecentes.Cells[0, 2] := '05 Mar';
      strGridRecentes.Cells[1, 2] := 'Compra Cartão - Supermercado';
      strGridRecentes.Cells[2, 2] := '-R$ 480,00';

      strGridRecentes.Cells[0, 3] := '05 Mar';
      strGridRecentes.Cells[1, 3] := 'Transferência TED - Maria Souza';
      strGridRecentes.Cells[2, 3] := '-R$ 1.500,00';

      strGridRecentes.Cells[0, 4] := '01 Mar';
      strGridRecentes.Cells[1, 4] := 'Rendimento Poupança';
      strGridRecentes.Cells[2, 4] := 'R$ 120,50';
    end;

  finally
    Lista.Free;
  end;

end;

procedure TfrmDashboard.btnToggleSaldoClick(Sender: TObject);
begin
  FSaldoOculto := not FSaldoOculto;

  AtualizarDados;

  if FSaldoOculto then
    btnToggleSaldo.Caption := '👁'
  else
    btnToggleSaldo.Caption := '👁‍🗨';
end;

procedure TfrmDashboard.btnVerExtratoClick(Sender: TObject);
begin
  ShowMessage('Funcionalidade de exportação PDF em desenvolvimento');
end;

procedure TfrmDashboard.btnVerCarteiraClick(Sender: TObject);
begin
  ShowMessage('Funcionalidade de visualização de carteira em desenvolvimento');
end;

end.
