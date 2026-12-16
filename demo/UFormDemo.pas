unit UFormDemo;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes,
  System.Types, System.UITypes, Vcl.Graphics, Vcl.Controls, Vcl.Forms, Vcl.Dialogs,
  Vcl.StdCtrls, Vcl.ExtCtrls, Vcl.ComCtrls, Vcl.ImgList, FluiPageControl4D;

type
  TFormDemo = class(TForm)
    pnlSidebar: TPanel;
    lblTitle: TLabel;
    lblSubtitle: TLabel;
    scrlSettings: TScrollBox;
    gbStyle: TGroupBox;
    lblTabStyle: TLabel;
    cbbTabStyle: TComboBox;
    lblTabPosition: TLabel;
    cbbTabPosition: TComboBox;
    lblTabAlignment: TLabel;
    cbbTabAlignment: TComboBox;
    lblAccentColor: TLabel;
    cbbAccentColor: TComboBox;
    gbFeatures: TGroupBox;
    chkShowCloseButtons: TCheckBox;
    chkShowAddButton: TCheckBox;
    chkAnimateIndicator: TCheckBox;
    chkShowContentBorder: TCheckBox;
    chkShowIcons: TCheckBox;
    chkShowBadges: TCheckBox;
    gbDimensions: TGroupBox;
    lblTabHeightVal: TLabel;
    tbarTabHeight: TTrackBar;
    lblTabRoundingVal: TLabel;
    tbarTabRounding: TTrackBar;
    lblRoundingVal: TLabel;
    tbarRounding: TTrackBar;
    gbActions: TGroupBox;
    btnAddTab: TButton;
    btnAddOverflowTabs: TButton;
    btnPrevTab: TButton;
    btnNextTab: TButton;
    pnlMain: TPanel;
    pnlTopHeader: TPanel;
    lblPreviewTitle: TLabel;
    lblActiveInfo: TLabel;
    pnlPreviewHost: TPanel;
    pnlLogContainer: TPanel;
    lblLogTitle: TLabel;
    mmoLog: TMemo;
    procedure FormCreate(Sender: TObject);
    procedure FormDestroy(Sender: TObject);
    procedure cbbTabStyleChange(Sender: TObject);
    procedure cbbTabPositionChange(Sender: TObject);
    procedure cbbTabAlignmentChange(Sender: TObject);
    procedure cbbAccentColorChange(Sender: TObject);
    procedure chkOptionsClick(Sender: TObject);
    procedure tbarDimensionsChange(Sender: TObject);
    procedure btnAddTabClick(Sender: TObject);
    procedure btnAddOverflowTabsClick(Sender: TObject);
    procedure btnPrevTabClick(Sender: TObject);
    procedure btnNextTabClick(Sender: TObject);
  private
    FPageControl: TFluiPageControl;
    FTabIcons: TImageList;
    FDynamicCounter: Integer;
    procedure BuildDemoIcons;
    procedure PopulateInitialPages;
    procedure PopulateSheetContent(ASheet: TFluiTabSheet; const AHeading, ADescription: string);
    procedure AppendLog(const AMsg: string);
    procedure UpdateHeaderInfo;
    procedure PageControlChanging(Sender: TObject; NewPage: TFluiTabSheet; var AllowChange: Boolean);
    procedure PageControlChange(Sender: TObject);
    procedure PageControlTabClose(Sender: TObject; Page: TFluiTabSheet; var CanClose: Boolean);
    procedure PageControlAddTabClick(Sender: TObject);
  public
  end;

var
  FormDemo: TFormDemo;

implementation

{$R *.dfm}

