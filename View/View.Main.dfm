object frmMain: TfrmMain
  Left = 0
  Top = 0
  BorderStyle = bsDialog
  Caption = 'Athens Bank - Sistema Banc'#225'rio'
  ClientHeight = 700
  ClientWidth = 1104
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  Position = poScreenCenter
  OnCreate = FormCreate
  OnShow = FormShow
  TextHeight = 15
  object pnlSidebar: TPanel
    Left = 0
    Top = 70
    Width = 220
    Height = 630
    Align = alLeft
    BevelOuter = bvNone
    Color = 2829099
    ParentBackground = False
    TabOrder = 0
    ExplicitHeight = 622
    object pnlSidebarHeader: TPanel
      Left = 0
      Top = 0
      Width = 220
      Height = 80
      Align = alTop
      BevelOuter = bvNone
      Color = 2829099
      ParentBackground = False
      TabOrder = 0
      object lblBankName: TLabel
        Left = 60
        Top = 28
        Width = 95
        Height = 21
        Caption = 'Athens Bank'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWhite
        Font.Height = -16
        Font.Name = 'Segoe UI'
        Font.Style = [fsBold]
        ParentFont = False
      end
    end
    object pnlMenuContainer: TPanel
      Left = 0
      Top = 80
      Width = 220
      Height = 470
      Align = alClient
      BevelOuter = bvNone
      Color = 2829099
      ParentBackground = False
      TabOrder = 1
      ExplicitHeight = 462
      object lblMenuTitle: TLabel
        Left = 20
        Top = 20
        Width = 97
        Height = 15
        Caption = 'MENU PRINCIPAL'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clGray
        Font.Height = -12
        Font.Name = 'Segoe UI'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object btnDashboard: TButton
        Left = 12
        Top = 50
        Width = 196
        Height = 45
        Caption = #62666'  Dashboard'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clSilver
        Font.Height = -13
        Font.Name = 'Segoe UI'
        Font.Style = []
        ParentFont = False
        TabOrder = 0
        OnClick = btnDashboardClick
      end
      object btnExtrato: TButton
        Left = 12
        Top = 100
        Width = 196
        Height = 45
        Caption = #62660'  Extrato'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clSilver
        Font.Height = -13
        Font.Name = 'Segoe UI'
        Font.Style = []
        ParentFont = False
        TabOrder = 1
        OnClick = btnExtratoClick
      end
      object btnTransferencia: TButton
        Left = 12
        Top = 150
        Width = 196
        Height = 45
        Caption = #62640'  Transfer'#234'ncias'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clSilver
        Font.Height = -13
        Font.Name = 'Segoe UI'
        Font.Style = []
        ParentFont = False
        TabOrder = 2
        OnClick = btnTransferenciaClick
      end
    end
    object pnlSidebarFooter: TPanel
      Left = 0
      Top = 550
      Width = 220
      Height = 80
      Align = alBottom
      BevelOuter = bvNone
      Color = 2829099
      ParentBackground = False
      TabOrder = 2
      ExplicitTop = 542
      object btnSair: TButton
        Left = 12
        Top = 20
        Width = 196
        Height = 40
        Caption = #63146'  Sair do Sistema'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clGray
        Font.Height = -12
        Font.Name = 'Segoe UI'
        Font.Style = []
        ParentFont = False
        TabOrder = 0
        OnClick = btnSairClick
      end
    end
  end
  object pnlHeader: TPanel
    Left = 0
    Top = 0
    Width = 1104
    Height = 70
    Align = alTop
    BevelOuter = bvNone
    Color = clWhite
    ParentBackground = False
    TabOrder = 1
    ExplicitWidth = 1102
    object lblUltimoAcesso: TLabel
      Left = 30
      Top = 20
      Width = 182
      Height = 15
      Caption = #218'ltimo acesso: 11/03/2026 '#224's 10:45'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = 6579300
      Font.Height = -12
      Font.Name = 'Segoe UI'
      Font.Style = []
      ParentFont = False
    end
    object lblUserName: TLabel
      Left = 620
      Top = 18
      Width = 280
      Height = 17
      Alignment = taRightJustify
      AutoSize = False
      Caption = 'Desenvolvedor Delphi'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Segoe UI'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object lblUserAccount: TLabel
      Left = 620
      Top = 38
      Width = 280
      Height = 15
      Alignment = taRightJustify
      AutoSize = False
      Caption = 'Ag: 1234 | CC: 56789-0'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = 6579300
      Font.Height = -12
      Font.Name = 'Segoe UI'
      Font.Style = []
      ParentFont = False
    end
    object pnlUserAvatar: TPanel
      Left = 920
      Top = 15
      Width = 40
      Height = 40
      BevelOuter = bvNone
      Color = 14737632
      ParentBackground = False
      TabOrder = 0
    end
  end
  object pnlMainContainer: TPanel
    Left = 220
    Top = 70
    Width = 884
    Height = 630
    Align = alClient
    BevelOuter = bvNone
    Color = 15790320
    ParentBackground = False
    TabOrder = 2
    ExplicitWidth = 882
    ExplicitHeight = 622
  end
end
