object frmTransferencia: TfrmTransferencia
  Left = 0
  Top = 0
  BorderStyle = bsNone
  Caption = 'Transfer'#234'ncias'
  ClientHeight = 622
  ClientWidth = 900
  Color = 15790320
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  OnCreate = FormCreate
  TextHeight = 15
  object pnlContainerBase: TPanel
    Left = 0
    Top = 0
    Width = 900
    Height = 622
    Align = alClient
    BevelOuter = bvNone
    Color = 15790320
    ParentBackground = False
    TabOrder = 0
    ExplicitHeight = 600
    object lblTitulo: TLabel
      Left = 20
      Top = 20
      Width = 164
      Height = 32
      Caption = 'Transfer'#234'ncias'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -24
      Font.Name = 'Segoe UI'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object pgcTipoTransferencia: TPageControl
      Left = 20
      Top = 70
      Width = 700
      Height = 450
      ActivePage = tsPix
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = 'Segoe UI'
      Font.Style = []
      ParentFont = False
      TabOrder = 0
      object tsPix: TTabSheet
        Caption = #193'REA PIX'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = 'Segoe UI'
        Font.Style = [fsBold]
        ParentFont = False
        object lblChavePix: TLabel
          Left = 20
          Top = 30
          Width = 144
          Height = 15
          Caption = 'Chave PIX do Destinat'#225'rio'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -12
          Font.Name = 'Segoe UI'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object lblValorPix: TLabel
          Left = 20
          Top = 130
          Width = 54
          Height = 15
          Caption = 'Valor (R$)'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -12
          Font.Name = 'Segoe UI'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object lblDataPix: TLabel
          Left = 350
          Top = 130
          Width = 120
          Height = 15
          Caption = 'Data da Transfer'#234'ncia'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -12
          Font.Name = 'Segoe UI'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object lblMsgPix: TLabel
          Left = 20
          Top = 230
          Width = 120
          Height = 15
          Caption = 'Mensagem (Opcional)'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -12
          Font.Name = 'Segoe UI'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object edtChavePix: TEdit
          Left = 20
          Top = 55
          Width = 640
          Height = 28
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -15
          Font.Name = 'Segoe UI'
          Font.Style = []
          ParentFont = False
          TabOrder = 0
          TextHint = 'CPF, CNPJ, E-mail, Celular ou Chave Aleat'#243'ria'
        end
        object edtValorPix: TEdit
          Left = 20
          Top = 155
          Width = 300
          Height = 28
          Alignment = taRightJustify
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -15
          Font.Name = 'Segoe UI'
          Font.Style = [fsBold]
          ParentFont = False
          TabOrder = 1
          TextHint = '0,00'
        end
        object dtpDataPix: TDateTimePicker
          Left = 350
          Top = 155
          Width = 310
          Height = 28
          Date = 45361.000000000000000000
          Time = 0.500000000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -15
          Font.Name = 'Segoe UI'
          Font.Style = []
          ParentFont = False
          TabOrder = 2
        end
        object edtMensagemPix: TEdit
          Left = 20
          Top = 255
          Width = 640
          Height = 28
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -15
          Font.Name = 'Segoe UI'
          Font.Style = []
          ParentFont = False
          TabOrder = 3
          TextHint = 'Ex: Pagamento do almo'#231'o'
        end
      end
      object tsTed: TTabSheet
        Caption = 'TED / DOC'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = 'Segoe UI'
        Font.Style = [fsBold]
        ImageIndex = 1
        ParentFont = False
        object lblBancoTed: TLabel
          Left = 20
          Top = 30
          Width = 34
          Height = 15
          Caption = 'Banco'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -12
          Font.Name = 'Segoe UI'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object lblAgenciaTed: TLabel
          Left = 20
          Top = 130
          Width = 44
          Height = 15
          Caption = 'Ag'#234'ncia'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -12
          Font.Name = 'Segoe UI'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object lblContaTed: TLabel
          Left = 250
          Top = 130
          Width = 32
          Height = 15
          Caption = 'Conta'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -12
          Font.Name = 'Segoe UI'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object lblCpfTed: TLabel
          Left = 20
          Top = 230
          Width = 146
          Height = 15
          Caption = 'CPF / CNPJ do Destinat'#225'rio'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -12
          Font.Name = 'Segoe UI'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object lblValorTed: TLabel
          Left = 20
          Top = 330
          Width = 54
          Height = 15
          Caption = 'Valor (R$)'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -12
          Font.Name = 'Segoe UI'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object lblDataTed: TLabel
          Left = 350
          Top = 330
          Width = 120
          Height = 15
          Caption = 'Data da Transfer'#234'ncia'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -12
          Font.Name = 'Segoe UI'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object cbbBancoTed: TComboBox
          Left = 20
          Top = 55
          Width = 640
          Height = 28
          Style = csDropDownList
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -15
          Font.Name = 'Segoe UI'
          Font.Style = []
          ParentFont = False
          TabOrder = 0
        end
        object edtAgenciaTed: TEdit
          Left = 20
          Top = 155
          Width = 200
          Height = 28
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -15
          Font.Name = 'Segoe UI'
          Font.Style = []
          ParentFont = False
          TabOrder = 1
          TextHint = '0000'
        end
        object edtContaTed: TEdit
          Left = 250
          Top = 155
          Width = 200
          Height = 28
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -15
          Font.Name = 'Segoe UI'
          Font.Style = []
          ParentFont = False
          TabOrder = 2
          TextHint = '00000-0'
        end
        object edtCpfTed: TEdit
          Left = 20
          Top = 255
          Width = 300
          Height = 28
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -15
          Font.Name = 'Segoe UI'
          Font.Style = []
          ParentFont = False
          TabOrder = 3
          TextHint = '000.000.000-00'
        end
        object edtValorTed: TEdit
          Left = 20
          Top = 355
          Width = 300
          Height = 28
          Alignment = taRightJustify
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -15
          Font.Name = 'Segoe UI'
          Font.Style = [fsBold]
          ParentFont = False
          TabOrder = 4
          TextHint = '0,00'
        end
        object dtpDataTed: TDateTimePicker
          Left = 350
          Top = 355
          Width = 310
          Height = 28
          Date = 45361.000000000000000000
          Time = 0.500000000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -15
          Font.Name = 'Segoe UI'
          Font.Style = []
          ParentFont = False
          TabOrder = 5
        end
      end
    end
    object pnlFooter: TPanel
      Left = 0
      Top = 526
      Width = 900
      Height = 96
      Align = alBottom
      BevelOuter = bvNone
      Color = 15790320
      ParentBackground = False
      TabOrder = 1
      object btnCancelar: TButton
        Left = 412
        Top = 10
        Width = 100
        Height = 40
        Caption = 'Cancelar'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = 'Segoe UI'
        Font.Style = [fsBold]
        ParentFont = False
        TabOrder = 0
        OnClick = btnCancelarClick
      end
      object btnAvancar: TButton
        Left = 516
        Top = 10
        Width = 200
        Height = 40
        Caption = 'Avan'#231'ar para Revis'#227'o'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWhite
        Font.Height = -12
        Font.Name = 'Segoe UI'
        Font.Style = [fsBold]
        ParentFont = False
        TabOrder = 1
        OnClick = btnAvancarClick
      end
    end
  end
end
