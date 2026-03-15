object frmExtrato: TfrmExtrato
  Left = 0
  Top = 0
  BorderStyle = bsNone
  Caption = 'Extrato'
  ClientHeight = 600
  ClientWidth = 836
  Color = 15790320
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  OnCreate = FormCreate
  TextHeight = 15
  object pnlFiltros: TPanel
    Left = 0
    Top = 0
    Width = 836
    Height = 100
    Align = alTop
    BevelOuter = bvNone
    Color = clWhite
    ParentBackground = False
    TabOrder = 0
    object lblPeriodo: TLabel
      Left = 20
      Top = 20
      Width = 52
      Height = 15
      Caption = 'PER'#205'ODO'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = 6579300
      Font.Height = -12
      Font.Name = 'Segoe UI'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object lblTipoLancamento: TLabel
      Left = 268
      Top = 20
      Width = 128
      Height = 15
      Caption = 'TIPO DE LAN'#199'AMENTO'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = 6579300
      Font.Height = -12
      Font.Name = 'Segoe UI'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object cbbPeriodo: TComboBox
      Left = 20
      Top = 45
      Width = 229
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
    object cbbTipoLancamento: TComboBox
      Left = 268
      Top = 45
      Width = 221
      Height = 28
      Style = csDropDownList
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -15
      Font.Name = 'Segoe UI'
      Font.Style = []
      ParentFont = False
      TabOrder = 1
    end
    object btnFiltrar: TButton
      Left = 516
      Top = 40
      Width = 120
      Height = 35
      Caption = 'Filtrar'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWhite
      Font.Height = -12
      Font.Name = 'Segoe UI'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 2
      OnClick = btnFiltrarClick
    end
    object btnExportarPDF: TButton
      Left = 650
      Top = 40
      Width = 160
      Height = 35
      Caption = 'Exportar PDF'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = 'Segoe UI'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 3
      OnClick = btnExportarPDFClick
    end
  end
  object pnlGridContainer: TPanel
    Left = 0
    Top = 100
    Width = 836
    Height = 500
    Align = alClient
    BevelOuter = bvNone
    Color = 15790320
    ParentBackground = False
    TabOrder = 1
    object lblTituloGrid: TLabel
      Left = 20
      Top = 20
      Width = 127
      Height = 21
      Caption = 'Extrato da Conta'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -16
      Font.Name = 'Segoe UI'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object dbgExtrato: TStringGrid
      Left = 20
      Top = 60
      Width = 790
      Height = 420
      DefaultRowHeight = 40
      FixedCols = 0
      RowCount = 7
      Options = [goFixedVertLine, goFixedHorzLine, goVertLine, goHorzLine, goRowSelect]
      TabOrder = 0
      OnDrawCell = dbgExtratoDrawCell
      ColWidths = (
        106
        120
        328
        121
        125)
    end
  end
end