procedure TFormDemo.FormCreate(Sender: TObject);
begin
  FDynamicCounter := 0;
  BuildDemoIcons;

  FPageControl := TFluiPageControl.Create(Self);
  FPageControl.Parent := pnlPreviewHost;
  FPageControl.Align := alClient;
  FPageControl.Color := FLUI_COLOR_ZINC_50;
  FPageControl.ContentColor := clWhite;
  FPageControl.TabStyle := tsUnderline;
  FPageControl.TabPosition := tpTop;
  FPageControl.TabAlignment := taLeft;
  FPageControl.TabHeight := 40;
  FPageControl.TabRounding := 8;
  FPageControl.Rounding := 10;
  FPageControl.ShowCloseButtons := True;
  FPageControl.ShowAddButton := True;
  FPageControl.AnimateIndicator := True;
  FPageControl.ShowContentBorder := True;
  FPageControl.Images := FTabIcons;
  FPageControl.OnChanging := PageControlChanging;
  FPageControl.OnChange := PageControlChange;
  FPageControl.OnTabClose := PageControlTabClose;
  FPageControl.OnAddTabClick := PageControlAddTabClick;

  PopulateInitialPages;

  cbbTabStyle.ItemIndex := Integer(FPageControl.TabStyle);
  cbbTabPosition.ItemIndex := Integer(FPageControl.TabPosition);
  cbbTabAlignment.ItemIndex := Integer(FPageControl.TabAlignment);
  cbbAccentColor.ItemIndex := 0;

  chkShowCloseButtons.Checked := FPageControl.ShowCloseButtons;
  chkShowAddButton.Checked := FPageControl.ShowAddButton;
  chkAnimateIndicator.Checked := FPageControl.AnimateIndicator;
  chkShowContentBorder.Checked := FPageControl.ShowContentBorder;
  chkShowIcons.Checked := True;
  chkShowBadges.Checked := True;

  tbarTabHeight.Position := FPageControl.TabHeight;
  tbarTabRounding.Position := FPageControl.TabRounding;
  tbarRounding.Position := FPageControl.Rounding;
  lblTabHeightVal.Caption := Format('Altura da Aba: %d px', [FPageControl.TabHeight]);
  lblTabRoundingVal.Caption := Format('Arredondamento Aba: %d px', [FPageControl.TabRounding]);
  lblRoundingVal.Caption := Format('Arredondamento Container: %d px', [FPageControl.Rounding]);

  UpdateHeaderInfo;
  AppendLog('FluiPageControl4D inicializado com 5 abas e 7 estilos modernos GDI+.');
end;

procedure TFormDemo.FormDestroy(Sender: TObject);
begin
  if Assigned(FPageControl) then
    FPageControl.Images := nil;
  FreeAndNil(FTabIcons);
end;

procedure TFormDemo.BuildDemoIcons;
const
  ICON_COLORS: array[0..4] of TColor = (
    FLUI_COLOR_BLUE_600,
    FLUI_COLOR_EMERALD,
    TColor($00D97706),
    TColor($009333EA),
    TColor($00E11D48)
  );
var
  I: Integer;
  LBmp: TBitmap;
begin
  FTabIcons := TImageList.Create(Self);
  FTabIcons.Width := 16;
  FTabIcons.Height := 16;
  FTabIcons.ColorDepth := cd32Bit;

  for I := 0 to High(ICON_COLORS) do
  begin
    LBmp := TBitmap.Create;
    try
      LBmp.PixelFormat := pf32bit;
      LBmp.SetSize(16, 16);
      LBmp.Canvas.Brush.Color := clFuchsia;
      LBmp.Canvas.FillRect(Rect(0, 0, 16, 16));

      LBmp.Canvas.Brush.Color := ICON_COLORS[I];
      LBmp.Canvas.Pen.Color := ICON_COLORS[I];
      case I of
        0: LBmp.Canvas.RoundRect(2, 2, 14, 14, 4, 4);
        1: LBmp.Canvas.Ellipse(2, 2, 14, 14);
        2:
          begin
            LBmp.Canvas.Rectangle(2, 9, 5, 14);
            LBmp.Canvas.Rectangle(6, 5, 10, 14);
            LBmp.Canvas.Rectangle(11, 2, 14, 14);
          end;
        3: LBmp.Canvas.RoundRect(2, 3, 14, 13, 3, 3);
        4: LBmp.Canvas.Polygon([Point(8, 2), Point(14, 8), Point(8, 14), Point(2, 8)]);
      end;
      FTabIcons.AddMasked(LBmp, clFuchsia);
    finally
      LBmp.Free;
    end;
  end;
