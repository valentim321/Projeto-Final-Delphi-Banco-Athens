object frmCadastrar: TfrmCadastrar
  Left = 0
  Top = 0
  BorderStyle = bsDialog
  Caption = 'Cadastro de Usu'#225'rio - Banco Athens'
  ClientHeight = 525
  ClientWidth = 500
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
  object pnlPrincipal: TPanel
    Left = 0
    Top = 0
    Width = 500
    Height = 525
    Align = alClient
    BevelOuter = bvNone
    Color = clWhite
    ParentBackground = False
    TabOrder = 0
    ExplicitWidth = 498
    ExplicitHeight = 592
    object pnlHeader: TPanel
      Left = 0
      Top = 0
      Width = 500
      Height = 80
      Align = alTop
      BevelOuter = bvNone
      Color = 5578495
      ParentBackground = False
      TabOrder = 0
      ExplicitWidth = 498
      object lblTitulo: TLabel
        Left = 0
        Top = 0
        Width = 500
        Height = 80
        Align = alClient
        Alignment = taCenter
        Caption = 'Cadastro de Novo Usu'#225'rio'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWhite
        Font.Height = -21
        Font.Name = 'Segoe UI'
        Font.Style = [fsBold]
        ParentFont = False
        Layout = tlCenter
        ExplicitWidth = 257
        ExplicitHeight = 30
      end
    end
    object pnlFormulario: TPanel
      Left = 0
      Top = 80
      Width = 500
      Height = 345
      Align = alClient
      BevelOuter = bvNone
      Color = clWhite
      Padding.Left = 40
      Padding.Top = 20
      Padding.Right = 40
      Padding.Bottom = 20
      ParentBackground = False
      TabOrder = 1
      ExplicitWidth = 498
      ExplicitHeight = 412
      object lblNome: TLabel
        Left = 40
        Top = 20
        Width = 36
        Height = 15
        Caption = 'Nome:'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = 4539717
        Font.Height = -12
        Font.Name = 'Segoe UI'
        Font.Style = []
        ParentFont = False
      end
      object lblEmail: TLabel
        Left = 40
        Top = 80
        Width = 37
        Height = 15
        Caption = 'E-mail:'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = 4539717
        Font.Height = -12
        Font.Name = 'Segoe UI'
        Font.Style = []
        ParentFont = False
      end
      object lblAgencia: TLabel
        Left = 40
        Top = 140
        Width = 46
        Height = 15
        Caption = 'Ag'#234'ncia:'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = 4539717
        Font.Height = -12
        Font.Name = 'Segoe UI'
        Font.Style = []
        ParentFont = False
      end
      object lblConta: TLabel
        Left = 239
        Top = 140
        Width = 35
        Height = 15
        Caption = 'Conta:'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = 4539717
        Font.Height = -12
        Font.Name = 'Segoe UI'
        Font.Style = []
        ParentFont = False
      end
      object lblSenha: TLabel
        Left = 40
        Top = 200
        Width = 35
        Height = 15
        Caption = 'Senha:'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = 4539717
        Font.Height = -12
        Font.Name = 'Segoe UI'
        Font.Style = []
        ParentFont = False
      end
      object lblConfirmarSenha: TLabel
        Left = 40
        Top = 260
        Width = 92
        Height = 15
        Caption = 'Confirmar Senha:'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = 4539717
        Font.Height = -12
        Font.Name = 'Segoe UI'
        Font.Style = []
        ParentFont = False
      end
      object edtNome: TEdit
        Left = 40
        Top = 41
        Width = 420
        Height = 28
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -15
        Font.Name = 'Segoe UI'
        Font.Style = []
        ParentFont = False
        TabOrder = 0
      end
      object edtEmail: TEdit
        Left = 40
        Top = 101
        Width = 420
        Height = 28
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -15
        Font.Name = 'Segoe UI'
        Font.Style = []
        ParentFont = False
        TabOrder = 1
      end
      object edtAgencia: TEdit
        Left = 40
        Top = 161
        Width = 193
        Height = 28
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -15
        Font.Name = 'Segoe UI'
        Font.Style = []
        ParentFont = False
        TabOrder = 2
      end
      object edtConta: TEdit
        Left = 239
        Top = 161
        Width = 221
        Height = 28
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -15
        Font.Name = 'Segoe UI'
        Font.Style = []
        ParentFont = False
        TabOrder = 3
      end
      object edtSenha: TEdit
        Left = 40
        Top = 221
        Width = 420
        Height = 28
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -15
        Font.Name = 'Segoe UI'
        Font.Style = []
        ParentFont = False
        PasswordChar = '*'
        TabOrder = 4
      end
      object edtConfirmarSenha: TEdit
        Left = 40
        Top = 281
        Width = 420
        Height = 28
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -15
        Font.Name = 'Segoe UI'
        Font.Style = []
        ParentFont = False
        PasswordChar = '*'
        TabOrder = 5
      end
    end
    object pnlBotoes: TPanel
      Left = 0
      Top = 425
      Width = 500
      Height = 60
      Align = alBottom
      BevelOuter = bvNone
      Color = clWhite
      Padding.Left = 40
      Padding.Top = 10
      Padding.Right = 40
      Padding.Bottom = 10
      ParentBackground = False
      TabOrder = 2
      ExplicitTop = 492
      ExplicitWidth = 498
      object btnCadastrar: TButton
        Left = 40
        Top = 10
        Width = 200
        Height = 40
        Align = alLeft
        Caption = 'Cadastrar'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -15
        Font.Name = 'Segoe UI'
        Font.Style = [fsBold]
        ParentFont = False
        TabOrder = 0
        OnClick = btnCadastrarClick
        ExplicitTop = -22
      end
      object btnCancelar: TButton
        Left = 260
        Top = 10
        Width = 200
        Height = 40
        Align = alRight
        Caption = 'Cancelar'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -15
        Font.Name = 'Segoe UI'
        Font.Style = []
        ParentFont = False
        TabOrder = 1
        OnClick = btnCancelarClick
        ExplicitLeft = 268
        ExplicitTop = -22
      end
    end
    object pnlRodape: TPanel
      Left = 0
      Top = 485
      Width = 500
      Height = 40
      Align = alBottom
      BevelOuter = bvNone
      Color = 15790320
      ParentBackground = False
      TabOrder = 3
      ExplicitTop = 552
      ExplicitWidth = 498
      object lblInfo: TLabel
        Left = 0
        Top = 0
        Width = 500
        Height = 40
        Align = alClient
        Alignment = taCenter
        Caption = 'Preencha todos os campos para criar sua conta'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = 6579300
        Font.Height = -12
        Font.Name = 'Segoe UI'
        Font.Style = []
        ParentFont = False
        Layout = tlCenter
        ExplicitWidth = 248
        ExplicitHeight = 15
      end
    end
  end
end
