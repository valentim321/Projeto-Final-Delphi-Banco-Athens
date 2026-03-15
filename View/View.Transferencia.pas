unit View.Transferencia;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes,
  Vcl.Graphics, Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.ExtCtrls, Vcl.StdCtrls,
  Vcl.ComCtrls, System.UITypes, Banking.Interfaces;

type
  TfrmTransferencia = class(TForm, IBankingView)
    pnlContainerBase: TPanel;
    lblTitulo: TLabel;
    pgcTipoTransferencia: TPageControl;
    tsPix: TTabSheet;
    tsTed: TTabSheet;
    lblChavePix: TLabel;
    edtChavePix: TEdit;
    lblValorPix: TLabel;
    edtValorPix: TEdit;
    lblDataPix: TLabel;
    dtpDataPix: TDateTimePicker;
    lblMsgPix: TLabel;
    edtMensagemPix: TEdit;
    lblBancoTed: TLabel;
    cbbBancoTed: TComboBox;
    lblAgenciaTed: TLabel;
    edtAgenciaTed: TEdit;
    lblContaTed: TLabel;
    edtContaTed: TEdit;
    lblCpfTed: TLabel;
    edtCpfTed: TEdit;
    lblValorTed: TLabel;
    edtValorTed: TEdit;
    lblDataTed: TLabel;
    dtpDataTed: TDateTimePicker;
    pnlFooter: TPanel;
    btnCancelar: TButton;
    btnAvancar: TButton;
    procedure FormCreate(Sender: TObject);
    procedure btnAvancarClick(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
  private
    procedure AtualizarDados;
    procedure LimparFormulario;
    function ConverterValor(const ATexto: string): Currency;
  public
  end;

var
  frmTransferencia: TfrmTransferencia;

implementation

{$R *.dfm}

uses
  Service.Autenticacao, Service.Transacao, DataModule.Conexao, Model.Conta;

procedure TfrmTransferencia.FormCreate(Sender: TObject);
begin
  pgcTipoTransferencia.ActivePage := tsPix;
  
  cbbBancoTed.Items.Clear;
  cbbBancoTed.Items.Add('001 - Banco do Brasil');
  cbbBancoTed.Items.Add('033 - Santander');
  cbbBancoTed.Items.Add('104 - Caixa Econômica');
  cbbBancoTed.Items.Add('237 - Bradesco');
  cbbBancoTed.Items.Add('341 - Itaú');
  cbbBancoTed.ItemIndex := 0;
  
  dtpDataPix.Date := Date;
  dtpDataTed.Date := Date;
  AtualizarDados;
end;

procedure TfrmTransferencia.AtualizarDados;
begin
  LimparFormulario;
end;

procedure TfrmTransferencia.LimparFormulario;
begin
  edtChavePix.Clear;
  edtValorPix.Clear;
  edtMensagemPix.Clear;
  dtpDataPix.Date := Date;
  edtAgenciaTed.Clear;
  edtContaTed.Clear;
  edtCpfTed.Clear;
  edtValorTed.Clear;
  dtpDataTed.Date := Date;
  cbbBancoTed.ItemIndex := 0;
end;

function TfrmTransferencia.ConverterValor(const ATexto: string): Currency;
var
  Texto: string;
begin
  // Remove R$, pontos e substitui vírgula por ponto
  Texto := Trim(ATexto);
  Texto := StringReplace(Texto, 'R$', '', [rfReplaceAll]);
  Texto := StringReplace(Texto, ' ', '', [rfReplaceAll]);
  Texto := StringReplace(Texto, '.', '', [rfReplaceAll]);
  Texto := StringReplace(Texto, ',', '.', [rfReplaceAll]);
  
  try
    Result := StrToCurr(Texto);
  except
    Result := 0;
  end;
end;

procedure TfrmTransferencia.btnCancelarClick(Sender: TObject);
begin
  LimparFormulario;
end;

procedure TfrmTransferencia.btnAvancarClick(Sender: TObject);
var
  Valor: Currency;
  Conta: TConta;
  TransacaoSvc: TTransacaoService;
  Mensagem: string;
begin
  // Verificar usuário logado
  if not Assigned(AutenticacaoService) or not AutenticacaoService.UsuarioEstaLogado then
  begin
    ShowMessage('Erro: Nenhum usuário logado.');
    Exit;
  end;

  try
    Conta := AutenticacaoService.ObterContaLogada;
  except
    ShowMessage('Erro: Conta não encontrada. Faça login novamente.');
    Exit;
  end;

  if pgcTipoTransferencia.ActivePage = tsPix then
  begin
    // --- PIX ---
    if Trim(edtChavePix.Text) = '' then
    begin
      ShowMessage('Informe a Chave PIX do destinatário.');
      edtChavePix.SetFocus;
      Exit;
    end;

    Valor := ConverterValor(edtValorPix.Text);
    if Valor <= 0 then
    begin
      ShowMessage('Informe um valor válido (ex: 150,00).');
      edtValorPix.SetFocus;
      Exit;
    end;

    if not Conta.PodeRealizarTransacao(Valor) then
    begin
      ShowMessage('Saldo insuficiente.' + sLineBreak +
                  'Saldo disponível: ' + FormatFloat('R$ ,0.00', Conta.VerificarSaldoDisponivel));
      Exit;
    end;

    Mensagem := 'Confirmar transferência PIX?' + sLineBreak + sLineBreak +
                'Chave: ' + edtChavePix.Text + sLineBreak +
                'Valor: ' + FormatFloat('R$ ,0.00', Valor) + sLineBreak +
                'Saldo após: ' + FormatFloat('R$ ,0.00', Conta.Saldo - Valor);

    if MessageDlg(Mensagem, mtConfirmation, [mbYes, mbNo], 0) = mrYes then
    begin
      TransacaoSvc := TTransacaoService.Create(DMConexao);
      try
        TransacaoSvc.RealizarPix(Conta, edtChavePix.Text, Valor, edtMensagemPix.Text, dtpDataPix.DateTime);
        // Recarregar saldo atualizado
        AutenticacaoService.AtualizarSaldoConta;
        Conta := AutenticacaoService.ObterContaLogada;
        ShowMessage('PIX realizado com sucesso!' + sLineBreak +
                    'Novo saldo: ' + FormatFloat('R$ ,0.00', Conta.Saldo));
        LimparFormulario;
      except
        on E: Exception do
          ShowMessage('Erro ao realizar PIX: ' + E.Message);
      end;
      TransacaoSvc.Free;
    end;
  end
  else
  begin
    // --- TED ---
    if Trim(edtAgenciaTed.Text) = '' then
    begin
      ShowMessage('Informe a agência.');
      edtAgenciaTed.SetFocus;
      Exit;
    end;

    if Trim(edtContaTed.Text) = '' then
    begin
      ShowMessage('Informe a conta destino.');
      edtContaTed.SetFocus;
      Exit;
    end;

    Valor := ConverterValor(edtValorTed.Text);
    if Valor <= 0 then
    begin
      ShowMessage('Informe um valor válido (ex: 150,00).');
      edtValorTed.SetFocus;
      Exit;
    end;

    if not Conta.PodeRealizarTransacao(Valor) then
    begin
      ShowMessage('Saldo insuficiente.' + sLineBreak +
                  'Saldo disponível: ' + FormatFloat('R$ ,0.00', Conta.VerificarSaldoDisponivel));
      Exit;
    end;

    Mensagem := 'Confirmar transferência TED?' + sLineBreak + sLineBreak +
                'Banco: ' + cbbBancoTed.Text + sLineBreak +
                'Agência: ' + edtAgenciaTed.Text + sLineBreak +
                'Conta: ' + edtContaTed.Text + sLineBreak +
                'Valor: ' + FormatFloat('R$ ,0.00', Valor) + sLineBreak +
                'Saldo após: ' + FormatFloat('R$ ,0.00', Conta.Saldo - Valor);

    if MessageDlg(Mensagem, mtConfirmation, [mbYes, mbNo], 0) = mrYes then
    begin
      TransacaoSvc := TTransacaoService.Create(DMConexao);
      try
        TransacaoSvc.RealizarTed(Conta, edtContaTed.Text, cbbBancoTed.Text, edtAgenciaTed.Text, Valor, dtpDataTed.DateTime);
        // Recarregar saldo atualizado
        AutenticacaoService.AtualizarSaldoConta;
        Conta := AutenticacaoService.ObterContaLogada;
        ShowMessage('TED realizada com sucesso!' + sLineBreak +
                    'Novo saldo: ' + FormatFloat('R$ ,0.00', Conta.Saldo));
        LimparFormulario;
      except
        on E: Exception do
          ShowMessage('Erro ao realizar TED: ' + E.Message);
      end;
      TransacaoSvc.Free;
    end;
  end;
end;

end.
