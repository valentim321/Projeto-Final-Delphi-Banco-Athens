object frmDashboard: TfrmDashboard
  Left = 0
  Top = 0
  BorderStyle = bsNone
  Caption = 'Dashboard'
  ClientHeight = 600
  ClientWidth = 900
  Color = 15790320
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  OnCreate = FormCreate
  TextHeight = 15
  object pnlTopCards: TPanel
    Left = 0
    Top = 0
    Width = 900
    Height = 180
    Align = alTop
    BevelOuter = bvNone
    Color = 15790320
    ParentBackground = False
    TabOrder = 0
    object pnlCardSaldo: TPanel
      Left = 20
      Top = 20
      Width = 270
      Height = 140
      BevelOuter = bvNone
      Color = clWhite
      ParentBackground = False
      TabOrder = 0
      object lblTitSaldo: TLabel
        Left = 20
        Top = 20
        Width = 87
        Height = 15
        Caption = 'Saldo Dispon'#237'vel'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = 6579300
        Font.Height = -12
        Font.Name = 'Segoe UI'
        Font.Style = []
        ParentFont = False
      end
      object lblValSaldo: TLabel
        Left = 20
        Top = 50
        Width = 149
        Height = 32
        Caption = 'R$ 45.289,00'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -24
        Font.Name = 'Segoe UI'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object lblSaldoHoje: TLabel
        Left = 20
        Top = 95
        Width = 101
        Height = 15
        Caption = '+R$ 1.250,00 hoje'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = 43520
        Font.Height = -12
        Font.Name = 'Segoe UI'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object btnToggleSaldo: TButton
        Left = 220
        Top = 20
        Width = 35
        Height = 25
        Caption = #62529
        TabOrder = 0
        OnClick = btnToggleSaldoClick
      end
    end
    object pnlCardFatura: TPanel
      Left = 310
      Top = 20
      Width = 270
      Height = 140
      BevelOuter = bvNone
      Color = clWhite
      ParentBackground = False
      TabOrder = 1
      object lblTitFatura: TLabel
        Left = 20
        Top = 20
        Width = 88
        Height = 15
        Caption = 'Fatura do Cart'#227'o'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = 6579300
        Font.Height = -12
        Font.Name = 'Segoe UI'
        Font.Style = []
        ParentFont = False
      end
      object lblValFatura: TLabel
        Left = 20
        Top = 50
        Width = 135
        Height = 32
        Caption = 'R$ 3.420,50'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -24
        Font.Name = 'Segoe UI'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object lblVencimento: TLabel
        Left = 20
        Top = 95
        Width = 112
        Height = 15
        Caption = 'Vence em 15/03/2026'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = 6579300
        Font.Height = -12
        Font.Name = 'Segoe UI'
        Font.Style = []
        ParentFont = False
      end
      object shpProgressBarFatura: TShape
        Left = 20
        Top = 120
        Width = 230
        Height = 8
        Brush.Color = 16744448
      end
    end
    object pnlCardInvestimentos: TPanel
      Left = 600
      Top = 20
      Width = 270
      Height = 140
      BevelOuter = bvNone
      Color = 5395026
      ParentBackground = False
      TabOrder = 2
      object lblTitInvest: TLabel
        Left = 20
        Top = 20
        Width = 74
        Height = 15
        Caption = 'Investimentos'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = 13421772
        Font.Height = -12
        Font.Name = 'Segoe UI'
        Font.Style = []
        ParentFont = False
      end
      object lblValInvest: TLabel
        Left = 20
        Top = 50
        Width = 163
        Height = 32
        Caption = 'R$ 128.500,00'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWhite
        Font.Height = -24
        Font.Name = 'Segoe UI'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object lblRendimento: TLabel
        Left = 20
        Top = 95
        Width = 153
        Height = 15
        Caption = 'Rendimento este m'#234's: +0,8%'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = 13421772
        Font.Height = -12
        Font.Name = 'Segoe UI'
        Font.Style = []
        ParentFont = False
      end
      object btnVerCarteira: TButton
        Left = 20
        Top = 115
        Width = 230
        Height = 25
        Caption = 'Ver carteira '#8594
        TabOrder = 0
        OnClick = btnVerCarteiraClick
      end
    end
  end
  object pnlLancamentos: TPanel
    Left = 0
    Top = 180
    Width = 900
    Height = 420
    Align = alClient
    BevelOuter = bvNone
    Color = 15790320
    ParentBackground = False
    TabOrder = 1
    object lblTitLancamentos: TLabel
      Left = 20
      Top = 20
      Width = 173
      Height = 21
      Caption = 'Lan'#231'amentos Recentes'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -16
      Font.Name = 'Segoe UI'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object btnVerExtrato: TButton
      Left = 720
      Top = 20
      Width = 150
      Height = 30
      Caption = 'Ver extrato completo'
      TabOrder = 0
      OnClick = btnVerExtratoClick
    end
    object strGridRecentes: TStringGrid
      Left = 20
      Top = 65
      Width = 850
      Height = 335
      ColCount = 3
      DefaultRowHeight = 60
      FixedCols = 0
      Options = [goRowSelect]
      ScrollBars = ssNone
      TabOrder = 1
    end
  end
end