end;

procedure TFormDemo.PopulateSheetContent(ASheet: TFluiTabSheet;
  const AHeading, ADescription: string);
var
  LPnlCard: TPanel;
  LLblHead, LLblDesc, LLblHint: TLabel;
  LEdtSample: TEdit;
  LBtnSample: TButton;
begin
  LPnlCard := TPanel.Create(ASheet);
  LPnlCard.Parent := ASheet;
  LPnlCard.Align := alClient;
  LPnlCard.BevelOuter := bvNone;
  LPnlCard.ParentBackground := False;
  LPnlCard.Color := clWhite;
  LPnlCard.Padding.SetBounds(24, 24, 24, 24);

  LLblHead := TLabel.Create(LPnlCard);
  LLblHead.Parent := LPnlCard;
  LLblHead.Left := 24;
  LLblHead.Top := 20;
  LLblHead.Font.Name := 'Segoe UI Semibold';
  LLblHead.Font.Size := 15;
  LLblHead.Font.Color := FLUI_COLOR_ZINC_900;
  LLblHead.Caption := AHeading;

  LLblDesc := TLabel.Create(LPnlCard);
  LLblDesc.Parent := LPnlCard;
  LLblDesc.Left := 24;
  LLblDesc.Top := 54;
  LLblDesc.Width := 460;
  LLblDesc.WordWrap := True;
  LLblDesc.Font.Name := 'Segoe UI';
  LLblDesc.Font.Size := 10;
  LLblDesc.Font.Color := FLUI_COLOR_ZINC_500;
  LLblDesc.Caption := ADescription;

  LEdtSample := TEdit.Create(LPnlCard);
  LEdtSample.Parent := LPnlCard;
  LEdtSample.Left := 24;
  LEdtSample.Top := 112;
  LEdtSample.Width := 260;
  LEdtSample.Font.Name := 'Segoe UI';
  LEdtSample.Font.Size := 10;
  LEdtSample.Text := 'Campo interativo na aba "' + ASheet.Caption + '"';

  LBtnSample := TButton.Create(LPnlCard);
  LBtnSample.Parent := LPnlCard;
  LBtnSample.Left := 296;
  LBtnSample.Top := 111;
  LBtnSample.Width := 110;
  LBtnSample.Height := 27;
  LBtnSample.Caption := 'Acao Demo';

  LLblHint := TLabel.Create(LPnlCard);
  LLblHint.Parent := LPnlCard;
  LLblHint.Left := 24;
  LLblHint.Top := 156;
  LLblHint.Font.Name := 'Segoe UI';
  LLblHint.Font.Size := 9;
  LLblHint.Font.Color := FLUI_COLOR_BLUE_600;
  LLblHint.Caption := 'Dica: clique em uma aba e use as setas do teclado (Left/Right/Up/Down/Home/End) para navegar.';
end;

procedure TFormDemo.PopulateInitialPages;
var
  LSheet: TFluiTabSheet;
