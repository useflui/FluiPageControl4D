unit UFormDemo;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes,
  System.Types, System.UITypes, Vcl.Graphics, Vcl.Controls, Vcl.Forms, Vcl.Dialogs,
  Vcl.StdCtrls, Vcl.ExtCtrls, Vcl.ComCtrls, Vcl.ImgList, Vcl.Imaging.pngimage,
  FluiPageControl4D;

type
  TFormDemo = class(TForm)
    pnlSidebar: TPanel;
    pnlHeader: TPanel;
    imgFlui: TImage;
    lbTitleSettings: TLabel;
    ScrollBox1: TScrollBox;
    gbStyle: TGroupBox;
    lblTabStyle: TLabel;
    cbbTabStyle: TComboBox;
    lblTabPosition: TLabel;
    cbbTabPosition: TComboBox;
    lblTabAlignment: TLabel;
    cbbTabAlignment: TComboBox;
    gbColors: TGroupBox;
    lblIndicatorColor: TLabel;
    cbIndicatorColor: TColorBox;
    lblContentColor: TLabel;
    cbContentColor: TColorBox;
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
    pnlPreviewContainer: TPanel;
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
    procedure ColorConfigChange(Sender: TObject);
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
    FLoadedFontPath: string;
    FInitializing: Boolean;
    procedure LoadGoogleSansFont;
    procedure UnloadGoogleSansFont;
    procedure LoadFluiLogo;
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

const
  FLUI_PREVIEW_BG = TColor($00F8F8F8);

procedure TFormDemo.LoadGoogleSansFont;
const
  FONT_REL_PATHS: array[0..3] of string = (
    '..\..\..\fonts-style\GoogleSans-VariableFont_GRAD,opsz,wght.ttf',
    '..\..\fonts-style\GoogleSans-VariableFont_GRAD,opsz,wght.ttf',
    '..\fonts-style\GoogleSans-VariableFont_GRAD,opsz,wght.ttf',
    'fonts-style\GoogleSans-VariableFont_GRAD,opsz,wght.ttf'
  );
var
  I: Integer;
  LBaseDir, LCandidate: string;
begin
  FLoadedFontPath := '';
  LBaseDir := ExtractFilePath(ParamStr(0));
  for I := 0 to High(FONT_REL_PATHS) do
  begin
    LCandidate := ExpandFileName(LBaseDir + FONT_REL_PATHS[I]);
    if FileExists(LCandidate) then
    begin
      if AddFontResourceEx(PChar(LCandidate), FR_PRIVATE, nil) > 0 then
      begin
        FLoadedFontPath := LCandidate;
        Break;
      end;
    end;
  end;

  Font.Name := 'Google Sans';
  lbTitleSettings.Font.Name := 'Google Sans';
  lblPreviewTitle.Font.Name := 'Google Sans';
  lblActiveInfo.Font.Name := 'Google Sans';
end;

procedure TFormDemo.UnloadGoogleSansFont;
begin
  if FLoadedFontPath <> '' then
  begin
    RemoveFontResourceEx(PChar(FLoadedFontPath), FR_PRIVATE, nil);
    FLoadedFontPath := '';
  end;
end;

procedure TFormDemo.LoadFluiLogo;
const
  LOGO_REL_PATHS: array[0..3] of string = (
    '..\..\..\assets\FLUI-logo.png',
    '..\..\assets\FLUI-logo.png',
    '..\assets\FLUI-logo.png',
    'assets\FLUI-logo.png'
  );
var
  LResStream: TResourceStream;
  LPng: TPngImage;
  I: Integer;
  LBaseDir, LCandidate: string;
begin
  if FindResource(HInstance, 'FLUI_LOGO', RT_RCDATA) <> 0 then
  begin
    LResStream := TResourceStream.Create(HInstance, 'FLUI_LOGO', RT_RCDATA);
    try
      LPng := TPngImage.Create;
      try
        LPng.LoadFromStream(LResStream);
        imgFlui.Picture.Assign(LPng);
      finally
        LPng.Free;
      end;
    finally
      LResStream.Free;
    end;
    Exit;
  end;

  LBaseDir := ExtractFilePath(ParamStr(0));
  for I := 0 to High(LOGO_REL_PATHS) do
  begin
    LCandidate := ExpandFileName(LBaseDir + LOGO_REL_PATHS[I]);
    if FileExists(LCandidate) then
    begin
      imgFlui.Picture.LoadFromFile(LCandidate);
      Break;
    end;
  end;
end;

