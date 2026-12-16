object FormDemo: TFormDemo
  Left = 0
  Top = 0
  Caption = 'FluiPageControl4D - Demonstra'#231#227'o Interativa (7 Estilos GDI+)'
  ClientHeight = 740
  ClientWidth = 1140
  Color = clWhite
  Font.Charset = DEFAULT_CHARSET
  Font.Color = 1775640
  Font.Height = -12
  Font.Name = 'Google Sans'
  Font.Style = []
  Position = poScreenCenter
  OnCreate = FormCreate
  OnDestroy = FormDestroy
  TextHeight = 15
  object pnlSidebar: TPanel
    Left = 0
    Top = 0
    Width = 370
    Height = 740
    Align = alLeft
    BevelOuter = bvNone
    Color = clWhite
    ParentBackground = False
    TabOrder = 0
    object pnlHeader: TPanel
      Left = 0
      Top = 0
      Width = 370
      Height = 84
      Align = alTop
      BevelOuter = bvNone
      Color = clWhite
      ParentBackground = False
      TabOrder = 0
      object imgFlui: TImage
        Left = 14
        Top = 8
        Width = 136
        Height = 68
        Center = True
        Proportional = True
      end
      object lbTitleSettings: TLabel
        Left = 158
        Top = 27
        Width = 196
        Height = 25
        Caption = 'Configura'#231#245'es | Props'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = 1775640
        Font.Height = -19
        Font.Name = 'Google Sans'
        Font.Style = [fsBold]
        ParentFont = False
      end
    end
    object ScrollBox1: TScrollBox
      Left = 0
      Top = 84
      Width = 370
      Height = 656
      Align = alClient
      BevelInner = bvNone
      BevelOuter = bvNone
      BorderStyle = bsNone
      Color = clWhite
      ParentColor = False
      TabOrder = 1
      object gbStyle: TGroupBox
        Left = 12
        Top = 4
        Width = 336
        Height = 176
        Caption = ' Estilo e Posicionamento '
        TabOrder = 0
        object lblTabStyle: TLabel
          Left = 14
          Top = 22
          Width = 104
          Height = 15
          Caption = 'Estilo (TabStyle):'
        end
        object lblTabPosition: TLabel
          Left = 14
          Top = 70
          Width = 132
          Height = 15
          Caption = 'Posi'#231#227'o (TabPosition):'
        end
        object lblTabAlignment: TLabel
          Left = 14
          Top = 118
          Width = 166
          Height = 15
          Caption = 'Alinhamento (TabAlignment):'
        end
        object cbbTabStyle: TComboBox
          Left = 14
          Top = 40
          Width = 308
          Height = 23
          Style = csDropDownList
          TabOrder = 0
          OnChange = cbbTabStyleChange
          Items.Strings = (
            'tsUnderline (Barra Inferior)'
            'tsPills (P'#237'lulas Arredondadas)'
            'tsSegmented (iOS / shadcn Track)'
            'tsCard (Cart'#245'es Mesclados)'
            'tsBordered (Bot'#245'es com Borda)'
            'tsSidebar (Rail de Navega'#231#227'o)'
            'tsFolder (Abas Chrome B'#233'zier)')
        end
        object cbbTabPosition: TComboBox
          Left = 14
          Top = 88
          Width = 308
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
          Left = 14
          Top = 136
          Width = 308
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
      end
      object gbColors: TGroupBox
        Left = 12
        Top = 188
        Width = 336
        Height = 82
        Caption = ' Cores '
        TabOrder = 1
        object lblIndicatorColor: TLabel
          Left = 14
          Top = 22
          Width = 130
          Height = 15
          Caption = 'Cor do Indicador:'
        end
        object lblContentColor: TLabel
          Left = 176
          Top = 22
          Width = 130
          Height = 15
          Caption = 'Fundo do Conte'#250'do:'
        end
        object cbIndicatorColor: TColorBox
          Left = 14
          Top = 42
          Width = 148
          Height = 22
          Style = [cbStandardColors, cbExtendedColors, cbCustomColor]
          TabOrder = 0
          OnChange = ColorConfigChange
        end
        object cbContentColor: TColorBox
          Left = 176
          Top = 42
          Width = 146
          Height = 22
          Style = [cbStandardColors, cbExtendedColors, cbCustomColor]
          TabOrder = 1
          OnChange = ColorConfigChange
        end
      end
      object gbFeatures: TGroupBox
        Left = 12
        Top = 278
        Width = 336
        Height = 160
        Caption = ' Recursos '
        TabOrder = 2
        object chkShowCloseButtons: TCheckBox
          Left = 14
          Top = 22
          Width = 300
          Height = 19
          Caption = 'Exibir bot'#227'o fechar (ShowCloseButtons)'
          TabOrder = 0
          OnClick = chkOptionsClick
        end
        object chkShowAddButton: TCheckBox
          Left = 14
          Top = 44
          Width = 300
          Height = 19
          Caption = 'Exibir bot'#227'o + (ShowAddButton)'
          TabOrder = 1
          OnClick = chkOptionsClick
        end
        object chkAnimateIndicator: TCheckBox
          Left = 14
          Top = 66
          Width = 300
          Height = 19
          Caption = 'Anima'#231#227'o suave 60fps (AnimateIndicator)'
          TabOrder = 2
          OnClick = chkOptionsClick
        end
        object chkShowContentBorder: TCheckBox
          Left = 14
          Top = 88
          Width = 300
          Height = 19
          Caption = 'Borda do conte'#250'do (ShowContentBorder)'
          TabOrder = 3
          OnClick = chkOptionsClick
        end
        object chkShowIcons: TCheckBox
          Left = 14
          Top = 110
          Width = 300
          Height = 19
          Caption = 'Exibir '#237'cones (Images / ImageIndex)'
          TabOrder = 4
          OnClick = chkOptionsClick
        end
        object chkShowBadges: TCheckBox
          Left = 14
          Top = 132
          Width = 300
          Height = 19
          Caption = 'Exibir badges nas abas'
          TabOrder = 5
          OnClick = chkOptionsClick
        end
      end
      object gbDimensions: TGroupBox
        Left = 12
        Top = 446
        Width = 336
        Height = 162
        Caption = ' Dimens'#245'es '
        TabOrder = 3
        object lblTabHeightVal: TLabel
          Left = 14
          Top = 20
          Width = 140
          Height = 15
          Caption = 'Altura da Aba: 40 px'
        end
        object lblTabRoundingVal: TLabel
          Left = 14
          Top = 68
          Width = 180
          Height = 15
          Caption = 'Arredondamento da Aba: 8 px'
        end
        object lblRoundingVal: TLabel
          Left = 14
          Top = 116
          Width = 210
          Height = 15
          Caption = 'Arredondamento do Container: 10 px'
        end
        object tbarTabHeight: TTrackBar
          Left = 10
          Top = 36
          Width = 314
          Height = 28
          Max = 56
          Min = 28
          Position = 40
          TabOrder = 0
          TickStyle = tsNone
          OnChange = tbarDimensionsChange
        end
        object tbarTabRounding: TTrackBar
          Left = 10
          Top = 84
          Width = 314
          Height = 28
          Max = 20
          Position = 8
          TabOrder = 1
          TickStyle = tsNone
          OnChange = tbarDimensionsChange
        end
        object tbarRounding: TTrackBar
          Left = 10
          Top = 132
          Width = 314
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
        Top = 616
        Width = 336
        Height = 108
        Caption = ' A'#231#245'es Din'#226'micas '
        TabOrder = 4
        object btnAddTab: TButton
          Left = 14
          Top = 22
          Width = 148
          Height = 30
          Caption = '+ Nova Aba'
          TabOrder = 0
          OnClick = btnAddTabClick
        end
        object btnAddOverflowTabs: TButton
          Left = 174
          Top = 22
          Width = 148
          Height = 30
          Caption = '+5 Abas (Overflow)'
          TabOrder = 1
          OnClick = btnAddOverflowTabsClick
        end
        object btnPrevTab: TButton
          Left = 14
          Top = 62
          Width = 148
          Height = 30
          Caption = '< Aba Anterior'
          TabOrder = 2
          OnClick = btnPrevTabClick
        end
        object btnNextTab: TButton
          Left = 174
          Top = 62
          Width = 148
          Height = 30
          Caption = 'Pr'#243'xima Aba >'
          TabOrder = 3
          OnClick = btnNextTabClick
        end
      end
    end
  end
  object pnlPreviewContainer: TPanel
    Left = 370
    Top = 0
    Width = 770
    Height = 740
    Align = alClient
    BevelOuter = bvNone
    Color = 16316664
    Padding.Left = 24
    Padding.Top = 18
    Padding.Right = 24
    Padding.Bottom = 18
    ParentBackground = False
    TabOrder = 1
    object pnlTopHeader: TPanel
      Left = 24
      Top = 18
      Width = 722
      Height = 48
      Align = alTop
      BevelOuter = bvNone
      Color = 16316664
      ParentBackground = False
      TabOrder = 0
      object lblPreviewTitle: TLabel
        Left = 0
        Top = 2
        Width = 290
        Height = 20
        Caption = 'Pr'#233'-visualiza'#231#227'o Interativa (TFluiPageControl)'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = 1775640
        Font.Height = -15
        Font.Name = 'Google Sans'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object lblActiveInfo: TLabel
        Left = 0
        Top = 26
        Width = 210
        Height = 15
        Caption = 'Aba ativa: Vis'#227'o Geral ('#205'ndice 1 de 5)'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = 8024433
        Font.Height = -12
        Font.Name = 'Google Sans'
        Font.Style = []
        ParentFont = False
      end
    end
    object pnlPreviewHost: TPanel
      Left = 24
      Top = 66
      Width = 722
      Height = 524
      Align = alClient
      BevelOuter = bvNone
      Color = 16316664
      ParentBackground = False
      TabOrder = 1
    end
    object pnlLogContainer: TPanel
      Left = 24
      Top = 590
      Width = 722
      Height = 132
      Align = alBottom
      BevelOuter = bvNone
      Color = 16316664
      Padding.Top = 12
      ParentBackground = False
      TabOrder = 2
      object lblLogTitle: TLabel
        Left = 0
        Top = 12
        Width = 722
        Height = 18
        Align = alTop
        Caption = 'Log de Eventos (OnChanging, OnChange, OnTabClose, OnAddTabClick)'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = 8024433
        Font.Height = -11
        Font.Name = 'Google Sans'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object mmoLog: TMemo
        Left = 0
        Top = 30
        Width = 722
        Height = 102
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