begin
  LSheet := FPageControl.AddPage('Visao Geral');
  LSheet.ImageIndex := 0;
  LSheet.Closable := False;
  PopulateSheetContent(LSheet, 'Visao Geral do Sistema',
    'Esta aba principal possui Closable = False, demonstrando como proteger abas fixas mesmo com ShowCloseButtons ativado.');

  LSheet := FPageControl.AddPage('Analytics');
  LSheet.ImageIndex := 2;
  LSheet.BadgeText := 'Live';
  LSheet.BadgeColor := FLUI_COLOR_EMERALD;
  LSheet.BadgeTextColor := clWhite;
  PopulateSheetContent(LSheet, 'Metricas & Analytics',
    'Alterne entre os 7 estilos no painel esquerdo (Underline, Pills, Segmented, Card, Bordered, Sidebar e Folder) e observe a renderizacao GDI+ com antialiasing.');

  LSheet := FPageControl.AddPage('Mensagens');
  LSheet.ImageIndex := 1;
  LSheet.BadgeText := '12';
  LSheet.BadgeColor := FLUI_COLOR_BLUE_600;
  LSheet.BadgeTextColor := clWhite;
  PopulateSheetContent(LSheet, 'Central de Mensagens',
    'Badges dinamicos ajustam automaticamente a largura de cada aba e mantem legibilidade em todos os estilos, inclusive sobre pills preenchidos.');

  LSheet := FPageControl.AddPage('Relatorios');
  LSheet.ImageIndex := 3;
  LSheet.BadgeText := 'Novo';
  LSheet.BadgeColor := TColor($009333EA);
  LSheet.BadgeTextColor := clWhite;
  PopulateSheetContent(LSheet, 'Relatorios Gerenciais',
    'Experimente alternar TabPosition (Top, Bottom, Left, Right) e TabAlignment (Left, Center, Right, FullWidth) em tempo real.');

  LSheet := FPageControl.AddPage('Configuracoes');
  LSheet.ImageIndex := 4;
  PopulateSheetContent(LSheet, 'Configuracoes Avancadas',
    'Clique no botao "+" para criar novas abas dinamicamente ou adicione varias abas para testar as setas automaticas de scroll de overflow (< e >).');

  FPageControl.ActivePageIndex := 0;
end;

procedure TFormDemo.AppendLog(const AMsg: string);
begin
  mmoLog.Lines.Add(Format('[%s] %s', [FormatDateTime('hh:nn:ss', Now), AMsg]));
end;

procedure TFormDemo.UpdateHeaderInfo;
begin
  if FPageControl.ActivePage <> nil then
    lblActiveInfo.Caption := Format('Aba ativa: %s (Indice %d de %d)',
      [FPageControl.ActivePage.Caption, FPageControl.ActivePageIndex + 1, FPageControl.PageCount])
  else
    lblActiveInfo.Caption := Format('Nenhuma aba ativa (Total: %d)', [FPageControl.PageCount]);
end;

procedure TFormDemo.PageControlChanging(Sender: TObject; NewPage: TFluiTabSheet;
  var AllowChange: Boolean);
begin
  AppendLog(Format('OnChanging -> destino: "%s" (AllowChange = True)', [NewPage.Caption]));
end;

procedure TFormDemo.PageControlChange(Sender: TObject);
begin
  UpdateHeaderInfo;
  if FPageControl.ActivePage <> nil then
    AppendLog(Format('OnChange -> aba ativa agora: "%s"', [FPageControl.ActivePage.Caption]))
  else
    AppendLog('OnChange -> nenhuma aba ativa.');
end;

procedure TFormDemo.PageControlTabClose(Sender: TObject; Page: TFluiTabSheet;
  var CanClose: Boolean);
begin
  AppendLog(Format('OnTabClose -> fechando "%s"', [Page.Caption]));
end;

procedure TFormDemo.PageControlAddTabClick(Sender: TObject);
var
  LSheet: TFluiTabSheet;
begin
  Inc(FDynamicCounter);
  LSheet := FPageControl.AddPage(Format('Nova Aba %d', [FDynamicCounter]));
  LSheet.ImageIndex := FDynamicCounter mod 5;
  if chkShowBadges.Checked then
  begin
    LSheet.BadgeText := IntToStr(FDynamicCounter);
    LSheet.BadgeColor := FLUI_COLOR_BLUE_600;
  end;
  PopulateSheetContent(LSheet,
    Format('Aba Dinamica #%d', [FDynamicCounter]),
    'Criada dinamicamente via evento OnAddTabClick / AddPage. Voce pode fecha-la clicando no icone X da aba.');
  FPageControl.ActivePage := LSheet;
  UpdateHeaderInfo;
  AppendLog(Format('OnAddTabClick -> criada "%s"', [LSheet.Caption]));
end;