procedure TFormDemo.FormCreate(Sender: TObject);
begin
  FInitializing := True;
  try
    FDynamicCounter := 0;
    LoadGoogleSansFont;
    LoadFluiLogo;
    BuildDemoIcons;

    FPageControl := TFluiPageControl.Create(Self);
    FPageControl.Parent := pnlPreviewHost;
    FPageControl.Align := alClient;
    FPageControl.Color := FLUI_PREVIEW_BG;
    FPageControl.ContentColor := clWhite;
    FPageControl.Font.Name := 'Google Sans';
    FPageControl.Font.Size := 9;
    FPageControl.TabStyle := tsUnderline;
    FPageControl.TabPosition := tpTop;
    FPageControl.TabAlignment := taLeft;
    FPageControl.TabHeight := 40;
    FPageControl.TabPaddingX := 12;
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
    cbIndicatorColor.Selected := FPageControl.IndicatorColor;
    cbContentColor.Selected := FPageControl.ContentColor;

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
    lblTabRoundingVal.Caption := Format('Arredondamento da Aba: %d px', [FPageControl.TabRounding]);
    lblRoundingVal.Caption := Format('Arredondamento do Container: %d px', [FPageControl.Rounding]);

    ActiveControl := FPageControl;
    UpdateHeaderInfo;
    AppendLog('FluiPageControl4D inicializado com 5 abas e 7 estilos modernos em GDI+.');
  finally
    FInitializing := False;
  end;
end;

procedure TFormDemo.FormDestroy(Sender: TObject);
begin
  if Assigned(FPageControl) then
    FPageControl.Images := nil;
  FreeAndNil(FTabIcons);
  UnloadGoogleSansFont;
end;

