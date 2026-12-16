object FormDemo: TFormDemo
  Left = 0
  Top = 0
  Caption = 'FluiPageControl4D - Demonstracao Interativa (7 Estilos GDI+)'
  ClientHeight = 680
  ClientWidth = 1080
  Color = 16448250
  Font.Charset = DEFAULT_CHARSET
  Font.Color = 1775640
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  Position = poScreenCenter
  OnCreate = FormCreate
  OnDestroy = FormDestroy
  TextHeight = 15
  object pnlSidebar: TPanel
    Left = 0
    Top = 0
    Width = 285
    Height = 680
    Align = alLeft
    BevelOuter = bvNone
    Color = clWhite
    ParentBackground = False
    TabOrder = 0
    object lblTitle: TLabel
      Left = 16
      Top = 14
      Width = 162
      Height = 25
      Caption = 'FluiPageControl4D'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = 1775640
      Font.Height = -19
      Font.Name = 'Segoe UI Semibold'
      Font.Style = []
      ParentFont = False
    end
    object lblSubtitle: TLabel
      Left = 16
      Top = 41
      Width = 225
      Height = 15
      Caption = 'Painel de personalizacao em tempo real'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = 8024433
      Font.Height = -12
      Font.Name = 'Segoe UI'
      Font.Style = []
      ParentFont = False
    end
    object scrlSettings: TScrollBox
      Left = 0
      Top = 66
      Width = 285
      Height = 614
      Align = alBottom
      Anchors = [akLeft, akTop, akRight, akBottom]
      BorderStyle = bsNone
      Color = clWhite
      ParentColor = False
      TabOrder = 0
      object gbStyle: TGroupBox
        Left = 12
        Top = 4
        Width = 256
        Height = 222
        Caption = ' Estilo e Posicionamento '
        TabOrder = 0
        object lblTabStyle: TLabel
          Left = 12
          Top = 22
          Width = 91
          Height = 15
          Caption = 'Estilo (TabStyle):'
        end
        object lblTabPosition: TLabel
          Left = 12
          Top = 70
          Width = 117
          Height = 15
          Caption = 'Posicao (TabPosition):'
        end
        object lblTabAlignment: TLabel
          Left = 12
          Top = 118
          Width = 148
          Height = 15
          Caption = 'Alinhamento (TabAlignment):'
        end
        object lblAccentColor: TLabel
          Left = 12
          Top = 166
          Width = 136
          Height = 15
          Caption = 'Cor Destaque (Indicator):'
        end
        object cbbTabStyle: TComboBox
          Left = 12
          Top = 40
          Width = 232
          Height = 23
          Style = csDropDownList
          TabOrder = 0
          OnChange = cbbTabStyleChange
          Items.Strings = (
            'tsUnderline (Barra Inferior)'
            'tsPills (Pilulas Arredondadas)'
            'tsSegmented (iOS / shadcn Track)'
            'tsCard (Cartoes Mesclados)'
            'tsBordered (Botoes com Borda)'
            'tsSidebar (Rail de Navegacao)'
            'tsFolder (Abas Chrome Bezier)')
        end
        object cbbTabPosition: TComboBox
          Left = 12
          Top = 88
          Width = 232
          Height = 23
          Style = csDropDownList
          TabOrder = 1
          OnChange = cbbTabPositionChange
          Items.Strings = (
            'tpTop (Topo)'
            'tpBottom (Base)'
            'tpLeft (Esquerda)'
            'tpRight (Direita)')
        end
        object cbbTabAlignment: TComboBox
          Left = 12
          Top = 136
          Width = 232
          Height = 23
          Style = csDropDownList
          TabOrder = 2
          OnChange = cbbTabAlignmentChange
          Items.Strings = (
            'taLeft (Esquerda)'
            'taCenter (Centralizado)'
            'taRight (Direita)'
            'taFullWidth (Largura Total)')
        end
        object cbbAccentColor: TComboBox
          Left = 12
          Top = 184
          Width = 232
          Height = 23
          Style = csDropDownList
          TabOrder = 3
          OnChange = cbbAccentColorChange
          Items.Strings = (
            'Blue-600 (#2563EB)'
            'Emerald (#059669)'
            'Indigo (#4F46E5)'
            'Rose (#E11D48)'
            'Amber (#D97706)'
            'Zinc-900 (#18181B)')
        end
      end
      object gbFeatures: TGroupBox
        Left = 12
        Top = 234
        Width = 256
        Height = 160
        Caption = ' Recursos '
        TabOrder = 1
        object chkShowCloseButtons: TCheckBox
          Left = 12
          Top = 22
          Width = 225
          Height = 19
          Caption = 'Exibir botao fechar (ShowCloseButtons)'
          TabOrder = 0
          OnClick = chkOptionsClick
        end
        object chkShowAddButton: TCheckBox
          Left = 12
          Top = 44
          Width = 225
          Height = 19
          Caption = 'Exibir botao + (ShowAddButton)'
          TabOrder = 1
          OnClick = chkOptionsClick
        end
        object chkAnimateIndicator: TCheckBox
          Left = 12
          Top = 66
          Width = 225
          Height = 19
          Caption = 'Animacao 60fps (AnimateIndicator)'
          TabOrder = 2
          OnClick = chkOptionsClick
        end
        object chkShowContentBorder: TCheckBox
          Left = 12
          Top = 88
          Width = 225
          Height = 19
          Caption = 'Borda do conteudo (ShowContentBorder)'
          TabOrder = 3
          OnClick = chkOptionsClick
        end
        object chkShowIcons: TCheckBox
          Left = 12
          Top = 110
          Width = 225
          Height = 19
          Caption = 'Exibir icones (Images / ImageIndex)'
          TabOrder = 4
          OnClick = chkOptionsClick
        end
        object chkShowBadges: TCheckBox
          Left = 12
          Top = 132
          Width = 225
          Height = 19
          Caption = 'Exibir badges nas abas'
          TabOrder = 5
          OnClick = chkOptionsClick
        end
      end
      object gbDimensions: TGroupBox
        Left = 12
        Top = 402
        Width = 256
        Height = 162
        Caption = ' Dimensoes '
        TabOrder = 2
        object lblTabHeightVal: TLabel
          Left = 12
          Top = 20
          Width = 115
          Height = 15
          Caption = 'Altura da Aba: 40 px'
        end
        object lblTabRoundingVal: TLabel
          Left = 12
          Top = 68
          Width = 148
          Height = 15
          Caption = 'Arredondamento Aba: 8 px'
        end
        object lblRoundingVal: TLabel
          Left = 12
          Top = 116
          Width = 179
          Height = 15
          Caption = 'Arredondamento Container: 10 px'
        end
        object tbarTabHeight: TTrackBar
          Left = 8
          Top = 36
          Width = 238
          Height = 28
          Max = 56
          Min = 28
          Position = 40
          TabOrder = 0
          TickStyle = tsNone
          OnChange = tbarDimensionsChange
        end
        object tbarTabRounding: TTrackBar
          Left = 8
          Top = 84
          Width = 238
          Height = 28
          Max = 20
          Position = 8
          TabOrder = 1
          TickStyle = tsNone
          OnChange = tbarDimensionsChange
        end
        object tbarRounding: TTrackBar
          Left = 8
          Top = 132
          Width = 238
          Height = 28
          Max = 20
          Position = 10
          TabOrder = 2
          TickStyle = tsNone
          OnChange = tbarDimensionsChange
        end
      end
      object gbActions: TGroupBox
        Left = 12
        Top = 572
        Width = 256
        Height = 108
        Caption = ' Acoes Dinamicas '
        TabOrder = 3
        object btnAddTab: TButton
          Left = 12
          Top = 22
          Width = 112
          Height = 30
          Caption = '+ Nova Aba'
          TabOrder = 0
          OnClick = btnAddTabClick
        end
        object btnAddOverflowTabs: TButton
          Left = 132
          Top = 22
          Width = 112
          Height = 30
          Caption = '+5 (Overflow)'
          TabOrder = 1
          OnClick = btnAddOverflowTabsClick
        end
        object btnPrevTab: TButton
          Left = 12
          Top = 62
          Width = 112
          Height = 30
          Caption = '< Anterior'
          TabOrder = 2
          OnClick = btnPrevTabClick
        end
        object btnNextTab: TButton
          Left = 132
          Top = 62
          Width = 112
          Height = 30
          Caption = 'Proxima >'
          TabOrder = 3
          OnClick = btnNextTabClick
        end
      end
    end
  end
  object pnlMain: TPanel
    Left = 285
    Top = 0
    Width = 795
    Height = 680
    Align = alClient
    BevelOuter = bvNone
    Color = 16448250
    Padding.Left = 20
    Padding.Top = 16
    Padding.Right = 20
    Padding.Bottom = 16
    ParentBackground = False
    TabOrder = 1
    object pnlTopHeader: TPanel
      Left = 20
      Top = 16
      Width = 755
      Height = 46
      Align = alTop
      BevelOuter = bvNone
      Color = 16448250
      ParentBackground = False
      TabOrder = 0
      object lblPreviewTitle: TLabel
        Left = 0
        Top = 2
        Width = 228
        Height = 20
        Caption = 'Preview Interativo (TFluiPageControl)'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = 1775640
        Font.Height = -14
        Font.Name = 'Segoe UI Semibold'
        Font.Style = []
        ParentFont = False
      end
      object lblActiveInfo: TLabel
        Left = 0
        Top = 24
        Width = 160
        Height = 15
        Caption = 'Aba ativa: Visao Geral (1 de 5)'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = 8024433
        Font.Height = -12
        Font.Name = 'Segoe UI'
        Font.Style = []
        ParentFont = False
      end
    end
    object pnlPreviewHost: TPanel
      Left = 20
      Top = 62
      Width = 755
      Height = 472
      Align = alClient
      BevelOuter = bvNone
      Color = 16448250
      ParentBackground = False
      TabOrder = 1
    end
    object pnlLogContainer: TPanel
      Left = 20
      Top = 534
      Width = 755
      Height = 130
      Align = alBottom
      BevelOuter = bvNone
      Color = 16448250
      Padding.Top = 12
      ParentBackground = False
      TabOrder = 2
      object lblLogTitle: TLabel
        Left = 0
        Top = 12
        Width = 755
        Height = 18
        Align = alTop
        Caption = 'Log de Eventos (OnChanging, OnChange, OnTabClose, OnAddTabClick)'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = 8024433
        Font.Height = -11
        Font.Name = 'Segoe UI Semibold'
        Font.Style = []
        ParentFont = False
      end
      object mmoLog: TMemo
        Left = 0
        Top = 30
        Width = 755
        Height = 100
        Align = alClient
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = 1775640
        Font.Height = -11
        Font.Name = 'Consolas'
        Font.Style = []
        ParentFont = False
        ReadOnly = True
        ScrollBars = ssVertical
        TabOrder = 0
      end
    end
  end
end