procedure TFormDemo.cbbTabStyleChange(Sender: TObject);
begin
  if cbbTabStyle.ItemIndex >= 0 then
  begin
    FPageControl.TabStyle := TFluiTabStyle(cbbTabStyle.ItemIndex);
    AppendLog('TabStyle alterado para: ' + cbbTabStyle.Text);
  end;
end;

procedure TFormDemo.cbbTabPositionChange(Sender: TObject);
begin
  if cbbTabPosition.ItemIndex >= 0 then
  begin
    FPageControl.TabPosition := TFluiTabPosition(cbbTabPosition.ItemIndex);
    AppendLog('TabPosition alterado para: ' + cbbTabPosition.Text);
  end;
end;

procedure TFormDemo.cbbTabAlignmentChange(Sender: TObject);
begin
  if cbbTabAlignment.ItemIndex >= 0 then
  begin
    FPageControl.TabAlignment := TFluiTabAlignment(cbbTabAlignment.ItemIndex);
    AppendLog('TabAlignment alterado para: ' + cbbTabAlignment.Text);
  end;
end;

procedure TFormDemo.cbbAccentColorChange(Sender: TObject);
begin
  case cbbAccentColor.ItemIndex of
    0: FPageControl.IndicatorColor := FLUI_COLOR_BLUE_600;
    1: FPageControl.IndicatorColor := FLUI_COLOR_EMERALD;
    2: FPageControl.IndicatorColor := TColor($00E5464F); // Indigo #4F46E5
    3: FPageControl.IndicatorColor := TColor($00481DE1); // Rose #E11D48
    4: FPageControl.IndicatorColor := TColor($000677D9); // Amber #D97706
    5: FPageControl.IndicatorColor := FLUI_COLOR_ZINC_900;
  end;
end;

procedure TFormDemo.chkOptionsClick(Sender: TObject);
var
  I: Integer;
begin
  FPageControl.ShowCloseButtons := chkShowCloseButtons.Checked;
  FPageControl.ShowAddButton := chkShowAddButton.Checked;
  FPageControl.AnimateIndicator := chkAnimateIndicator.Checked;
  FPageControl.ShowContentBorder := chkShowContentBorder.Checked;

  if chkShowIcons.Checked then
    FPageControl.Images := FTabIcons
  else
    FPageControl.Images := nil;

  for I := 0 to FPageControl.PageCount - 1 do
  begin
    if not chkShowBadges.Checked then
      FPageControl.Pages[I].BadgeText := ''
    else if I = 1 then
      FPageControl.Pages[I].BadgeText := 'Live'
    else if I = 2 then
      FPageControl.Pages[I].BadgeText := '12'
    else if I = 3 then
      FPageControl.Pages[I].BadgeText := 'Novo';
  end;
end;

procedure TFormDemo.tbarDimensionsChange(Sender: TObject);
begin
  FPageControl.TabHeight := tbarTabHeight.Position;
  FPageControl.TabRounding := tbarTabRounding.Position;
  FPageControl.Rounding := tbarRounding.Position;
  lblTabHeightVal.Caption := Format('Altura da Aba: %d px', [FPageControl.TabHeight]);
  lblTabRoundingVal.Caption := Format('Arredondamento Aba: %d px', [FPageControl.TabRounding]);
  lblRoundingVal.Caption := Format('Arredondamento Container: %d px', [FPageControl.Rounding]);
end;

procedure TFormDemo.btnAddTabClick(Sender: TObject);
begin
  PageControlAddTabClick(Sender);
end;

procedure TFormDemo.btnAddOverflowTabsClick(Sender: TObject);
var
  I: Integer;
begin
  for I := 1 to 5 do
    PageControlAddTabClick(Sender);
end;

procedure TFormDemo.btnPrevTabClick(Sender: TObject);
begin
  FPageControl.SelectNextPage(False);
end;

procedure TFormDemo.btnNextTabClick(Sender: TObject);
begin
  FPageControl.SelectNextPage(True);
end;

end.