procedure TFormDemo.BuildDemoIcons;
const
  ICON_COLORS: array[0..4] of TColor = (
    FLUI_COLOR_BLUE_600,
    FLUI_COLOR_EMERALD,
    TColor($000677D9),
    TColor($00EA3393),
    TColor($00481DE1)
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
  LPnlCard.Color := FPageControl.ContentColor;
  LPnlCard.Padding.SetBounds(24, 24, 24, 24);

  LLblHead := TLabel.Create(LPnlCard);
  LLblHead.Parent := LPnlCard;
  LLblHead.Left := 24;
  LLblHead.Top := 20;
  LLblHead.Font.Name := 'Google Sans';
  LLblHead.Font.Size := 15;
  LLblHead.Font.Style := [fsBold];
  LLblHead.Font.Color := FLUI_COLOR_ZINC_900;
  LLblHead.Caption := AHeading;

  LLblDesc := TLabel.Create(LPnlCard);
  LLblDesc.Parent := LPnlCard;
  LLblDesc.AutoSize := False;
  LLblDesc.Left := 24;
  LLblDesc.Top := 56;
  LLblDesc.Width := 680;
  LLblDesc.Height := 52;
  LLblDesc.Anchors := [akLeft, akTop, akRight];
  LLblDesc.WordWrap := True;
  LLblDesc.Font.Name := 'Google Sans';
  LLblDesc.Font.Size := 10;
  LLblDesc.Font.Color := FLUI_COLOR_ZINC_500;
  LLblDesc.Caption := ADescription;

  LEdtSample := TEdit.Create(LPnlCard);
  LEdtSample.Parent := LPnlCard;
  LEdtSample.Left := 24;
  LEdtSample.Top := 124;
  LEdtSample.Width := 280;
  LEdtSample.Font.Name := 'Google Sans';
  LEdtSample.Font.Size := 10;
  LEdtSample.Text := 'Campo interativo na aba "' + ASheet.Caption + '"';

  LBtnSample := TButton.Create(LPnlCard);
  LBtnSample.Parent := LPnlCard;
  LBtnSample.Left := 316;
  LBtnSample.Top := 123;
  LBtnSample.Width := 116;
  LBtnSample.Height := 27;
  LBtnSample.Caption := 'Ação Demo';

  LLblHint := TLabel.Create(LPnlCard);
  LLblHint.Parent := LPnlCard;
  LLblHint.AutoSize := False;
  LLblHint.Left := 24;
  LLblHint.Top := 172;
  LLblHint.Width := 680;
  LLblHint.Height := 24;
  LLblHint.Anchors := [akLeft, akTop, akRight];
  LLblHint.Font.Name := 'Google Sans';
  LLblHint.Font.Size := 9;
  LLblHint.Font.Color := FLUI_COLOR_BLUE_600;
  LLblHint.Caption := 'Dica: clique em uma aba e use as setas do teclado (Esquerda/Direita/Cima/Baixo/Home/End).';
end;

procedure TFormDemo.PopulateInitialPages;
var
  LSheet: TFluiTabSheet;
begin
  LSheet := FPageControl.AddPage('Visão Geral');
  LSheet.ImageIndex := 0;
  LSheet.Closable := False;
  PopulateSheetContent(LSheet, 'Visão Geral do Sistema',
    'Esta aba principal possui Closable = False, demonstrando como proteger abas fixas mesmo com ShowCloseButtons ativado.');

  LSheet := FPageControl.AddPage('Analytics');
  LSheet.ImageIndex := 2;
  LSheet.BadgeText := 'Ao vivo';
  LSheet.BadgeColor := FLUI_COLOR_EMERALD;
  LSheet.BadgeTextColor := clWhite;
  PopulateSheetContent(LSheet, 'Métricas e Analytics',
    'Alterne entre os 7 estilos no painel esquerdo (Underline, Pílulas, Segmentado, Cartão, Contornado, Sidebar e Pasta) e observe a renderização GDI+ com antialiasing.');

  LSheet := FPageControl.AddPage('Mensagens');
  LSheet.ImageIndex := 1;
  LSheet.BadgeText := '12';
  LSheet.BadgeColor := FLUI_COLOR_BLUE_600;
  LSheet.BadgeTextColor := clWhite;
  PopulateSheetContent(LSheet, 'Central de Mensagens',
    'Badges dinâmicos ajustam automaticamente a largura de cada aba e mantêm ótima legibilidade em todos os estilos, inclusive sobre pílulas preenchidas.');

  LSheet := FPageControl.AddPage('Relatórios');
  LSheet.ImageIndex := 3;
  LSheet.BadgeText := 'Novo';
  LSheet.BadgeColor := TColor($00EA3393);
  LSheet.BadgeTextColor := clWhite;
  PopulateSheetContent(LSheet, 'Relatórios Gerenciais',
    'Experimente alternar TabPosition (Topo, Base, Esquerda, Direita) e TabAlignment (Esquerda, Centro, Direita, Largura Total) em tempo real.');

  LSheet := FPageControl.AddPage('Configurações');
  LSheet.ImageIndex := 4;
  PopulateSheetContent(LSheet, 'Configurações Avançadas',
    'Clique no botão "+" para criar novas abas dinamicamente ou adicione várias abas para testar as setas automáticas de rolagem (< e >).');

  FPageControl.ActivePageIndex := 0;
end;

procedure TFormDemo.AppendLog(const AMsg: string);
begin
  mmoLog.Lines.Add(Format('[%s] %s', [FormatDateTime('hh:nn:ss', Now), AMsg]));
end;

procedure TFormDemo.UpdateHeaderInfo;
begin
  if FPageControl.ActivePage <> nil then
    lblActiveInfo.Caption := Format('Aba ativa: %s (Índice %d de %d)',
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
    LSheet.BadgeColor := FPageControl.IndicatorColor;
  end;
  PopulateSheetContent(LSheet,
    Format('Aba Dinâmica #%d', [FDynamicCounter]),
    'Criada dinamicamente via evento OnAddTabClick / AddPage. Você pode fechá-la clicando no ícone X da aba.');
  FPageControl.ActivePage := LSheet;
  UpdateHeaderInfo;
  AppendLog(Format('OnAddTabClick -> criada "%s"', [LSheet.Caption]));
end;

procedure TFormDemo.cbbTabStyleChange(Sender: TObject);
begin
  if FInitializing then
    Exit;
  if cbbTabStyle.ItemIndex >= 0 then
  begin
    FPageControl.TabStyle := TFluiTabStyle(cbbTabStyle.ItemIndex);
    AppendLog('TabStyle alterado para: ' + cbbTabStyle.Text);
  end;
end;

procedure TFormDemo.cbbTabPositionChange(Sender: TObject);
begin
  if FInitializing then
    Exit;
  if cbbTabPosition.ItemIndex >= 0 then
  begin
    FPageControl.TabPosition := TFluiTabPosition(cbbTabPosition.ItemIndex);
    AppendLog('TabPosition alterado para: ' + cbbTabPosition.Text);
  end;
end;

procedure TFormDemo.cbbTabAlignmentChange(Sender: TObject);
begin
  if FInitializing then
    Exit;
  if cbbTabAlignment.ItemIndex >= 0 then
  begin
    FPageControl.TabAlignment := TFluiTabAlignment(cbbTabAlignment.ItemIndex);
    AppendLog('TabAlignment alterado para: ' + cbbTabAlignment.Text);
  end;
end;

procedure TFormDemo.ColorConfigChange(Sender: TObject);
var
  I, J: Integer;
  LSheet: TFluiTabSheet;
begin
  if FInitializing then
    Exit;
  FPageControl.IndicatorColor := cbIndicatorColor.Selected;
  FPageControl.ContentColor := cbContentColor.Selected;

  for I := 0 to FPageControl.PageCount - 1 do
  begin
    LSheet := FPageControl.Pages[I];
    for J := 0 to LSheet.ControlCount - 1 do
      if LSheet.Controls[J] is TPanel then
        TPanel(LSheet.Controls[J]).Color := FPageControl.ContentColor;
  end;
end;

procedure TFormDemo.chkOptionsClick(Sender: TObject);
var
  I: Integer;
begin
  if FInitializing then
    Exit;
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
      FPageControl.Pages[I].BadgeText := 'Ao vivo'
    else if I = 2 then
      FPageControl.Pages[I].BadgeText := '12'
    else if I = 3 then
      FPageControl.Pages[I].BadgeText := 'Novo';
  end;
end;

procedure TFormDemo.tbarDimensionsChange(Sender: TObject);
begin
  if FInitializing then
    Exit;
  FPageControl.TabHeight := tbarTabHeight.Position;
  FPageControl.TabRounding := tbarTabRounding.Position;
  FPageControl.Rounding := tbarRounding.Position;
  lblTabHeightVal.Caption := Format('Altura da Aba: %d px', [FPageControl.TabHeight]);
  lblTabRoundingVal.Caption := Format('Arredondamento da Aba: %d px', [FPageControl.TabRounding]);
  lblRoundingVal.Caption := Format('Arredondamento do Container: %d px', [FPageControl.Rounding]);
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
