unit FluiPageControl4D;

interface

uses
  System.SysUtils, System.Classes, System.Types, System.UITypes, System.Math,
  System.Generics.Collections,
  Winapi.Windows, Winapi.Messages, Winapi.GDIPAPI, Winapi.GDIPOBJ,
  Vcl.Controls, Vcl.Graphics, Vcl.Forms, Vcl.ExtCtrls, Vcl.ImgList,
  Vcl.Imaging.pngimage, Vcl.Imaging.jpeg, Vcl.Imaging.GIFImg;

const
  WM_FLUI_MOTION_CONFIG = WM_USER + 751;

  FLUI_COLOR_ZINC_900 = TColor($001B1818); // #18181B
  FLUI_COLOR_ZINC_500 = TColor($007A7171); // #71717A
  FLUI_COLOR_ZINC_200 = TColor($00E7E4E4); // #E4E4E7
  FLUI_COLOR_ZINC_100 = TColor($00F5F4F4); // #F4F4F5
  FLUI_COLOR_ZINC_50  = TColor($00FAFAFA); // #FAFAFA
  FLUI_COLOR_BLUE_600 = TColor($00EB6325); // #2563EB
  FLUI_COLOR_BLUE_50  = TColor($00FFF6EF); // #EFF6FF
  FLUI_COLOR_EMERALD  = TColor($00699605); // #059669

type
  TFluiPageControl = class;
  TFluiTabSheet = class;

  TFluiTabStyle = (
    tsUnderline,
    tsPills,
    tsSegmented,
    tsCard,
    tsBordered,
    tsSidebar,
    tsFolder
  );

  TFluiTabPosition = (
    tpTop,
    tpBottom,
    tpLeft,
    tpRight
  );

  TFluiTabAlignment = (
    taLeft,
    taCenter,
    taRight,
    taFullWidth
  );

  TFluiPageTransition = (
    ptNone,
    ptSlideHorizontal,
    ptSlideVertical,
    ptPopReveal
  );

  TFluiPageControlMotion = class(TPersistent)
  private
    FEnabled: Boolean;
    FTabTransition: TFluiPageTransition;
    FTransitionDurationMs: Integer;
    FBorderBeamOnActiveTab: Boolean;
    FBorderBeamColorStart: TColor;
    FBorderBeamColorEnd: TColor;
    FHoverTabGlow: Boolean;
    FOnChange: TNotifyEvent;
    procedure DoChanged;
    procedure SetEnabled(const Value: Boolean);
    procedure SetTabTransition(const Value: TFluiPageTransition);
    procedure SetTransitionDurationMs(const Value: Integer);
    procedure SetBorderBeamOnActiveTab(const Value: Boolean);
    procedure SetBorderBeamColorStart(const Value: TColor);
    procedure SetBorderBeamColorEnd(const Value: TColor);
    procedure SetHoverTabGlow(const Value: Boolean);
  public
    constructor Create;
    procedure Assign(Source: TPersistent); override;
    property OnChange: TNotifyEvent read FOnChange write FOnChange;
  published
    property Enabled: Boolean read FEnabled write SetEnabled default True;
    property TabTransition: TFluiPageTransition read FTabTransition write SetTabTransition default ptSlideHorizontal;
    property TransitionDurationMs: Integer read FTransitionDurationMs write SetTransitionDurationMs default 220;
    property BorderBeamOnActiveTab: Boolean read FBorderBeamOnActiveTab write SetBorderBeamOnActiveTab default False;
    property BorderBeamColorStart: TColor read FBorderBeamColorStart write SetBorderBeamColorStart default FLUI_COLOR_BLUE_600;
    property BorderBeamColorEnd: TColor read FBorderBeamColorEnd write SetBorderBeamColorEnd default TColor($00ED3A7C);
    property HoverTabGlow: Boolean read FHoverTabGlow write SetHoverTabGlow default True;
  end;

  TFluiTabChangingEvent = procedure(Sender: TObject; NewPage: TFluiTabSheet;
    var AllowChange: Boolean) of object;
  TFluiTabCloseEvent = procedure(Sender: TObject; Page: TFluiTabSheet;
    var CanClose: Boolean) of object;

  TFluiTabLayoutItem = record
    Page: TFluiTabSheet;
    PageIndex: Integer;
    TabRect: TRect;
    BaseRect: TRect;
    IconRect: TRect;
    CloseRect: TRect;
    HasIcon: Boolean;
    HasClose: Boolean;
    NaturalExtent: Integer;
  end;

  TFluiTabSheet = class(TCustomControl)
  private
    FPageControl: TFluiPageControl;
    FTabVisible: Boolean;
    FTabEnabled: Boolean;
    FBadgeText: string;
    FBadgeColor: TColor;
    FBadgeTextColor: TColor;
    FClosable: Boolean;
    FImageIndex: System.UITypes.TImageIndex;
    FIcon: TPicture;
    function GetPageIndex: Integer;
    procedure SetPageControl(const Value: TFluiPageControl);
    procedure SetPageIndex(const Value: Integer);
    procedure SetTabVisible(const Value: Boolean);
    procedure SetTabEnabled(const Value: Boolean);
    procedure SetBadgeText(const Value: string);
    procedure SetBadgeColor(const Value: TColor);
    procedure SetBadgeTextColor(const Value: TColor);
    procedure SetClosable(const Value: Boolean);
    procedure SetImageIndex(const Value: System.UITypes.TImageIndex);
    procedure SetIcon(const Value: TPicture);
    procedure IconChanged(Sender: TObject);
    procedure NotifyPageControl(ARebuildLayout: Boolean = True);
  protected
    procedure ReadState(Reader: TReader); override;
    procedure SetParent(AParent: TWinControl); override;
    procedure Notification(AComponent: TComponent; Operation: TOperation); override;
    procedure Paint; override;
    procedure CMTextChanged(var Message: TMessage); message CM_TEXTCHANGED;
    procedure WMEraseBkgnd(var Message: TWMEraseBkgnd); message WM_ERASEBKGND;
  public
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;
    property PageControl: TFluiPageControl read FPageControl write SetPageControl;
  published
    property PageIndex: Integer read GetPageIndex write SetPageIndex stored False;
    property Caption;
    property Color default clDefault;
    property Font;
    property ParentFont;
    property ParentShowHint;
    property PopupMenu;
    property ShowHint;
    property TabVisible: Boolean read FTabVisible write SetTabVisible default True;
    property TabEnabled: Boolean read FTabEnabled write SetTabEnabled default True;
    property BadgeText: string read FBadgeText write SetBadgeText;
    property BadgeColor: TColor read FBadgeColor write SetBadgeColor default FLUI_COLOR_BLUE_600;
    property BadgeTextColor: TColor read FBadgeTextColor write SetBadgeTextColor default clWhite;
    property Closable: Boolean read FClosable write SetClosable default True;
    property ImageIndex: System.UITypes.TImageIndex read FImageIndex write SetImageIndex default -1;
    property Icon: TPicture read FIcon write SetIcon;
    property Padding;
    property OnClick;
    property OnContextPopup;
    property OnDblClick;
    property OnEnter;
    property OnExit;
    property OnMouseDown;
    property OnMouseEnter;
    property OnMouseLeave;
    property OnMouseMove;
    property OnMouseUp;
    property OnResize;
  end;

  TFluiPageControl = class(TCustomControl)
  private
    FPages: TList<TFluiTabSheet>;
    FActivePage: TFluiTabSheet;
    FTabStyle: TFluiTabStyle;
    FTabPosition: TFluiTabPosition;
    FTabAlignment: TFluiTabAlignment;
    FTabHeight: Integer;
    FTabWidth: Integer;
    FTabSpacing: Integer;
    FTabPaddingX: Integer;
    FRounding: Integer;
    FTabRounding: Integer;
    FBorderColor: TColor;
    FBorderWidth: Integer;
    FShowContentBorder: Boolean;
    FContentColor: TColor;
    FIndicatorHeight: Integer;
    FIndicatorColor: TColor;
    FAnimateIndicator: Boolean;
    FTabTextColor: TColor;
    FActiveTabTextColor: TColor;
    FActiveTabColor: TColor;
    FHoverTabColor: TColor;
    FTrackColor: TColor;
    FDividerColor: TColor;
    FShowCloseButtons: Boolean;
    FShowAddButton: Boolean;
    FImages: TCustomImageList;
    FImageChangeLink: TChangeLink;

    // Layout & interaction state
    FLayoutItems: TArray<TFluiTabLayoutItem>;
    FTabBarRect: TRect;
    FContentRect: TRect;
    FScrollViewportRect: TRect;
    FScrollPrevRect: TRect;
    FScrollNextRect: TRect;
    FAddButtonRect: TRect;
    FTrackRect: TRect;
    FOverflowing: Boolean;
    FScrollOffset: Integer;
    FMaxScrollOffset: Integer;
    FComputedStripWidth: Integer;
    FLayoutDirty: Boolean;

    FHoveredTabIndex: Integer;
    FHoveredCloseIndex: Integer;
    FHoveredAddBtn: Boolean;
    FHoveredScrollPrev: Boolean;
    FHoveredScrollNext: Boolean;

    // Animation state
    FAnimTimer: TTimer;
    FIndicatorCurrent: TGPRectF;
    FIndicatorTarget: TGPRectF;
    FIndicatorInitialized: Boolean;
    FIndicatorAnimating: Boolean;

    // Motion state
    FMotion: TFluiPageControlMotion;
    FTransActive: Boolean;
    FTransPage: TFluiTabSheet;
    FTransStartTick: Cardinal;
    FTransDir: Integer;
    FBeamPhase: Single;

    // Events
    FOnChanging: TFluiTabChangingEvent;
    FOnChange: TNotifyEvent;
    FOnTabClose: TFluiTabCloseEvent;
    FOnAddTabClick: TNotifyEvent;

    function GetPageCount: Integer;
    function GetPages(Index: Integer): TFluiTabSheet;
    function GetActivePageIndex: Integer;
    procedure SetActivePage(const Value: TFluiTabSheet);
    procedure SetActivePageIndex(const Value: Integer);
    procedure SetTabStyle(const Value: TFluiTabStyle);
    procedure SetTabPosition(const Value: TFluiTabPosition);
    procedure SetTabAlignment(const Value: TFluiTabAlignment);
    procedure SetTabHeight(const Value: Integer);
    procedure SetTabWidth(const Value: Integer);
    procedure SetTabSpacing(const Value: Integer);
    procedure SetTabPaddingX(const Value: Integer);
    procedure SetRounding(const Value: Integer);
    procedure SetTabRounding(const Value: Integer);
    procedure SetBorderColor(const Value: TColor);
    procedure SetBorderWidth(const Value: Integer);
    procedure SetShowContentBorder(const Value: Boolean);
    procedure SetContentColor(const Value: TColor);
    procedure SetIndicatorHeight(const Value: Integer);
    procedure SetIndicatorColor(const Value: TColor);
    procedure SetAnimateIndicator(const Value: Boolean);
    procedure SetTabTextColor(const Value: TColor);
    procedure SetActiveTabTextColor(const Value: TColor);
    procedure SetActiveTabColor(const Value: TColor);
    procedure SetHoverTabColor(const Value: TColor);
    procedure SetTrackColor(const Value: TColor);
    procedure SetDividerColor(const Value: TColor);
    procedure SetShowCloseButtons(const Value: Boolean);
    procedure SetShowAddButton(const Value: Boolean);
    procedure SetImages(const Value: TCustomImageList);
    procedure SetMotion(const Value: TFluiPageControlMotion);

    procedure ImageListChange(Sender: TObject);
    procedure MotionChanged(Sender: TObject);
    procedure EnsureAnimTimer;
    procedure UpdateMotionTimer;
    procedure StartPageTransition(APage: TFluiTabSheet; ADirection: Integer);
    procedure FinishPageTransition;
    procedure ApplyPageTransitionStep(AProgress: Single);
    procedure AnimTimerTick(Sender: TObject);

    procedure InsertPageInternal(APage: TFluiTabSheet);
    procedure RemovePageInternal(APage: TFluiTabSheet);
    procedure MovePageInternal(APage: TFluiTabSheet; ANewIndex: Integer);
    procedure PagePropertiesChanged(APage: TFluiTabSheet; ARebuildLayout: Boolean);

    function IsVertical: Boolean;
    function GetContentGap: Integer;
    function GetTabBarThickness: Integer;
    function HasPageIcon(APage: TFluiTabSheet; out AIconW, AIconH: Integer): Boolean;
    function MeasureTextWidth(const AText: string; ABold: Boolean; ASizeDelta: Integer = 0): Integer;
    function MeasureTabNaturalWidth(APage: TFluiTabSheet): Integer;
    procedure UpdateLayout(AAllowAnimate: Boolean = False);
    procedure UpdateActivePageVisibility;
    procedure EnsureActiveTabVisible;
    function ComputeIndicatorRect(const ATabRect: TRect): TGPRectF;
    procedure StartIndicatorAnimation(const ATarget: TGPRectF; AAnimate: Boolean);
    function TrySetActivePage(APage: TFluiTabSheet): Boolean;
    function FindLayoutIndexByPage(APage: TFluiTabSheet): Integer;
    function HitTestCloseButton(X, Y: Integer): Integer;

    // Color & GDI+ Helpers
    function ColorToGP(AColor: TColor; AAlpha: Byte = 255): TGPColor;
    function BlendColor(AColor1, AColor2: TColor; AWeight: Single): TColor;
    function GetEffectiveActiveTextColor: TColor;
    function GetEffectiveActiveFillColor: TColor;
    function CreateRoundRectPath(const ARect: TGPRectF; ARadius: Single;
      ATL: Boolean = True; ATR: Boolean = True;
      ABR: Boolean = True; ABL: Boolean = True): TGPGraphicsPath;
    function CreateFolderTabPath(const ARect: TGPRectF; ARadius, AShoulder: Single): TGPGraphicsPath;
    function SampleRoundRectPoint(const ARect: TGPRectF; ARadius, AFraction: Single): TGPPointF;
    procedure PaintBorderBeam(AGraphics: TGPGraphics; const ARect: TGPRectF;
      ARadius, APhase: Single; AColorStart, AColorEnd: TColor; AWidth: Single);

    // Painting sub-routines
    procedure PaintContentArea(AGraphics: TGPGraphics);
    procedure PaintTabBarBackground(AGraphics: TGPGraphics);
    procedure PaintTabItem(AGraphics: TGPGraphics; const AItem: TFluiTabLayoutItem;
      AIsActive, AIsHovered, AIsCloseHovered: Boolean);
    procedure PaintTabInnerContent(AGraphics: TGPGraphics; const AItem: TFluiTabLayoutItem;
      AIsActive, AIsCloseHovered: Boolean);
    procedure PaintFloatingIndicator(AGraphics: TGPGraphics);
    procedure PaintScrollButton(AGraphics: TGPGraphics; const ARect: TRect;
      AIsNext, AEnabled, AHovered: Boolean);
    procedure PaintAddButton(AGraphics: TGPGraphics; const ARect: TRect; AHovered: Boolean);
    procedure PaintTabIconsVCL;
  protected
    procedure Loaded; override;
    procedure Paint; override;
    procedure Resize; override;
    procedure AdjustClientRect(var Rect: TRect); override;
    procedure AlignControls(AControl: TControl; var Rect: TRect); override;
    procedure ShowControl(AControl: TControl); override;
    procedure SetChildOrder(Child: TComponent; Order: Integer); override;
    procedure Notification(AComponent: TComponent; Operation: TOperation); override;

    procedure MouseMove(Shift: TShiftState; X, Y: Integer); override;
    procedure MouseDown(Button: TMouseButton; Shift: TShiftState; X, Y: Integer); override;
    function DoMouseWheel(Shift: TShiftState; WheelDelta: Integer; MousePos: TPoint): Boolean; override;
    procedure KeyDown(var Key: Word; Shift: TShiftState); override;

    function CanChange(ANewPage: TFluiTabSheet): Boolean; virtual;
    procedure DoChange; virtual;
    procedure DoTabClose(APage: TFluiTabSheet); virtual;
    procedure DoAddTabClick; virtual;

    procedure WMEraseBkgnd(var Message: TWMEraseBkgnd); message WM_ERASEBKGND;
    procedure WMGetDlgCode(var Message: TWMGetDlgCode); message WM_GETDLGCODE;
    procedure CMMouseLeave(var Message: TMessage); message CM_MOUSELEAVE;
    procedure CMFontChanged(var Message: TMessage); message CM_FONTCHANGED;
    procedure CMDesignHitTest(var Message: TCMDesignHitTest); message CM_DESIGNHITTEST;
    procedure WMFluiMotionConfig(var Message: TMessage); message WM_FLUI_MOTION_CONFIG;
  public
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;
    procedure GetChildren(Proc: TGetChildProc; Root: TComponent); override;

    function AddPage(const ACaption: string = ''): TFluiTabSheet;
    procedure RemovePage(AIndex: Integer); overload;
    procedure RemovePage(APage: TFluiTabSheet); overload;
    function FindNextPage(CurPage: TFluiTabSheet; GoForward, CheckTabVisible: Boolean): TFluiTabSheet;
    procedure SelectNextPage(GoForward: Boolean; CheckTabVisible: Boolean = True);
    function TabIndexAtPos(X, Y: Integer): Integer;

    property Pages[Index: Integer]: TFluiTabSheet read GetPages;
    property PageCount: Integer read GetPageCount;
  published
    property ActivePage: TFluiTabSheet read FActivePage write SetActivePage;
    property ActivePageIndex: Integer read GetActivePageIndex write SetActivePageIndex stored False;

    property TabStyle: TFluiTabStyle read FTabStyle write SetTabStyle default tsUnderline;
    property TabPosition: TFluiTabPosition read FTabPosition write SetTabPosition default tpTop;
    property TabAlignment: TFluiTabAlignment read FTabAlignment write SetTabAlignment default taLeft;
    property TabHeight: Integer read FTabHeight write SetTabHeight default 40;
    property TabWidth: Integer read FTabWidth write SetTabWidth default 0;
    property TabSpacing: Integer read FTabSpacing write SetTabSpacing default 4;
    property TabPaddingX: Integer read FTabPaddingX write SetTabPaddingX default 14;

    property Rounding: Integer read FRounding write SetRounding default 10;
    property TabRounding: Integer read FTabRounding write SetTabRounding default 8;
    property BorderColor: TColor read FBorderColor write SetBorderColor default FLUI_COLOR_ZINC_200;
    property BorderWidth: Integer read FBorderWidth write SetBorderWidth default 1;
    property ShowContentBorder: Boolean read FShowContentBorder write SetShowContentBorder default True;
    property ContentColor: TColor read FContentColor write SetContentColor default clWhite;

    property IndicatorHeight: Integer read FIndicatorHeight write SetIndicatorHeight default 3;
    property IndicatorColor: TColor read FIndicatorColor write SetIndicatorColor default FLUI_COLOR_BLUE_600;
    property AnimateIndicator: Boolean read FAnimateIndicator write SetAnimateIndicator default True;

    property TabTextColor: TColor read FTabTextColor write SetTabTextColor default FLUI_COLOR_ZINC_500;
    property ActiveTabTextColor: TColor read FActiveTabTextColor write SetActiveTabTextColor default clNone;
    property ActiveTabColor: TColor read FActiveTabColor write SetActiveTabColor default clNone;
    property HoverTabColor: TColor read FHoverTabColor write SetHoverTabColor default FLUI_COLOR_ZINC_100;
    property TrackColor: TColor read FTrackColor write SetTrackColor default FLUI_COLOR_ZINC_100;
    property DividerColor: TColor read FDividerColor write SetDividerColor default FLUI_COLOR_ZINC_200;

    property ShowCloseButtons: Boolean read FShowCloseButtons write SetShowCloseButtons default False;
    property ShowAddButton: Boolean read FShowAddButton write SetShowAddButton default False;
    property Images: TCustomImageList read FImages write SetImages;
    property Motion: TFluiPageControlMotion read FMotion write SetMotion;

    property OnChanging: TFluiTabChangingEvent read FOnChanging write FOnChanging;
    property OnChange: TNotifyEvent read FOnChange write FOnChange;
    property OnTabClose: TFluiTabCloseEvent read FOnTabClose write FOnTabClose;
    property OnAddTabClick: TNotifyEvent read FOnAddTabClick write FOnAddTabClick;

    property Align;
    property Anchors;
    property Color default FLUI_COLOR_ZINC_50;
    property Constraints;
    property DoubleBuffered default True;
    property Enabled;
    property Font;
    property Padding;
    property ParentColor default False;
    property ParentDoubleBuffered default False;
    property ParentFont;
    property ParentShowHint;
    property PopupMenu;
    property ShowHint;
    property TabOrder;
    property TabStop default True;
    property Visible;

    property OnClick;
    property OnContextPopup;
    property OnDblClick;
    property OnEnter;
    property OnExit;
    property OnKeyDown;
    property OnKeyPress;
    property OnKeyUp;
    property OnMouseDown;
    property OnMouseEnter;
    property OnMouseLeave;
    property OnMouseMove;
    property OnMouseUp;
    property OnResize;
  end;

  procedure Register;

implementation

{ TFluiPageControlMotion }

constructor TFluiPageControlMotion.Create;
begin
  inherited Create;
  FEnabled := True;
  FTabTransition := ptSlideHorizontal;
  FTransitionDurationMs := 220;
  FBorderBeamOnActiveTab := False;
  FBorderBeamColorStart := FLUI_COLOR_BLUE_600;
  FBorderBeamColorEnd := TColor($00ED3A7C);
  FHoverTabGlow := True;
end;

procedure TFluiPageControlMotion.Assign(Source: TPersistent);
var
  LSrc: TFluiPageControlMotion;
begin
  if Source is TFluiPageControlMotion then
  begin
    LSrc := TFluiPageControlMotion(Source);
    FEnabled := LSrc.FEnabled;
    FTabTransition := LSrc.FTabTransition;
    FTransitionDurationMs := LSrc.FTransitionDurationMs;
    FBorderBeamOnActiveTab := LSrc.FBorderBeamOnActiveTab;
    FBorderBeamColorStart := LSrc.FBorderBeamColorStart;
    FBorderBeamColorEnd := LSrc.FBorderBeamColorEnd;
    FHoverTabGlow := LSrc.FHoverTabGlow;
    DoChanged;
  end
  else
    inherited Assign(Source);
end;

procedure TFluiPageControlMotion.DoChanged;
begin
  if Assigned(FOnChange) then
    FOnChange(Self);
end;

procedure TFluiPageControlMotion.SetEnabled(const Value: Boolean);
begin
  if FEnabled <> Value then
  begin
    FEnabled := Value;
    DoChanged;
  end;
end;

procedure TFluiPageControlMotion.SetTabTransition(const Value: TFluiPageTransition);
begin
  if FTabTransition <> Value then
  begin
    FTabTransition := Value;
    DoChanged;
  end;
end;

procedure TFluiPageControlMotion.SetTransitionDurationMs(const Value: Integer);
var
  LVal: Integer;
begin
  LVal := EnsureRange(Value, 60, 1200);
  if FTransitionDurationMs <> LVal then
  begin
    FTransitionDurationMs := LVal;
    DoChanged;
  end;
end;

procedure TFluiPageControlMotion.SetBorderBeamOnActiveTab(const Value: Boolean);
begin
  if FBorderBeamOnActiveTab <> Value then
  begin
    FBorderBeamOnActiveTab := Value;
    DoChanged;
  end;
end;

procedure TFluiPageControlMotion.SetBorderBeamColorStart(const Value: TColor);
begin
  if FBorderBeamColorStart <> Value then
  begin
    FBorderBeamColorStart := Value;
    DoChanged;
  end;
end;

procedure TFluiPageControlMotion.SetBorderBeamColorEnd(const Value: TColor);
begin
  if FBorderBeamColorEnd <> Value then
  begin
    FBorderBeamColorEnd := Value;
    DoChanged;
  end;
end;

procedure TFluiPageControlMotion.SetHoverTabGlow(const Value: Boolean);
begin
  if FHoverTabGlow <> Value then
  begin
    FHoverTabGlow := Value;
    DoChanged;
  end;
end;

{ TFluiTabSheet }

procedure Register;
begin
  RegisterComponents('FLUI', [TFluiPageControl, TFluiTabSheet]);
end;

constructor TFluiTabSheet.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  ControlStyle := ControlStyle + [csAcceptsControls, csNoDesignVisible] - [csOpaque];
  DoubleBuffered := True;
  Align := alClient;
  Color := clDefault;
  ParentColor := False;
  Visible := False;

  FTabVisible := True;
  FTabEnabled := True;
  FBadgeText := '';
  FBadgeColor := FLUI_COLOR_BLUE_600;
  FBadgeTextColor := clWhite;
  FClosable := True;
  FImageIndex := -1;
  FIcon := TPicture.Create;
  FIcon.OnChange := IconChanged;
end;

destructor TFluiTabSheet.Destroy;
begin
  if FPageControl <> nil then
  begin
    if FPageControl.FActivePage = Self then
      FPageControl.FActivePage := nil;
    FPageControl.RemovePageInternal(Self);
  end;
  FreeAndNil(FIcon);
  inherited Destroy;
end;

procedure TFluiTabSheet.ReadState(Reader: TReader);
begin
  inherited ReadState(Reader);
  if Reader.Parent is TFluiPageControl then
    PageControl := TFluiPageControl(Reader.Parent);
end;

procedure TFluiTabSheet.SetParent(AParent: TWinControl);
begin
  inherited SetParent(AParent);
  if AParent is TFluiPageControl then
  begin
    if FPageControl <> TFluiPageControl(AParent) then
    begin
      if FPageControl <> nil then
        FPageControl.RemovePageInternal(Self);
      TFluiPageControl(AParent).InsertPageInternal(Self);
    end;
  end
  else if FPageControl <> nil then
  begin
    FPageControl.RemovePageInternal(Self);
  end;
end;

procedure TFluiTabSheet.Notification(AComponent: TComponent; Operation: TOperation);
begin
  inherited Notification(AComponent, Operation);
  if (Operation = opRemove) and (AComponent = FPageControl) then
    FPageControl := nil;
end;

function TFluiTabSheet.GetPageIndex: Integer;
begin
  if FPageControl <> nil then
    Result := FPageControl.FPages.IndexOf(Self)
  else
    Result := -1;
end;

procedure TFluiTabSheet.SetPageControl(const Value: TFluiPageControl);
begin
  if FPageControl <> Value then
  begin
    if FPageControl <> nil then
      FPageControl.RemovePageInternal(Self);
    Parent := Value;
    if Value <> nil then
      Value.InsertPageInternal(Self);
  end;
end;

procedure TFluiTabSheet.SetPageIndex(const Value: Integer);
begin
  if FPageControl <> nil then
    FPageControl.MovePageInternal(Self, Value);
end;

procedure TFluiTabSheet.SetTabVisible(const Value: Boolean);
begin
  if FTabVisible <> Value then
  begin
    FTabVisible := Value;
    NotifyPageControl(True);
  end;
end;

procedure TFluiTabSheet.SetTabEnabled(const Value: Boolean);
begin
  if FTabEnabled <> Value then
  begin
    FTabEnabled := Value;
    NotifyPageControl(False);
  end;
end;

procedure TFluiTabSheet.SetBadgeText(const Value: string);
begin
  if FBadgeText <> Value then
  begin
    FBadgeText := Value;
    NotifyPageControl(True);
  end;
end;

procedure TFluiTabSheet.SetBadgeColor(const Value: TColor);
begin
  if FBadgeColor <> Value then
  begin
    FBadgeColor := Value;
    NotifyPageControl(False);
  end;
end;

procedure TFluiTabSheet.SetBadgeTextColor(const Value: TColor);
begin
  if FBadgeTextColor <> Value then
  begin
    FBadgeTextColor := Value;
    NotifyPageControl(False);
  end;
end;

procedure TFluiTabSheet.SetClosable(const Value: Boolean);
begin
  if FClosable <> Value then
  begin
    FClosable := Value;
    NotifyPageControl(True);
  end;
end;

procedure TFluiTabSheet.SetImageIndex(const Value: System.UITypes.TImageIndex);
begin
  if FImageIndex <> Value then
  begin
    FImageIndex := Value;
    NotifyPageControl(True);
  end;
end;

procedure TFluiTabSheet.SetIcon(const Value: TPicture);
begin
  FIcon.Assign(Value);
end;

procedure TFluiTabSheet.IconChanged(Sender: TObject);
begin
  NotifyPageControl(True);
end;

procedure TFluiTabSheet.NotifyPageControl(ARebuildLayout: Boolean);
begin
  if FPageControl <> nil then
    FPageControl.PagePropertiesChanged(Self, ARebuildLayout);
end;

procedure TFluiTabSheet.CMTextChanged(var Message: TMessage);
begin
  inherited;
  NotifyPageControl(True);
end;

procedure TFluiTabSheet.WMEraseBkgnd(var Message: TWMEraseBkgnd);
begin
  Message.Result := 1;
end;

procedure TFluiTabSheet.Paint;
var
  LBgColor: TColor;
  LRect: TRect;
begin
  LRect := ClientRect;
  if (Color = clDefault) and (FPageControl <> nil) then
    LBgColor := FPageControl.ContentColor
  else if Color = clDefault then
    LBgColor := clWhite
  else
    LBgColor := Color;

  Canvas.Brush.Style := bsSolid;
  Canvas.Brush.Color := LBgColor;
  Canvas.FillRect(LRect);

  if csDesigning in ComponentState then
  begin
    Canvas.Pen.Style := psDot;
    Canvas.Pen.Color := FLUI_COLOR_ZINC_200;
    Canvas.Brush.Style := bsClear;
    Canvas.Rectangle(LRect.Left, LRect.Top, LRect.Right, LRect.Bottom);
  end;
end;

{ TFluiPageControl }

constructor TFluiPageControl.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);

  FPages := TList<TFluiTabSheet>.Create;
  FActivePage := nil;

  FTabStyle := tsUnderline;
  FTabPosition := tpTop;
  FTabAlignment := taLeft;
  FTabHeight := 40;
  FTabWidth := 0;
  FTabSpacing := 4;
  FTabPaddingX := 14;

  FRounding := 10;
  FTabRounding := 8;
  FBorderColor := FLUI_COLOR_ZINC_200;
  FBorderWidth := 1;
  FShowContentBorder := True;
  FContentColor := clWhite;

  FIndicatorHeight := 3;
  FIndicatorColor := FLUI_COLOR_BLUE_600;
  FAnimateIndicator := True;

  FTabTextColor := FLUI_COLOR_ZINC_500;
  FActiveTabTextColor := clNone;
  FActiveTabColor := clNone;
  FHoverTabColor := FLUI_COLOR_ZINC_100;
  FTrackColor := FLUI_COLOR_ZINC_100;
  FDividerColor := FLUI_COLOR_ZINC_200;

  FShowCloseButtons := False;
  FShowAddButton := False;

  FImages := nil;
  FImageChangeLink := TChangeLink.Create;
  FImageChangeLink.OnChange := ImageListChange;

  FOverflowing := False;
  FScrollOffset := 0;
  FMaxScrollOffset := 0;
  FComputedStripWidth := 170;
  FLayoutDirty := True;

  FHoveredTabIndex := -1;
  FHoveredCloseIndex := -1;
  FHoveredAddBtn := False;
  FHoveredScrollPrev := False;
  FHoveredScrollNext := False;

  FIndicatorInitialized := False;
  FIndicatorAnimating := False;
  FAnimTimer := nil;

  FMotion := TFluiPageControlMotion.Create;
  FMotion.OnChange := MotionChanged;
  FTransActive := False;
  FTransPage := nil;
  FTransStartTick := 0;
  FTransDir := 1;
  FBeamPhase := 0.0;

  ControlStyle := ControlStyle + [csAcceptsControls] - [csOpaque];
  DoubleBuffered := True;
  ParentDoubleBuffered := False;
  ParentColor := False;
  TabStop := True;
  Color := FLUI_COLOR_ZINC_50;
  Font.Name := 'Google Sans';
  Font.Size := 9;
  Font.Color := FLUI_COLOR_ZINC_900;
  Width := 480;
  Height := 300;
end;

destructor TFluiPageControl.Destroy;
var
  I: Integer;
begin
  if Assigned(FAnimTimer) then
  begin
    FAnimTimer.Enabled := False;
    FreeAndNil(FAnimTimer);
  end;

  FinishPageTransition;
  FreeAndNil(FMotion);

  if FImages <> nil then
  begin
    FImages.UnRegisterChanges(FImageChangeLink);
    FImages := nil;
  end;
  FreeAndNil(FImageChangeLink);

  for I := FPages.Count - 1 downto 0 do
    FPages[I].FPageControl := nil;
  FreeAndNil(FPages);

  inherited Destroy;
end;

procedure TFluiPageControl.Loaded;
begin
  inherited Loaded;
  if (FActivePage = nil) and (FPages.Count > 0) then
    FActivePage := FindNextPage(nil, True, True);
  UpdateLayout(False);
  UpdateActivePageVisibility;
  Realign;
  UpdateMotionTimer;
  Invalidate;
end;

function TFluiPageControl.GetPageCount: Integer;
begin
  Result := FPages.Count;
end;

function TFluiPageControl.GetPages(Index: Integer): TFluiTabSheet;
begin
  Result := FPages[Index];
end;

function TFluiPageControl.GetActivePageIndex: Integer;
begin
  if FActivePage <> nil then
    Result := FPages.IndexOf(FActivePage)
  else
    Result := -1;
end;

procedure TFluiPageControl.SetActivePage(const Value: TFluiTabSheet);
var
  LChanged: Boolean;
  LOldIndex, LNewIndex, LDir: Integer;
begin
  if Value = FActivePage then
    Exit;

  if (Value <> nil) and (FPages.IndexOf(Value) < 0) then
    Exit;

  LOldIndex := GetActivePageIndex;
  LNewIndex := FPages.IndexOf(Value);
  LChanged := FActivePage <> Value;
  FinishPageTransition;
  FActivePage := Value;

  if LChanged then
  begin
    UpdateActivePageVisibility;
    EnsureActiveTabVisible;
    UpdateLayout(True);

    if (LOldIndex >= 0) and (LNewIndex >= 0) and (Value <> nil) and
       FMotion.Enabled and (FMotion.TabTransition <> ptNone) and
       (not (csDesigning in ComponentState)) and HandleAllocated and Visible then
    begin
      if LNewIndex >= LOldIndex then
        LDir := 1
      else
        LDir := -1;
      StartPageTransition(Value, LDir);
    end;

    UpdateMotionTimer;
    Invalidate;
  end;
end;

procedure TFluiPageControl.SetActivePageIndex(const Value: Integer);
begin
  if (Value >= 0) and (Value < FPages.Count) then
    ActivePage := FPages[Value]
  else
    ActivePage := nil;
end;

procedure TFluiPageControl.SetTabStyle(const Value: TFluiTabStyle);
begin
  if FTabStyle <> Value then
  begin
    FTabStyle := Value;
    FIndicatorInitialized := False;
    UpdateLayout(False);
    Realign;
    Invalidate;
  end;
end;

procedure TFluiPageControl.SetTabPosition(const Value: TFluiTabPosition);
begin
  if FTabPosition <> Value then
  begin
    FTabPosition := Value;
    FScrollOffset := 0;
    FIndicatorInitialized := False;
    UpdateLayout(False);
    Realign;
    Invalidate;
  end;
end;

procedure TFluiPageControl.SetTabAlignment(const Value: TFluiTabAlignment);
begin
  if FTabAlignment <> Value then
  begin
    FTabAlignment := Value;
    FScrollOffset := 0;
    UpdateLayout(False);
    Invalidate;
  end;
end;

procedure TFluiPageControl.SetTabHeight(const Value: Integer);
var
  LVal: Integer;
begin
  LVal := Max(24, Value);
  if FTabHeight <> LVal then
  begin
    FTabHeight := LVal;
    UpdateLayout(False);
    Realign;
    Invalidate;
  end;
end;

procedure TFluiPageControl.SetTabWidth(const Value: Integer);
var
  LVal: Integer;
begin
  LVal := Max(0, Value);
  if FTabWidth <> LVal then
  begin
    FTabWidth := LVal;
    UpdateLayout(False);
    Realign;
    Invalidate;
  end;
end;

procedure TFluiPageControl.SetTabSpacing(const Value: Integer);
var
  LVal: Integer;
begin
  LVal := Max(0, Value);
  if FTabSpacing <> LVal then
  begin
    FTabSpacing := LVal;
    UpdateLayout(False);
    Invalidate;
  end;
end;

procedure TFluiPageControl.SetTabPaddingX(const Value: Integer);
var
  LVal: Integer;
begin
  LVal := Max(4, Value);
  if FTabPaddingX <> LVal then
  begin
    FTabPaddingX := LVal;
    UpdateLayout(False);
    Invalidate;
  end;
end;

procedure TFluiPageControl.SetRounding(const Value: Integer);
var
  LVal: Integer;
begin
  LVal := Max(0, Value);
  if FRounding <> LVal then
  begin
    FRounding := LVal;
    Realign;
    Invalidate;
  end;
end;

procedure TFluiPageControl.SetTabRounding(const Value: Integer);
var
  LVal: Integer;
begin
  LVal := Max(0, Value);
  if FTabRounding <> LVal then
  begin
    FTabRounding := LVal;
    Invalidate;
  end;
end;

procedure TFluiPageControl.SetBorderColor(const Value: TColor);
begin
  if FBorderColor <> Value then
  begin
    FBorderColor := Value;
    Invalidate;
  end;
end;

procedure TFluiPageControl.SetBorderWidth(const Value: Integer);
var
  LVal: Integer;
begin
  LVal := Max(0, Value);
  if FBorderWidth <> LVal then
  begin
    FBorderWidth := LVal;
    Realign;
    Invalidate;
  end;
end;

procedure TFluiPageControl.SetShowContentBorder(const Value: Boolean);
begin
  if FShowContentBorder <> Value then
  begin
    FShowContentBorder := Value;
    Realign;
    Invalidate;
  end;
end;

procedure TFluiPageControl.SetContentColor(const Value: TColor);
var
  I: Integer;
begin
  if FContentColor <> Value then
  begin
    FContentColor := Value;
    for I := 0 to FPages.Count - 1 do
      FPages[I].Invalidate;
    Invalidate;
  end;
end;

procedure TFluiPageControl.SetIndicatorHeight(const Value: Integer);
var
  LVal: Integer;
begin
  LVal := Max(1, Value);
  if FIndicatorHeight <> LVal then
  begin
    FIndicatorHeight := LVal;
    UpdateLayout(False);
    Invalidate;
  end;
end;

procedure TFluiPageControl.SetIndicatorColor(const Value: TColor);
begin
  if FIndicatorColor <> Value then
  begin
    FIndicatorColor := Value;
    Invalidate;
  end;
end;

procedure TFluiPageControl.SetAnimateIndicator(const Value: Boolean);
begin
  if FAnimateIndicator <> Value then
  begin
    FAnimateIndicator := Value;
    if not FAnimateIndicator then
    begin
      FIndicatorAnimating := False;
      UpdateMotionTimer;
      FIndicatorCurrent := FIndicatorTarget;
      Invalidate;
    end;
  end;
end;

procedure TFluiPageControl.SetTabTextColor(const Value: TColor);
begin
  if FTabTextColor <> Value then
  begin
    FTabTextColor := Value;
    Invalidate;
  end;
end;

procedure TFluiPageControl.SetActiveTabTextColor(const Value: TColor);
begin
  if FActiveTabTextColor <> Value then
  begin
    FActiveTabTextColor := Value;
    Invalidate;
  end;
end;

procedure TFluiPageControl.SetActiveTabColor(const Value: TColor);
begin
  if FActiveTabColor <> Value then
  begin
    FActiveTabColor := Value;
    Invalidate;
  end;
end;

procedure TFluiPageControl.SetHoverTabColor(const Value: TColor);
begin
  if FHoverTabColor <> Value then
  begin
    FHoverTabColor := Value;
    Invalidate;
  end;
end;

procedure TFluiPageControl.SetTrackColor(const Value: TColor);
begin
  if FTrackColor <> Value then
  begin
    FTrackColor := Value;
    Invalidate;
  end;
end;

procedure TFluiPageControl.SetDividerColor(const Value: TColor);
begin
  if FDividerColor <> Value then
  begin
    FDividerColor := Value;
    Invalidate;
  end;
end;

procedure TFluiPageControl.SetShowCloseButtons(const Value: Boolean);
begin
  if FShowCloseButtons <> Value then
  begin
    FShowCloseButtons := Value;
    UpdateLayout(False);
    Invalidate;
  end;
end;

procedure TFluiPageControl.SetShowAddButton(const Value: Boolean);
begin
  if FShowAddButton <> Value then
  begin
    FShowAddButton := Value;
    UpdateLayout(False);
    Invalidate;
  end;
end;

procedure TFluiPageControl.SetImages(const Value: TCustomImageList);
begin
  if FImages <> Value then
  begin
    if FImages <> nil then
    begin
      FImages.UnRegisterChanges(FImageChangeLink);
      FImages.RemoveFreeNotification(Self);
    end;
    FImages := Value;
    if FImages <> nil then
    begin
      FImages.RegisterChanges(FImageChangeLink);
      FImages.FreeNotification(Self);
    end;
    UpdateLayout(False);
    Invalidate;
  end;
end;

procedure TFluiPageControl.ImageListChange(Sender: TObject);
begin
  UpdateLayout(False);
  Invalidate;
end;

procedure TFluiPageControl.SetMotion(const Value: TFluiPageControlMotion);
begin
  FMotion.Assign(Value);
end;

procedure TFluiPageControl.MotionChanged(Sender: TObject);
begin
  if not FMotion.Enabled then
    FinishPageTransition;
  UpdateMotionTimer;
  Invalidate;
end;

procedure TFluiPageControl.EnsureAnimTimer;
begin
  if (FAnimTimer = nil) and (not (csDesigning in ComponentState)) then
  begin
    FAnimTimer := TTimer.Create(Self);
    FAnimTimer.Interval := 16;
    FAnimTimer.Enabled := False;
    FAnimTimer.OnTimer := AnimTimerTick;
  end;
end;

procedure TFluiPageControl.UpdateMotionTimer;
var
  LNeedsBeam: Boolean;
  LNeedsTimer: Boolean;
begin
  if csDesigning in ComponentState then
  begin
    if Assigned(FAnimTimer) then
      FAnimTimer.Enabled := False;
    Exit;
  end;

  LNeedsBeam := Assigned(FMotion) and FMotion.Enabled and FMotion.BorderBeamOnActiveTab and
    Visible and HandleAllocated and (FActivePage <> nil);
  LNeedsTimer := FIndicatorAnimating or FTransActive or LNeedsBeam;

  if LNeedsTimer then
  begin
    EnsureAnimTimer;
    if Assigned(FAnimTimer) and (not FAnimTimer.Enabled) then
      FAnimTimer.Enabled := True;
  end
  else if Assigned(FAnimTimer) and FAnimTimer.Enabled then
    FAnimTimer.Enabled := False;
end;

procedure TFluiPageControl.StartPageTransition(APage: TFluiTabSheet; ADirection: Integer);
begin
  if (APage = nil) or (csDesigning in ComponentState) or (not FMotion.Enabled) or
     (FMotion.TabTransition = ptNone) then
    Exit;

  FTransPage := APage;
  FTransDir := ADirection;
  FTransStartTick := GetTickCount;
  FTransActive := True;
  FTransPage.Align := alNone;
  ApplyPageTransitionStep(0.0);
  UpdateMotionTimer;
end;

procedure TFluiPageControl.FinishPageTransition;
begin
  if FTransActive then
  begin
    FTransActive := False;
    if Assigned(FTransPage) and (FPages.IndexOf(FTransPage) >= 0) then
    begin
      FTransPage.Align := alClient;
      Realign;
    end;
    FTransPage := nil;
  end;
end;

procedure TFluiPageControl.ApplyPageTransitionStep(AProgress: Single);
var
  LTarget: TRect;
  LEased, LInv: Single;
  LOffsetX, LOffsetY, LInsetX, LInsetY: Integer;
begin
  if (not FTransActive) or (FTransPage = nil) then
    Exit;

  LTarget := ClientRect;
  AdjustClientRect(LTarget);
  LInv := 1.0 - EnsureRange(AProgress, 0.0, 1.0);
  LEased := 1.0 - (LInv * LInv * LInv); // EaseOutCubic

  case FMotion.TabTransition of
    ptSlideHorizontal:
      begin
        LOffsetX := Round(FTransDir * Min(52, Max(18, LTarget.Width div 5)) * (1.0 - LEased));
        FTransPage.SetBounds(LTarget.Left + LOffsetX, LTarget.Top,
          LTarget.Width, LTarget.Height);
      end;
    ptSlideVertical:
      begin
        LOffsetY := Round(FTransDir * Min(36, Max(14, LTarget.Height div 6)) * (1.0 - LEased));
        FTransPage.SetBounds(LTarget.Left, LTarget.Top + LOffsetY,
          LTarget.Width, LTarget.Height);
      end;
    ptPopReveal:
      begin
        LInsetX := Round(12.0 * (1.0 - LEased));
        LInsetY := Round(10.0 * (1.0 - LEased));
        FTransPage.SetBounds(
          LTarget.Left + LInsetX,
          LTarget.Top + LInsetY,
          Max(1, LTarget.Width - LInsetX * 2),
          Max(1, LTarget.Height - LInsetY * 2)
        );
      end;
  end;
end;

procedure TFluiPageControl.AnimTimerTick(Sender: TObject);
const
  LERP_FACTOR: Single = 0.28;
var
  LElapsed: Cardinal;
  LT: Single;
  LNeedsPaint: Boolean;
begin
  if csDesigning in ComponentState then
  begin
    if Assigned(FAnimTimer) then
      FAnimTimer.Enabled := False;
    Exit;
  end;

  LNeedsPaint := False;

  if FIndicatorAnimating then
  begin
    if (not FAnimateIndicator) or (not FMotion.Enabled) then
    begin
      FIndicatorCurrent := FIndicatorTarget;
      FIndicatorAnimating := False;
      LNeedsPaint := True;
    end
    else
    begin
      FIndicatorCurrent.X := FIndicatorCurrent.X + (FIndicatorTarget.X - FIndicatorCurrent.X) * LERP_FACTOR;
      FIndicatorCurrent.Y := FIndicatorCurrent.Y + (FIndicatorTarget.Y - FIndicatorCurrent.Y) * LERP_FACTOR;
      FIndicatorCurrent.Width := FIndicatorCurrent.Width + (FIndicatorTarget.Width - FIndicatorCurrent.Width) * LERP_FACTOR;
      FIndicatorCurrent.Height := FIndicatorCurrent.Height + (FIndicatorTarget.Height - FIndicatorCurrent.Height) * LERP_FACTOR;

      if (Abs(FIndicatorTarget.X - FIndicatorCurrent.X) < 0.5) and
         (Abs(FIndicatorTarget.Y - FIndicatorCurrent.Y) < 0.5) and
         (Abs(FIndicatorTarget.Width - FIndicatorCurrent.Width) < 0.5) and
         (Abs(FIndicatorTarget.Height - FIndicatorCurrent.Height) < 0.5) then
      begin
        FIndicatorCurrent := FIndicatorTarget;
        FIndicatorAnimating := False;
      end;
      LNeedsPaint := True;
    end;
  end;

  if FTransActive then
  begin
    LElapsed := GetTickCount - FTransStartTick;
    LT := Min(1.0, LElapsed / Max(60, FMotion.TransitionDurationMs));
    if LT >= 1.0 then
      FinishPageTransition
    else
      ApplyPageTransitionStep(LT);
  end;

  if FMotion.Enabled and FMotion.BorderBeamOnActiveTab and Visible and HandleAllocated and (FActivePage <> nil) then
  begin
    FBeamPhase := FBeamPhase + 0.0085;
    if FBeamPhase >= 1.0 then
      FBeamPhase := FBeamPhase - 1.0;
    LNeedsPaint := True;
  end;

  if LNeedsPaint then
    Invalidate;

  UpdateMotionTimer;
end;

procedure TFluiPageControl.InsertPageInternal(APage: TFluiTabSheet);
begin
  if FPages.IndexOf(APage) < 0 then
  begin
    FPages.Add(APage);
    APage.FPageControl := Self;
    APage.FreeNotification(Self);
    APage.Align := alClient;
    if (FActivePage = nil) and APage.TabVisible then
      FActivePage := APage;
    UpdateActivePageVisibility;
    UpdateLayout(False);
    Realign;
    Invalidate;
  end;
end;

procedure TFluiPageControl.RemovePageInternal(APage: TFluiTabSheet);
var
  LNextPage: TFluiTabSheet;
  LIdx: Integer;
begin
  if FTransPage = APage then
    FinishPageTransition;
  LIdx := FPages.IndexOf(APage);
  if LIdx < 0 then
    Exit;

  if FActivePage = APage then
  begin
    LNextPage := FindNextPage(APage, True, True);
    if LNextPage = APage then
      LNextPage := nil;
    FPages.Delete(LIdx);
    APage.FPageControl := nil;
    FActivePage := LNextPage;
  end
  else
  begin
    FPages.Delete(LIdx);
    APage.FPageControl := nil;
  end;

  FHoveredTabIndex := -1;
  FHoveredCloseIndex := -1;
  if not (csDestroying in ComponentState) then
  begin
    UpdateActivePageVisibility;
    UpdateLayout(False);
    Realign;
    Invalidate;
  end;
end;

procedure TFluiPageControl.MovePageInternal(APage: TFluiTabSheet; ANewIndex: Integer);
var
  LOldIndex: Integer;
  LClamped: Integer;
begin
  LOldIndex := FPages.IndexOf(APage);
  if LOldIndex < 0 then
    Exit;

  LClamped := Max(0, Min(FPages.Count - 1, ANewIndex));
  if LOldIndex <> LClamped then
  begin
    FPages.Move(LOldIndex, LClamped);
    UpdateLayout(False);
    Invalidate;
  end;
end;

procedure TFluiPageControl.PagePropertiesChanged(APage: TFluiTabSheet; ARebuildLayout: Boolean);
var
  LNextPage: TFluiTabSheet;
begin
  if (APage = FActivePage) and (not APage.TabVisible) then
  begin
    LNextPage := FindNextPage(APage, True, True);
    if LNextPage = APage then
      LNextPage := nil;
    FActivePage := LNextPage;
    UpdateActivePageVisibility;
  end
  else if (FActivePage = nil) and APage.TabVisible then
  begin
    FActivePage := APage;
    UpdateActivePageVisibility;
  end;

  if ARebuildLayout then
  begin
    UpdateLayout(False);
    if IsVertical and (FTabWidth = 0) then
      Realign;
  end;
  Invalidate;
end;

function TFluiPageControl.AddPage(const ACaption: string): TFluiTabSheet;
begin
  Result := TFluiTabSheet.Create(Owner);
  if ACaption <> '' then
    Result.Caption := ACaption
  else
    Result.Caption := Format('Aba %d', [FPages.Count + 1]);
  Result.PageControl := Self;
end;

procedure TFluiPageControl.RemovePage(AIndex: Integer);
var
  LPage: TFluiTabSheet;
begin
  if (AIndex >= 0) and (AIndex < FPages.Count) then
  begin
    LPage := FPages[AIndex];
    RemovePage(LPage);
  end;
end;

procedure TFluiPageControl.RemovePage(APage: TFluiTabSheet);
begin
  if (APage <> nil) and (FPages.IndexOf(APage) >= 0) then
  begin
    RemovePageInternal(APage);
    APage.Free;
  end;
end;

function TFluiPageControl.FindNextPage(CurPage: TFluiTabSheet;
  GoForward, CheckTabVisible: Boolean): TFluiTabSheet;
var
  I, LStartIndex, LIdx: Integer;
  LCandidate: TFluiTabSheet;
begin
  Result := nil;
  if FPages.Count = 0 then
    Exit;

  LStartIndex := FPages.IndexOf(CurPage);
  if LStartIndex < 0 then
  begin
    if GoForward then
      LStartIndex := FPages.Count - 1
    else
      LStartIndex := 0;
  end;

  for I := 1 to FPages.Count do
  begin
    if GoForward then
      LIdx := (LStartIndex + I) mod FPages.Count
    else
      LIdx := (LStartIndex - I + FPages.Count) mod FPages.Count;

    LCandidate := FPages[LIdx];
    if (not CheckTabVisible) or LCandidate.TabVisible then
    begin
      Result := LCandidate;
      Exit;
    end;
  end;
end;

procedure TFluiPageControl.SelectNextPage(GoForward: Boolean; CheckTabVisible: Boolean);
var
  LNextPage: TFluiTabSheet;
begin
  LNextPage := FindNextPage(FActivePage, GoForward, CheckTabVisible);
  if (LNextPage <> nil) and (LNextPage <> FActivePage) and LNextPage.TabEnabled then
    TrySetActivePage(LNextPage);
end;

function TFluiPageControl.TabIndexAtPos(X, Y: Integer): Integer;
var
  I: Integer;
  LPt: TPoint;
begin
  Result := -1;
  LPt := Point(X, Y);
  if not PtInRect(FScrollViewportRect, LPt) then
    Exit;

  for I := 0 to Length(FLayoutItems) - 1 do
  begin
    if PtInRect(FLayoutItems[I].TabRect, LPt) then
    begin
      Result := FLayoutItems[I].PageIndex;
      Exit;
    end;
  end;
end;

function TFluiPageControl.HitTestCloseButton(X, Y: Integer): Integer;
var
  I: Integer;
  LPt: TPoint;
begin
  Result := -1;
  LPt := Point(X, Y);
  if not PtInRect(FScrollViewportRect, LPt) then
    Exit;

  for I := 0 to Length(FLayoutItems) - 1 do
  begin
    if FLayoutItems[I].HasClose and PtInRect(FLayoutItems[I].CloseRect, LPt) then
    begin
      Result := FLayoutItems[I].PageIndex;
      Exit;
    end;
  end;
end;

function TFluiPageControl.IsVertical: Boolean;
begin
  Result := FTabPosition in [tpLeft, tpRight];
end;

function TFluiPageControl.GetContentGap: Integer;
begin
  case FTabStyle of
    tsUnderline, tsCard, tsFolder:
      Result := 0;
    tsSidebar:
      Result := 0;
  else
    Result := 8;
  end;
end;

function TFluiPageControl.GetTabBarThickness: Integer;
begin
  if IsVertical then
  begin
    if FTabWidth > 0 then
      Result := FTabWidth
    else
      Result := FComputedStripWidth;
  end
  else
  begin
    if FTabStyle = tsSegmented then
      Result := FTabHeight + 8
    else if FTabStyle = tsFolder then
      Result := FTabHeight + 6
    else
      Result := FTabHeight;
  end;
end;

function TFluiPageControl.HasPageIcon(APage: TFluiTabSheet; out AIconW, AIconH: Integer): Boolean;
begin
  AIconW := 0;
  AIconH := 0;
  if Assigned(APage.Icon) and Assigned(APage.Icon.Graphic) and (not APage.Icon.Graphic.Empty) then
  begin
    AIconW := 16;
    AIconH := 16;
    Result := True;
    Exit;
  end;
  if Assigned(FImages) and (APage.ImageIndex >= 0) and (APage.ImageIndex < FImages.Count) then
  begin
    AIconW := Min(FImages.Width, 20);
    AIconH := Min(FImages.Height, 20);
    Result := True;
    Exit;
  end;
  Result := False;
end;

function TFluiPageControl.MeasureTextWidth(const AText: string; ABold: Boolean; ASizeDelta: Integer): Integer;
var
  LBmp: TBitmap;
begin
  if AText = '' then
  begin
    Result := 0;
    Exit;
  end;

  LBmp := TBitmap.Create;
  try
    LBmp.Canvas.Font.Assign(Font);
    LBmp.Canvas.Font.Size := Max(7, Font.Size + ASizeDelta);
    if ABold then
      LBmp.Canvas.Font.Style := LBmp.Canvas.Font.Style + [fsBold]
    else
      LBmp.Canvas.Font.Style := LBmp.Canvas.Font.Style - [fsBold];
    Result := LBmp.Canvas.TextWidth(AText) + 4;
  finally
    LBmp.Free;
  end;
end;

function TFluiPageControl.MeasureTabNaturalWidth(APage: TFluiTabSheet): Integer;
var
  LIconW, LIconH: Integer;
  LTextW, LBadgeW, LCloseW, LExtra: Integer;
begin
  LTextW := MeasureTextWidth(APage.Caption, True);
  if HasPageIcon(APage, LIconW, LIconH) then
    Inc(LIconW, 6)
  else
    LIconW := 0;

  if APage.BadgeText <> '' then
    LBadgeW := Max(20, MeasureTextWidth(APage.BadgeText, True, -2) + 12) + 8
  else
    LBadgeW := 0;

  if FShowCloseButtons and APage.Closable then
    LCloseW := 16 + 8
  else
    LCloseW := 0;

  if FTabStyle = tsFolder then
    LExtra := 12
  else
    LExtra := 0;

  Result := Max(48, FTabPaddingX * 2 + LIconW + LTextW + LBadgeW + LCloseW + LExtra);
end;

procedure TFluiPageControl.UpdateLayout(AAllowAnimate: Boolean);
var
  I, LVisCount, LIdx: Integer;
  LStripThick, LGap: Integer;
  LTrackPad, LBtnSize, LAddReserve, LScrollReserve: Integer;
  LTotalExtent, LStripLength, LAvail, LPos, LItemExtent, LMaxNaturalW: Integer;
  LPage: TFluiTabSheet;
  LTabR: TRect;
  LIconW, LIconH, LTextW, LBadgeW, LCloseW, LContentTotal, LCurX: Integer;
  LActiveLayoutIdx: Integer;
  LTargetInd: TGPRectF;
  LShoulderInset: Integer;
begin
  if FPages = nil then
    Exit;

  LVisCount := 0;
  LMaxNaturalW := 148;
  for I := 0 to FPages.Count - 1 do
  begin
    if FPages[I].TabVisible then
    begin
      Inc(LVisCount);
      if IsVertical and (FTabWidth = 0) then
        LMaxNaturalW := Max(LMaxNaturalW, MeasureTabNaturalWidth(FPages[I]) + 16);
    end;
  end;

  if IsVertical then
  begin
    if FTabWidth > 0 then
      FComputedStripWidth := FTabWidth
    else
      FComputedStripWidth := Min(260, Max(148, LMaxNaturalW));
  end;

  LStripThick := GetTabBarThickness;
  LGap := GetContentGap;

  case FTabPosition of
    tpTop:
      begin
        FTabBarRect := Rect(0, 0, Width, Min(Height, LStripThick));
        FContentRect := Rect(0, Min(Height, LStripThick + LGap), Width, Height);
      end;
    tpBottom:
      begin
        FContentRect := Rect(0, 0, Width, Max(0, Height - LStripThick - LGap));
        FTabBarRect := Rect(0, Max(0, Height - LStripThick), Width, Height);
      end;
    tpLeft:
      begin
        FTabBarRect := Rect(0, 0, Min(Width, LStripThick), Height);
        FContentRect := Rect(Min(Width, LStripThick + LGap), 0, Width, Height);
      end;
    tpRight:
      begin
        FContentRect := Rect(0, 0, Max(0, Width - LStripThick - LGap), Height);
        FTabBarRect := Rect(Max(0, Width - LStripThick), 0, Width, Height);
      end;
  end;

  SetLength(FLayoutItems, LVisCount);
  LIdx := 0;
  LTotalExtent := 0;
  for I := 0 to FPages.Count - 1 do
  begin
    LPage := FPages[I];
    if not LPage.TabVisible then
      Continue;

    FLayoutItems[LIdx].Page := LPage;
    FLayoutItems[LIdx].PageIndex := I;
    FLayoutItems[LIdx].HasClose := FShowCloseButtons and LPage.Closable;
    FLayoutItems[LIdx].HasIcon := HasPageIcon(LPage, LIconW, LIconH);

    if IsVertical then
      LItemExtent := FTabHeight
    else if FTabWidth > 0 then
      LItemExtent := FTabWidth
    else
      LItemExtent := MeasureTabNaturalWidth(LPage);

    FLayoutItems[LIdx].NaturalExtent := LItemExtent;
    Inc(LTotalExtent, LItemExtent);
    if LIdx > 0 then
      Inc(LTotalExtent, FTabSpacing);
    Inc(LIdx);
  end;

  if FTabStyle = tsSegmented then
    LTrackPad := 4
  else if FTabStyle = tsFolder then
    LTrackPad := 10
  else if FTabStyle = tsSidebar then
    LTrackPad := 6
  else
    LTrackPad := 2;

  LBtnSize := 26;
  if FShowAddButton then
    LAddReserve := LBtnSize + 6
  else
    LAddReserve := 0;

  if IsVertical then
    LStripLength := FTabBarRect.Bottom - FTabBarRect.Top
  else
    LStripLength := FTabBarRect.Right - FTabBarRect.Left;

  LAvail := Max(0, LStripLength - LTrackPad * 2 - LAddReserve);

  if (FTabAlignment <> taFullWidth) and (LVisCount > 0) and (LTotalExtent > LAvail) then
  begin
    FOverflowing := True;
    LScrollReserve := LBtnSize + 4;
    if IsVertical then
    begin
      FScrollPrevRect := Rect(
        FTabBarRect.Left + ((FTabBarRect.Right - FTabBarRect.Left) - LBtnSize) div 2,
        FTabBarRect.Top + LTrackPad,
        FTabBarRect.Left + ((FTabBarRect.Right - FTabBarRect.Left) + LBtnSize) div 2,
        FTabBarRect.Top + LTrackPad + LBtnSize
      );
      if FShowAddButton then
      begin
        FAddButtonRect := Rect(
          FScrollPrevRect.Left,
          FTabBarRect.Bottom - LTrackPad - LBtnSize,
          FScrollPrevRect.Right,
          FTabBarRect.Bottom - LTrackPad
        );
        FScrollNextRect := Rect(
          FScrollPrevRect.Left,
          FAddButtonRect.Top - 4 - LBtnSize,
          FScrollPrevRect.Right,
          FAddButtonRect.Top - 4
        );
      end
      else
      begin
        FAddButtonRect := Rect(0, 0, 0, 0);
        FScrollNextRect := Rect(
          FScrollPrevRect.Left,
          FTabBarRect.Bottom - LTrackPad - LBtnSize,
          FScrollPrevRect.Right,
          FTabBarRect.Bottom - LTrackPad
        );
      end;
      FScrollViewportRect := Rect(
        FTabBarRect.Left,
        FScrollPrevRect.Bottom + 4,
        FTabBarRect.Right,
        FScrollNextRect.Top - 4
      );
      FMaxScrollOffset := Max(0, LTotalExtent - (FScrollViewportRect.Bottom - FScrollViewportRect.Top));
    end
    else
    begin
      FScrollPrevRect := Rect(
        FTabBarRect.Left + LTrackPad,
        FTabBarRect.Top + ((FTabBarRect.Bottom - FTabBarRect.Top) - LBtnSize) div 2,
        FTabBarRect.Left + LTrackPad + LBtnSize,
        FTabBarRect.Top + ((FTabBarRect.Bottom - FTabBarRect.Top) + LBtnSize) div 2
      );
      if FShowAddButton then
      begin
        FAddButtonRect := Rect(
          FTabBarRect.Right - LTrackPad - LBtnSize,
          FScrollPrevRect.Top,
          FTabBarRect.Right - LTrackPad,
          FScrollPrevRect.Bottom
        );
        FScrollNextRect := Rect(
          FAddButtonRect.Left - 4 - LBtnSize,
          FScrollPrevRect.Top,
          FAddButtonRect.Left - 4,
          FScrollPrevRect.Bottom
        );
      end
      else
      begin
        FAddButtonRect := Rect(0, 0, 0, 0);
        FScrollNextRect := Rect(
          FTabBarRect.Right - LTrackPad - LBtnSize,
          FScrollPrevRect.Top,
          FTabBarRect.Right - LTrackPad,
          FScrollPrevRect.Bottom
        );
      end;
      FScrollViewportRect := Rect(
        FScrollPrevRect.Right + 4,
        FTabBarRect.Top,
        FScrollNextRect.Left - 4,
        FTabBarRect.Bottom
      );
      FMaxScrollOffset := Max(0, LTotalExtent - (FScrollViewportRect.Right - FScrollViewportRect.Left));
    end;
    FScrollOffset := Max(0, Min(FMaxScrollOffset, FScrollOffset));
    LPos := LTrackPad + LScrollReserve;
  end
  else
  begin
    FOverflowing := False;
    FScrollOffset := 0;
    FMaxScrollOffset := 0;
    FScrollPrevRect := Rect(0, 0, 0, 0);
    FScrollNextRect := Rect(0, 0, 0, 0);
    FScrollViewportRect := FTabBarRect;

    case FTabAlignment of
      taLeft:
        LPos := LTrackPad;
      taCenter:
        LPos := LTrackPad + Max(0, (LAvail - LTotalExtent) div 2);
      taRight:
        LPos := LTrackPad + Max(0, LAvail - LTotalExtent);
      taFullWidth:
        LPos := LTrackPad;
    else
      LPos := LTrackPad;
    end;
  end;

  // Build each tab rect
  for I := 0 to LVisCount - 1 do
  begin
    if (FTabAlignment = taFullWidth) and (LVisCount > 0) then
      LItemExtent := Max(28, (LAvail - (LVisCount - 1) * FTabSpacing) div LVisCount)
    else
      LItemExtent := FLayoutItems[I].NaturalExtent;

    if IsVertical then
    begin
      if FTabStyle = tsSegmented then
        LTabR := Rect(FTabBarRect.Left + LTrackPad, FTabBarRect.Top + LPos,
          FTabBarRect.Right - LTrackPad, FTabBarRect.Top + LPos + LItemExtent)
      else if FTabStyle = tsFolder then
      begin
        LShoulderInset := 6;
        if FTabPosition = tpLeft then
          LTabR := Rect(FTabBarRect.Left + LShoulderInset, FTabBarRect.Top + LPos,
            FTabBarRect.Right, FTabBarRect.Top + LPos + LItemExtent)
        else
          LTabR := Rect(FTabBarRect.Left, FTabBarRect.Top + LPos,
            FTabBarRect.Right - LShoulderInset, FTabBarRect.Top + LPos + LItemExtent);
      end
      else if FTabStyle = tsSidebar then
        LTabR := Rect(FTabBarRect.Left + 6, FTabBarRect.Top + LPos,
          FTabBarRect.Right - 6, FTabBarRect.Top + LPos + LItemExtent)
      else
        LTabR := Rect(FTabBarRect.Left + 2, FTabBarRect.Top + LPos,
          FTabBarRect.Right - 2, FTabBarRect.Top + LPos + LItemExtent);

      FLayoutItems[I].BaseRect := LTabR;
      OffsetRect(LTabR, 0, -FScrollOffset);
      FLayoutItems[I].TabRect := LTabR;
    end
    else
    begin
      if FTabStyle = tsSegmented then
        LTabR := Rect(FTabBarRect.Left + LPos, FTabBarRect.Top + LTrackPad,
          FTabBarRect.Left + LPos + LItemExtent, FTabBarRect.Bottom - LTrackPad)
      else if FTabStyle = tsFolder then
      begin
        LShoulderInset := 6;
        if FTabPosition = tpTop then
          LTabR := Rect(FTabBarRect.Left + LPos, FTabBarRect.Top + LShoulderInset,
            FTabBarRect.Left + LPos + LItemExtent, FTabBarRect.Bottom)
        else
          LTabR := Rect(FTabBarRect.Left + LPos, FTabBarRect.Top,
            FTabBarRect.Left + LPos + LItemExtent, FTabBarRect.Bottom - LShoulderInset);
      end
      else if FTabStyle = tsPills then
        LTabR := Rect(FTabBarRect.Left + LPos, FTabBarRect.Top + 3,
          FTabBarRect.Left + LPos + LItemExtent, FTabBarRect.Bottom - 3)
      else if FTabStyle = tsBordered then
        LTabR := Rect(FTabBarRect.Left + LPos, FTabBarRect.Top + 2,
          FTabBarRect.Left + LPos + LItemExtent, FTabBarRect.Bottom - 2)
      else
        LTabR := Rect(FTabBarRect.Left + LPos, FTabBarRect.Top,
          FTabBarRect.Left + LPos + LItemExtent, FTabBarRect.Bottom);

      FLayoutItems[I].BaseRect := LTabR;
      OffsetRect(LTabR, -FScrollOffset, 0);
      FLayoutItems[I].TabRect := LTabR;
    end;

    Inc(LPos, LItemExtent + FTabSpacing);

    // Compute inner icon & close button rects
    LPage := FLayoutItems[I].Page;
    if FLayoutItems[I].HasClose then
    begin
      FLayoutItems[I].CloseRect := Rect(
        LTabR.Right - 8 - 16,
        LTabR.Top + ((LTabR.Bottom - LTabR.Top) - 16) div 2,
        LTabR.Right - 8,
        LTabR.Top + ((LTabR.Bottom - LTabR.Top) + 16) div 2
      );
    end
    else
      FLayoutItems[I].CloseRect := Rect(0, 0, 0, 0);

    if FLayoutItems[I].HasIcon then
    begin
      HasPageIcon(LPage, LIconW, LIconH);
      LTextW := MeasureTextWidth(LPage.Caption, LPage = FActivePage);
      if LPage.BadgeText <> '' then
        LBadgeW := Max(20, MeasureTextWidth(LPage.BadgeText, True, -2) + 12) + 8
      else
        LBadgeW := 0;
      if FLayoutItems[I].HasClose then
        LCloseW := 24
      else
        LCloseW := 0;

      LContentTotal := LIconW + 6 + LTextW + LBadgeW;
      if IsVertical and (FTabStyle = tsSidebar) then
        LCurX := LTabR.Left + FTabPaddingX
      else
        LCurX := LTabR.Left + Max(FTabPaddingX, ((LTabR.Right - LTabR.Left) - LCloseW - LContentTotal) div 2);

      FLayoutItems[I].IconRect := Rect(
        LCurX,
        LTabR.Top + ((LTabR.Bottom - LTabR.Top) - LIconH) div 2,
        LCurX + LIconW,
        LTabR.Top + ((LTabR.Bottom - LTabR.Top) + LIconH) div 2
      );
    end
    else
      FLayoutItems[I].IconRect := Rect(0, 0, 0, 0);
  end;

  // Compute Add button rect when not overflowing
  if FShowAddButton and (not FOverflowing) then
  begin
    if IsVertical then
    begin
      if (LVisCount = 0) or (FTabAlignment in [taFullWidth, taRight]) then
        FAddButtonRect := Rect(
          FTabBarRect.Left + ((FTabBarRect.Right - FTabBarRect.Left) - LBtnSize) div 2,
          FTabBarRect.Bottom - LTrackPad - LBtnSize,
          FTabBarRect.Left + ((FTabBarRect.Right - FTabBarRect.Left) + LBtnSize) div 2,
          FTabBarRect.Bottom - LTrackPad
        )
      else
        FAddButtonRect := Rect(
          FTabBarRect.Left + ((FTabBarRect.Right - FTabBarRect.Left) - LBtnSize) div 2,
          Min(FTabBarRect.Bottom - LTrackPad - LBtnSize, FLayoutItems[LVisCount - 1].TabRect.Bottom + 6),
          FTabBarRect.Left + ((FTabBarRect.Right - FTabBarRect.Left) + LBtnSize) div 2,
          Min(FTabBarRect.Bottom - LTrackPad, FLayoutItems[LVisCount - 1].TabRect.Bottom + 6 + LBtnSize)
        );
    end
    else
    begin
      if (LVisCount = 0) or (FTabAlignment in [taFullWidth, taRight]) then
        FAddButtonRect := Rect(
          FTabBarRect.Right - LTrackPad - LBtnSize,
          FTabBarRect.Top + ((FTabBarRect.Bottom - FTabBarRect.Top) - LBtnSize) div 2,
          FTabBarRect.Right - LTrackPad,
          FTabBarRect.Top + ((FTabBarRect.Bottom - FTabBarRect.Top) + LBtnSize) div 2
        )
      else
        FAddButtonRect := Rect(
          Min(FTabBarRect.Right - LTrackPad - LBtnSize, FLayoutItems[LVisCount - 1].TabRect.Right + 6),
          FTabBarRect.Top + ((FTabBarRect.Bottom - FTabBarRect.Top) - LBtnSize) div 2,
          Min(FTabBarRect.Right - LTrackPad, FLayoutItems[LVisCount - 1].TabRect.Right + 6 + LBtnSize),
          FTabBarRect.Top + ((FTabBarRect.Bottom - FTabBarRect.Top) + LBtnSize) div 2
        );
    end;
  end
  else if not FShowAddButton then
    FAddButtonRect := Rect(0, 0, 0, 0);

  // Compute segmented track rect
  if (FTabStyle = tsSegmented) and (LVisCount > 0) then
  begin
    if FOverflowing then
      FTrackRect := FScrollViewportRect
    else if IsVertical then
      FTrackRect := Rect(
        FTabBarRect.Left,
        Max(FTabBarRect.Top, FLayoutItems[0].TabRect.Top - LTrackPad),
        FTabBarRect.Right,
        Min(FTabBarRect.Bottom, FLayoutItems[LVisCount - 1].TabRect.Bottom + LTrackPad)
      )
    else
      FTrackRect := Rect(
        Max(FTabBarRect.Left, FLayoutItems[0].TabRect.Left - LTrackPad),
        FTabBarRect.Top,
        Min(FTabBarRect.Right, FLayoutItems[LVisCount - 1].TabRect.Right + LTrackPad),
        FTabBarRect.Bottom
      );
  end
  else
    FTrackRect := FTabBarRect;

  // Update indicator target
  FLayoutDirty := False;
  LActiveLayoutIdx := FindLayoutIndexByPage(FActivePage);
  if LActiveLayoutIdx >= 0 then
  begin
    LTargetInd := ComputeIndicatorRect(FLayoutItems[LActiveLayoutIdx].TabRect);
    StartIndicatorAnimation(LTargetInd, AAllowAnimate);
  end
  else
  begin
    FIndicatorInitialized := False;
    FIndicatorAnimating := False;
    UpdateMotionTimer;
  end;
end;

procedure TFluiPageControl.UpdateActivePageVisibility;
var
  I: Integer;
  LPage: TFluiTabSheet;
begin
  for I := 0 to FPages.Count - 1 do
  begin
    LPage := FPages[I];
    if LPage = FActivePage then
    begin
      LPage.Visible := True;
      LPage.BringToFront;
    end
    else
      LPage.Visible := False;
  end;
end;

procedure TFluiPageControl.EnsureActiveTabVisible;
var
  LIdx: Integer;
  LBase: TRect;
  LViewStart, LViewEnd, LItemStart, LItemEnd: Integer;
begin
  if not FOverflowing then
    Exit;

  LIdx := FindLayoutIndexByPage(FActivePage);
  if LIdx < 0 then
    Exit;

  LBase := FLayoutItems[LIdx].BaseRect;
  if IsVertical then
  begin
    LViewStart := FScrollViewportRect.Top + FScrollOffset;
    LViewEnd := FScrollViewportRect.Bottom + FScrollOffset;
    LItemStart := LBase.Top;
    LItemEnd := LBase.Bottom;
  end
  else
  begin
    LViewStart := FScrollViewportRect.Left + FScrollOffset;
    LViewEnd := FScrollViewportRect.Right + FScrollOffset;
    LItemStart := LBase.Left;
    LItemEnd := LBase.Right;
  end;

  if LItemStart < LViewStart then
    FScrollOffset := Max(0, FScrollOffset - (LViewStart - LItemStart))
  else if LItemEnd > LViewEnd then
    FScrollOffset := Min(FMaxScrollOffset, FScrollOffset + (LItemEnd - LViewEnd));
end;

function TFluiPageControl.ComputeIndicatorRect(const ATabRect: TRect): TGPRectF;
var
  LX, LY, LW, LH: Single;
  LThick: Single;
begin
  LX := ATabRect.Left;
  LY := ATabRect.Top;
  LW := ATabRect.Right - ATabRect.Left;
  LH := ATabRect.Bottom - ATabRect.Top;
  LThick := Max(1, FIndicatorHeight);

  case FTabStyle of
    tsUnderline:
      begin
        case FTabPosition of
          tpTop:
            Result := MakeRect(LX, LY + LH - LThick, LW, LThick);
          tpBottom:
            Result := MakeRect(LX, LY, LW, LThick);
          tpLeft:
            Result := MakeRect(LX + LW - LThick, LY, LThick, LH);
          tpRight:
            Result := MakeRect(LX, LY, LThick, LH);
        else
          Result := MakeRect(LX, LY + LH - LThick, LW, LThick);
        end;
      end;

    tsPills, tsSegmented:
      Result := MakeRect(LX, LY, LW, LH);

    tsSidebar:
      begin
        case FTabPosition of
          tpLeft:
            Result := MakeRect(LX + 2, LY + 6, LThick, Max(6.0, LH - 12));
          tpRight:
            Result := MakeRect(LX + LW - LThick - 2, LY + 6, LThick, Max(6.0, LH - 12));
          tpTop:
            Result := MakeRect(LX + 8, LY + LH - LThick - 2, Max(8.0, LW - 16), LThick);
          tpBottom:
            Result := MakeRect(LX + 8, LY + 2, Max(8.0, LW - 16), LThick);
        else
          Result := MakeRect(LX + 2, LY + 6, LThick, Max(6.0, LH - 12));
        end;
      end;
  else
    Result := MakeRect(LX, LY, LW, LH);
  end;
end;

procedure TFluiPageControl.StartIndicatorAnimation(const ATarget: TGPRectF; AAnimate: Boolean);
var
  LSameTarget: Boolean;
begin
  LSameTarget := FIndicatorInitialized and
    (Abs(FIndicatorTarget.X - ATarget.X) < 0.5) and
    (Abs(FIndicatorTarget.Y - ATarget.Y) < 0.5) and
    (Abs(FIndicatorTarget.Width - ATarget.Width) < 0.5) and
    (Abs(FIndicatorTarget.Height - ATarget.Height) < 0.5);

  if (not AAnimate) and FIndicatorAnimating and LSameTarget then
    Exit;

  FIndicatorTarget := ATarget;
  if (not FIndicatorInitialized) or (not AAnimate) or (not FAnimateIndicator) or
     (not FMotion.Enabled) or (csDesigning in ComponentState) or
     (not HandleAllocated) or (not Visible) then
  begin
    FIndicatorCurrent := ATarget;
    FIndicatorInitialized := True;
    FIndicatorAnimating := False;
  end
  else
  begin
    FIndicatorAnimating := True;
  end;
  UpdateMotionTimer;
end;

function TFluiPageControl.FindLayoutIndexByPage(APage: TFluiTabSheet): Integer;
var
  I: Integer;
begin
  Result := -1;
  if APage = nil then
    Exit;
  for I := 0 to Length(FLayoutItems) - 1 do
  begin
    if FLayoutItems[I].Page = APage then
    begin
      Result := I;
      Exit;
    end;
  end;
end;

function TFluiPageControl.TrySetActivePage(APage: TFluiTabSheet): Boolean;
begin
  Result := False;
  if (APage = nil) or (APage = FActivePage) or (not APage.TabEnabled) or (not APage.TabVisible) then
    Exit;

  if not CanChange(APage) then
    Exit;

  ActivePage := APage;
  DoChange;
  Result := True;
end;

function TFluiPageControl.CanChange(ANewPage: TFluiTabSheet): Boolean;
begin
  Result := True;
  if Assigned(FOnChanging) then
    FOnChanging(Self, ANewPage, Result);
end;

procedure TFluiPageControl.DoChange;
begin
  if Assigned(FOnChange) then
    FOnChange(Self);
end;

procedure TFluiPageControl.DoTabClose(APage: TFluiTabSheet);
var
  LCanClose: Boolean;
  LWasActive: Boolean;
begin
  if APage = nil then
    Exit;

  LCanClose := True;
  if Assigned(FOnTabClose) then
    FOnTabClose(Self, APage, LCanClose);

  if LCanClose then
  begin
    LWasActive := (APage = FActivePage);
    RemovePage(APage);
    if LWasActive then
      DoChange;
  end;
end;

procedure TFluiPageControl.DoAddTabClick;
begin
  if Assigned(FOnAddTabClick) then
    FOnAddTabClick(Self);
end;

procedure TFluiPageControl.AdjustClientRect(var Rect: TRect);
var
  LInset: Integer;
begin
  inherited AdjustClientRect(Rect);
  UpdateLayout(False);
  Rect := FContentRect;
  if FShowContentBorder then
    LInset := Max(FBorderWidth, 1) + Ceil(FRounding * 0.32) + 1
  else
    LInset := Ceil(FRounding * 0.32) + 1;

  InflateRect(Rect, -LInset, -LInset);
  if Rect.Right < Rect.Left then
    Rect.Right := Rect.Left;
  if Rect.Bottom < Rect.Top then
    Rect.Bottom := Rect.Top;
end;

procedure TFluiPageControl.AlignControls(AControl: TControl; var Rect: TRect);
begin
  UpdateLayout(False);
  inherited AlignControls(AControl, Rect);
end;

procedure TFluiPageControl.ShowControl(AControl: TControl);
begin
  if (AControl is TFluiTabSheet) and (FPages.IndexOf(TFluiTabSheet(AControl)) >= 0) then
    ActivePage := TFluiTabSheet(AControl);
  inherited ShowControl(AControl);
end;

procedure TFluiPageControl.GetChildren(Proc: TGetChildProc; Root: TComponent);
var
  I: Integer;
begin
  for I := 0 to FPages.Count - 1 do
    Proc(FPages[I]);
end;

procedure TFluiPageControl.SetChildOrder(Child: TComponent; Order: Integer);
begin
  if Child is TFluiTabSheet then
    TFluiTabSheet(Child).PageIndex := Order;
end;

procedure TFluiPageControl.Notification(AComponent: TComponent; Operation: TOperation);
begin
  inherited Notification(AComponent, Operation);
  if Operation = opRemove then
  begin
    if AComponent = FImages then
    begin
      FImages := nil;
      UpdateLayout(False);
      Invalidate;
    end
    else if (AComponent is TFluiTabSheet) and (FPages <> nil) then
    begin
      if FPages.IndexOf(TFluiTabSheet(AComponent)) >= 0 then
        RemovePageInternal(TFluiTabSheet(AComponent));
    end;
  end;
end;

procedure TFluiPageControl.Resize;
begin
  inherited Resize;
  FinishPageTransition;
  UpdateLayout(False);
  Realign;
  Invalidate;
end;

procedure TFluiPageControl.WMEraseBkgnd(var Message: TWMEraseBkgnd);
begin
  Message.Result := 1;
end;

procedure TFluiPageControl.WMGetDlgCode(var Message: TWMGetDlgCode);
begin
  inherited;
  Message.Result := Message.Result or DLGC_WANTARROWS;
end;

procedure TFluiPageControl.CMMouseLeave(var Message: TMessage);
begin
  inherited;
  if (FHoveredTabIndex <> -1) or (FHoveredCloseIndex <> -1) or
     FHoveredAddBtn or FHoveredScrollPrev or FHoveredScrollNext then
  begin
    FHoveredTabIndex := -1;
    FHoveredCloseIndex := -1;
    FHoveredAddBtn := False;
    FHoveredScrollPrev := False;
    FHoveredScrollNext := False;
    Invalidate;
  end;
end;

procedure TFluiPageControl.CMFontChanged(var Message: TMessage);
begin
  inherited;
  UpdateLayout(False);
  Invalidate;
end;

procedure TFluiPageControl.CMDesignHitTest(var Message: TCMDesignHitTest);
var
  LHitIdx: Integer;
begin
  inherited;
  LHitIdx := TabIndexAtPos(Message.XPos, Message.YPos);
  if LHitIdx >= 0 then
    Message.Result := 1;
end;

procedure TFluiPageControl.WMFluiMotionConfig(var Message: TMessage);
begin
  if Assigned(FMotion) then
  begin
    FMotion.FEnabled := (Message.WParam <> 0);
    if (Message.LParam and $400) <> 0 then
      FMotion.FBorderBeamOnActiveTab := (Message.LParam and $100) <> 0;
    if not FMotion.FEnabled then
      FinishPageTransition;
    UpdateMotionTimer;
    Invalidate;
  end;
end;

function TFluiPageControl.SampleRoundRectPoint(const ARect: TGPRectF;
  ARadius, AFraction: Single): TGPPointF;
var
  LR, LTopW, LSideH, LArcLen, LPerim, LDist, LAng: Single;
begin
  LR := Min(ARadius, Min(ARect.Width, ARect.Height) * 0.5);
  if LR < 0.0 then
    LR := 0.0;
  LTopW := Max(0.0, ARect.Width - 2.0 * LR);
  LSideH := Max(0.0, ARect.Height - 2.0 * LR);
  LArcLen := 0.5 * Pi * LR;
  LPerim := 2.0 * (LTopW + LSideH) + 4.0 * LArcLen;
  if LPerim <= 0.001 then
  begin
    Result := MakePoint(ARect.X, ARect.Y);
    Exit;
  end;

  LDist := Frac(AFraction);
  if LDist < 0.0 then
    LDist := LDist + 1.0;
  LDist := LDist * LPerim;

  if LDist <= LTopW then
    Exit(MakePoint(ARect.X + LR + LDist, ARect.Y));
  LDist := LDist - LTopW;

  if LDist <= LArcLen then
  begin
    LAng := -0.5 * Pi + (LDist / Max(0.001, LArcLen)) * (0.5 * Pi);
    Exit(MakePoint(ARect.X + ARect.Width - LR + Cos(LAng) * LR, ARect.Y + LR + Sin(LAng) * LR));
  end;
  LDist := LDist - LArcLen;

  if LDist <= LSideH then
    Exit(MakePoint(ARect.X + ARect.Width, ARect.Y + LR + LDist));
  LDist := LDist - LSideH;

  if LDist <= LArcLen then
  begin
    LAng := (LDist / Max(0.001, LArcLen)) * (0.5 * Pi);
    Exit(MakePoint(ARect.X + ARect.Width - LR + Cos(LAng) * LR, ARect.Y + ARect.Height - LR + Sin(LAng) * LR));
  end;
  LDist := LDist - LArcLen;

  if LDist <= LTopW then
    Exit(MakePoint(ARect.X + ARect.Width - LR - LDist, ARect.Y + ARect.Height));
  LDist := LDist - LTopW;

  if LDist <= LArcLen then
  begin
    LAng := 0.5 * Pi + (LDist / Max(0.001, LArcLen)) * (0.5 * Pi);
    Exit(MakePoint(ARect.X + LR + Cos(LAng) * LR, ARect.Y + ARect.Height - LR + Sin(LAng) * LR));
  end;
  LDist := LDist - LArcLen;

  if LDist <= LSideH then
    Exit(MakePoint(ARect.X, ARect.Y + ARect.Height - LR - LDist));
  LDist := LDist - LSideH;

  LAng := Pi + (LDist / Max(0.001, LArcLen)) * (0.5 * Pi);
  Result := MakePoint(ARect.X + LR + Cos(LAng) * LR, ARect.Y + LR + Sin(LAng) * LR);
end;

procedure TFluiPageControl.PaintBorderBeam(AGraphics: TGPGraphics;
  const ARect: TGPRectF; ARadius, APhase: Single;
  AColorStart, AColorEnd: TColor; AWidth: Single);
const
  STEPS = 24;
  ARC_FRAC = 0.26;
var
  I: Integer;
  LT1, LT2, LMix, LAlphaF: Single;
  LP1, LP2: TGPPointF;
  LCol: TColor;
  LPen: TGPPen;
  LAlpha: Byte;
begin
  if (ARect.Width <= 4.0) or (ARect.Height <= 4.0) then
    Exit;

  for I := 0 to STEPS - 1 do
  begin
    LT1 := APhase - ARC_FRAC + (I / STEPS) * ARC_FRAC;
    LT2 := APhase - ARC_FRAC + ((I + 1) / STEPS) * ARC_FRAC;
    LMix := (I + 0.5) / STEPS;
    LAlphaF := Sin(LMix * Pi);
    LAlpha := Round(EnsureRange(LAlphaF * 235.0, 0.0, 235.0));
    if LAlpha < 8 then
      Continue;

    LCol := BlendColor(AColorStart, AColorEnd, LMix);
    LP1 := SampleRoundRectPoint(ARect, ARadius, LT1);
    LP2 := SampleRoundRectPoint(ARect, ARadius, LT2);

    LPen := TGPPen.Create(ColorToGP(LCol, LAlpha), AWidth);
    try
      LPen.SetStartCap(LineCapRound);
      LPen.SetEndCap(LineCapRound);
      AGraphics.DrawLine(LPen, LP1, LP2);
    finally
      LPen.Free;
    end;
  end;
end;

procedure TFluiPageControl.MouseMove(Shift: TShiftState; X, Y: Integer);
var
  LPt: TPoint;
  LNewTab, LNewClose: Integer;
  LNewAdd, LNewPrev, LNewNext: Boolean;
begin
  inherited MouseMove(Shift, X, Y);
  LPt := Point(X, Y);

  LNewPrev := FOverflowing and PtInRect(FScrollPrevRect, LPt);
  LNewNext := FOverflowing and PtInRect(FScrollNextRect, LPt);
  LNewAdd := FShowAddButton and PtInRect(FAddButtonRect, LPt);

  if LNewPrev or LNewNext or LNewAdd then
  begin
    LNewTab := -1;
    LNewClose := -1;
  end
  else
  begin
    LNewClose := HitTestCloseButton(X, Y);
    LNewTab := TabIndexAtPos(X, Y);
  end;

  if (LNewTab <> FHoveredTabIndex) or (LNewClose <> FHoveredCloseIndex) or
     (LNewAdd <> FHoveredAddBtn) or (LNewPrev <> FHoveredScrollPrev) or
     (LNewNext <> FHoveredScrollNext) then
  begin
    FHoveredTabIndex := LNewTab;
    FHoveredCloseIndex := LNewClose;
    FHoveredAddBtn := LNewAdd;
    FHoveredScrollPrev := LNewPrev;
    FHoveredScrollNext := LNewNext;
    Invalidate;
  end;
end;

procedure TFluiPageControl.MouseDown(Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
var
  LPt: TPoint;
  LCloseIdx, LTabIdx: Integer;
begin
  inherited MouseDown(Button, Shift, X, Y);
  if Button <> mbLeft then
    Exit;

  LPt := Point(X, Y);

  if FOverflowing and PtInRect(FScrollPrevRect, LPt) then
  begin
    FScrollOffset := Max(0, FScrollOffset - 100);
    UpdateLayout(False);
    Invalidate;
    Exit;
  end;

  if FOverflowing and PtInRect(FScrollNextRect, LPt) then
  begin
    FScrollOffset := Min(FMaxScrollOffset, FScrollOffset + 100);
    UpdateLayout(False);
    Invalidate;
    Exit;
  end;

  if FShowAddButton and PtInRect(FAddButtonRect, LPt) then
  begin
    DoAddTabClick;
    Exit;
  end;

  LCloseIdx := HitTestCloseButton(X, Y);
  if (LCloseIdx >= 0) and (LCloseIdx < FPages.Count) then
  begin
    if not (csDesigning in ComponentState) then
      DoTabClose(FPages[LCloseIdx]);
    Exit;
  end;

  LTabIdx := TabIndexAtPos(X, Y);
  if (LTabIdx >= 0) and (LTabIdx < FPages.Count) then
  begin
    if csDesigning in ComponentState then
      ActivePage := FPages[LTabIdx]
    else
    begin
      if CanFocus and (not Focused) then
        SetFocus;
      TrySetActivePage(FPages[LTabIdx]);
    end;
  end;
end;

function TFluiPageControl.DoMouseWheel(Shift: TShiftState; WheelDelta: Integer;
  MousePos: TPoint): Boolean;
var
  LClientPos: TPoint;
begin
  Result := inherited DoMouseWheel(Shift, WheelDelta, MousePos);
  if (not Result) and FOverflowing then
  begin
    LClientPos := ScreenToClient(MousePos);
    if PtInRect(FTabBarRect, LClientPos) then
    begin
      if WheelDelta > 0 then
        FScrollOffset := Max(0, FScrollOffset - 60)
      else
        FScrollOffset := Min(FMaxScrollOffset, FScrollOffset + 60);
      UpdateLayout(False);
      Invalidate;
      Result := True;
    end;
  end;
end;

procedure TFluiPageControl.KeyDown(var Key: Word; Shift: TShiftState);
var
  I: Integer;
  LTarget: TFluiTabSheet;
begin
  inherited KeyDown(Key, Shift);
  if FPages.Count = 0 then
    Exit;

  case Key of
    VK_LEFT, VK_UP:
      begin
        SelectNextPage(False, True);
        Key := 0;
      end;
    VK_RIGHT, VK_DOWN:
      begin
        SelectNextPage(True, True);
        Key := 0;
      end;
    VK_HOME:
      begin
        LTarget := nil;
        for I := 0 to FPages.Count - 1 do
          if FPages[I].TabVisible and FPages[I].TabEnabled then
          begin
            LTarget := FPages[I];
            Break;
          end;
        if LTarget <> nil then
          TrySetActivePage(LTarget);
        Key := 0;
      end;
    VK_END:
      begin
        LTarget := nil;
        for I := FPages.Count - 1 downto 0 do
          if FPages[I].TabVisible and FPages[I].TabEnabled then
          begin
            LTarget := FPages[I];
            Break;
          end;
        if LTarget <> nil then
          TrySetActivePage(LTarget);
        Key := 0;
      end;
  end;
end;

{ Color & GDI+ Helper Methods }

function TFluiPageControl.ColorToGP(AColor: TColor; AAlpha: Byte): TGPColor;
var
  LRGB: LongInt;
begin
  if AColor = clNone then
    LRGB := ColorToRGB(Color)
  else
    LRGB := ColorToRGB(AColor);
  Result := MakeColor(AAlpha, GetRValue(LRGB), GetGValue(LRGB), GetBValue(LRGB));
end;

function TFluiPageControl.BlendColor(AColor1, AColor2: TColor; AWeight: Single): TColor;
var
  LC1, LC2: LongInt;
  LR, LG, LB: Byte;
  LW: Single;
begin
  LW := Max(0.0, Min(1.0, AWeight));
  LC1 := ColorToRGB(AColor1);
  LC2 := ColorToRGB(AColor2);
  LR := Round(GetRValue(LC1) * LW + GetRValue(LC2) * (1.0 - LW));
  LG := Round(GetGValue(LC1) * LW + GetGValue(LC2) * (1.0 - LW));
  LB := Round(GetBValue(LC1) * LW + GetBValue(LC2) * (1.0 - LW));
  Result := RGB(LR, LG, LB);
end;

function TFluiPageControl.GetEffectiveActiveTextColor: TColor;
begin
  if FActiveTabTextColor <> clNone then
  begin
    Result := FActiveTabTextColor;
    Exit;
  end;

  case FTabStyle of
    tsUnderline, tsBordered, tsSidebar:
      Result := FIndicatorColor;
    tsPills:
      Result := clWhite;
    tsSegmented, tsCard, tsFolder:
      Result := FLUI_COLOR_ZINC_900;
  else
    Result := FLUI_COLOR_ZINC_900;
  end;
end;

function TFluiPageControl.GetEffectiveActiveFillColor: TColor;
begin
  if FActiveTabColor <> clNone then
  begin
    Result := FActiveTabColor;
    Exit;
  end;

  case FTabStyle of
    tsPills:
      Result := FIndicatorColor;
    tsSegmented:
      Result := clWhite;
    tsCard, tsFolder:
      Result := FContentColor;
    tsBordered, tsSidebar:
      Result := BlendColor(FIndicatorColor, clWhite, 0.09);
  else
    Result := clNone;
  end;
end;

function TFluiPageControl.CreateRoundRectPath(const ARect: TGPRectF; ARadius: Single;
  ATL, ATR, ABR, ABL: Boolean): TGPGraphicsPath;
var
  LR, LD: Single;
  LX, LY, LW, LH: Single;
begin
  Result := TGPGraphicsPath.Create;
  LX := ARect.X;
  LY := ARect.Y;
  LW := ARect.Width;
  LH := ARect.Height;

  if (LW <= 0) or (LH <= 0) then
    Exit;

  LR := Min(ARadius, Min(LW / 2.0, LH / 2.0));
  if LR < 0.5 then
  begin
    Result.AddRectangle(ARect);
    Exit;
  end;

  LD := LR * 2.0;

  // Top-left
  if ATL then
    Result.AddArc(LX, LY, LD, LD, 180, 90)
  else
    Result.AddLine(LX, LY, LX, LY);

  // Top-right
  if ATR then
    Result.AddArc(LX + LW - LD, LY, LD, LD, 270, 90)
  else
    Result.AddLine(LX + LW, LY, LX + LW, LY);

  // Bottom-right
  if ABR then
    Result.AddArc(LX + LW - LD, LY + LH - LD, LD, LD, 0, 90)
  else
    Result.AddLine(LX + LW, LY + LH, LX + LW, LY + LH);

  // Bottom-left
  if ABL then
    Result.AddArc(LX, LY + LH - LD, LD, LD, 90, 90)
  else
    Result.AddLine(LX, LY + LH, LX, LY + LH);

  Result.CloseFigure;
end;

function TFluiPageControl.CreateFolderTabPath(const ARect: TGPRectF;
  ARadius, AShoulder: Single): TGPGraphicsPath;
var
  LX, LY, LR, LB, LRad, LS, LD: Single;
begin
  Result := TGPGraphicsPath.Create;
  if (ARect.Width <= 2) or (ARect.Height <= 2) then
    Exit;

  LX := ARect.X;
  LY := ARect.Y;
  LR := ARect.X + ARect.Width;
  LB := ARect.Y + ARect.Height;

  LRad := Min(Max(4.0, ARadius), Min(ARect.Width / 3.0, ARect.Height / 2.5));
  LS := Min(Max(6.0, AShoulder), Min(ARect.Width / 3.0, ARect.Height / 2.2));
  LD := LRad * 2.0;

  case FTabPosition of
    tpTop:
      begin
        // Chrome-style curved shoulder folder facing UP, flaring out at Bottom
        Result.AddBezier(LX - LS, LB, LX - LS * 0.35, LB, LX, LB - LS * 0.35, LX, LB - LS);
        Result.AddLine(LX, LB - LS, LX, LY + LRad);
        Result.AddArc(LX, LY, LD, LD, 180, 90);
        Result.AddLine(LX + LRad, LY, LR - LRad, LY);
        Result.AddArc(LR - LD, LY, LD, LD, 270, 90);
        Result.AddLine(LR, LY + LRad, LR, LB - LS);
        Result.AddBezier(LR, LB - LS, LR, LB - LS * 0.35, LR + LS * 0.35, LB, LR + LS, LB);
        Result.CloseFigure;
      end;

    tpBottom:
      begin
        // Curved shoulder folder facing DOWN, flaring out at Top
        Result.AddBezier(LX - LS, LY, LX - LS * 0.35, LY, LX, LY + LS * 0.35, LX, LY + LS);
        Result.AddLine(LX, LY + LS, LX, LB - LRad);
        Result.AddArc(LX, LB - LD, LD, LD, 90, 90);
        Result.AddLine(LX + LRad, LB, LR - LRad, LB);
        Result.AddArc(LR - LD, LB - LD, LD, LD, 0, 90);
        Result.AddLine(LR, LB - LRad, LR, LY + LS);
        Result.AddBezier(LR, LY + LS, LR, LY + LS * 0.35, LR + LS * 0.35, LY, LR + LS, LY);
        Result.CloseFigure;
      end;

    tpLeft:
      begin
        // Curved shoulder folder facing LEFT, flaring out at Right
        Result.AddBezier(LR, LY - LS, LR, LY - LS * 0.35, LR - LS * 0.35, LY, LR - LS, LY);
        Result.AddLine(LR - LS, LY, LX + LRad, LY);
        Result.AddArc(LX, LY, LD, LD, 180, 90);
        Result.AddLine(LX, LY + LRad, LX, LB - LRad);
        Result.AddArc(LX, LB - LD, LD, LD, 90, 90);
        Result.AddLine(LX + LRad, LB, LR - LS, LB);
        Result.AddBezier(LR - LS, LB, LR - LS * 0.35, LB, LR, LB + LS * 0.35, LR, LB + LS);
        Result.CloseFigure;
      end;

    tpRight:
      begin
        // Curved shoulder folder facing RIGHT, flaring out at Left
        Result.AddBezier(LX, LY - LS, LX, LY - LS * 0.35, LX + LS * 0.35, LY, LX + LS, LY);
        Result.AddLine(LX + LS, LY, LR - LRad, LY);
        Result.AddArc(LR - LD, LY, LD, LD, 270, 90);
        Result.AddLine(LR, LY + LRad, LR, LB - LRad);
        Result.AddArc(LR - LD, LB - LD, LD, LD, 0, 90);
        Result.AddLine(LR - LRad, LB, LX + LS, LB);
        Result.AddBezier(LX + LS, LB, LX + LS * 0.35, LB, LX, LB + LS * 0.35, LX, LB + LS);
        Result.CloseFigure;
      end;
  end;
end;

{ Painting Routines }

procedure TFluiPageControl.PaintContentArea(AGraphics: TGPGraphics);
var
  LRectF: TGPRectF;
  LPath: TGPGraphicsPath;
  LBrush: TGPSolidBrush;
  LPen: TGPPen;
  LHalfPen: Single;
  LRTL, LRTR, LRBR, LRBL: Boolean;
begin
  if (FContentRect.Right <= FContentRect.Left) or (FContentRect.Bottom <= FContentRect.Top) then
    Exit;

  LHalfPen := Max(1, FBorderWidth) / 2.0;
  LRectF := MakeRect(
    FContentRect.Left + LHalfPen,
    FContentRect.Top + LHalfPen,
    Max(1.0, (FContentRect.Right - FContentRect.Left) - Max(1, FBorderWidth)),
    Max(1.0, (FContentRect.Bottom - FContentRect.Top) - Max(1, FBorderWidth))
  );

  LRTL := True;
  LRTR := True;
  LRBR := True;
  LRBL := True;

  // For tsUnderline, tsCard, tsFolder, tsSidebar where bar sits flush against content,
  // flatten the corners touching the tab bar so the container joins cleanly.
  if FTabStyle in [tsUnderline, tsCard, tsFolder, tsSidebar] then
  begin
    case FTabPosition of
      tpTop:
        begin
          LRTL := False;
          LRTR := False;
        end;
      tpBottom:
        begin
          LRBL := False;
          LRBR := False;
        end;
      tpLeft:
        begin
          LRTL := False;
          LRBL := False;
        end;
      tpRight:
        begin
          LRTR := False;
          LRBR := False;
        end;
    end;
  end;

  LPath := CreateRoundRectPath(LRectF, FRounding, LRTL, LRTR, LRBR, LRBL);
  try
    LBrush := TGPSolidBrush.Create(ColorToGP(FContentColor));
    try
      AGraphics.FillPath(LBrush, LPath);
    finally
      LBrush.Free;
    end;

    if FShowContentBorder and (FBorderWidth > 0) then
    begin
      LPen := TGPPen.Create(ColorToGP(FBorderColor), FBorderWidth);
      try
        AGraphics.DrawPath(LPen, LPath);
      finally
        LPen.Free;
      end;
    end;
  finally
    LPath.Free;
  end;
end;

procedure TFluiPageControl.PaintTabBarBackground(AGraphics: TGPGraphics);
var
  LPath: TGPGraphicsPath;
  LBrush: TGPSolidBrush;
  LPen: TGPPen;
  LRF: TGPRectF;
  LRTL, LRTR, LRBR, LRBL: Boolean;
begin
  case FTabStyle of
    tsSegmented:
      begin
        if (FTrackRect.Right > FTrackRect.Left) and (FTrackRect.Bottom > FTrackRect.Top) then
        begin
          LRF := MakeRect(FTrackRect.Left + 0.5, FTrackRect.Top + 0.5,
            (FTrackRect.Right - FTrackRect.Left) - 1.0, (FTrackRect.Bottom - FTrackRect.Top) - 1.0);
          LPath := CreateRoundRectPath(LRF, FTabRounding + 3);
          try
            LBrush := TGPSolidBrush.Create(ColorToGP(FTrackColor));
            try
              AGraphics.FillPath(LBrush, LPath);
            finally
              LBrush.Free;
            end;
            LPen := TGPPen.Create(ColorToGP(FDividerColor), 1.0);
            try
              AGraphics.DrawPath(LPen, LPath);
            finally
              LPen.Free;
            end;
          finally
            LPath.Free;
          end;
        end;
      end;

    tsFolder:
      begin
        LRTL := FTabPosition in [tpTop, tpLeft];
        LRTR := FTabPosition in [tpTop, tpRight];
        LRBR := FTabPosition in [tpBottom, tpRight];
        LRBL := FTabPosition in [tpBottom, tpLeft];
        LRF := MakeRect(FTabBarRect.Left + 0.5, FTabBarRect.Top + 0.5,
          Max(1.0, (FTabBarRect.Right - FTabBarRect.Left) - 1.0),
          Max(1.0, (FTabBarRect.Bottom - FTabBarRect.Top) - 1.0));
        LPath := CreateRoundRectPath(LRF, FRounding, LRTL, LRTR, LRBR, LRBL);
        try
          LBrush := TGPSolidBrush.Create(ColorToGP(FTrackColor));
          try
            AGraphics.FillPath(LBrush, LPath);
          finally
            LBrush.Free;
          end;
        finally
          LPath.Free;
        end;
      end;

    tsSidebar:
      begin
        LRTL := FTabPosition in [tpTop, tpLeft];
        LRTR := FTabPosition in [tpTop, tpRight];
        LRBR := FTabPosition in [tpBottom, tpRight];
        LRBL := FTabPosition in [tpBottom, tpLeft];
        LRF := MakeRect(FTabBarRect.Left + 0.5, FTabBarRect.Top + 0.5,
          Max(1.0, (FTabBarRect.Right - FTabBarRect.Left) - 1.0),
          Max(1.0, (FTabBarRect.Bottom - FTabBarRect.Top) - 1.0));
        LPath := CreateRoundRectPath(LRF, FRounding, LRTL, LRTR, LRBR, LRBL);
        try
          LBrush := TGPSolidBrush.Create(ColorToGP(FLUI_COLOR_ZINC_50));
          try
            AGraphics.FillPath(LBrush, LPath);
          finally
            LBrush.Free;
          end;
          if FShowContentBorder and (FBorderWidth > 0) then
          begin
            LPen := TGPPen.Create(ColorToGP(FDividerColor), 1.0);
            try
              AGraphics.DrawPath(LPen, LPath);
            finally
              LPen.Free;
            end;
          end;
        finally
          LPath.Free;
        end;
      end;

    tsUnderline:
      begin
        LPen := TGPPen.Create(ColorToGP(FDividerColor), 1.0);
        try
          case FTabPosition of
            tpTop:
              AGraphics.DrawLine(LPen, FTabBarRect.Left, FTabBarRect.Bottom - 0.5,
                FTabBarRect.Right, FTabBarRect.Bottom - 0.5);
            tpBottom:
              AGraphics.DrawLine(LPen, FTabBarRect.Left, FTabBarRect.Top + 0.5,
                FTabBarRect.Right, FTabBarRect.Top + 0.5);
            tpLeft:
              AGraphics.DrawLine(LPen, FTabBarRect.Right - 0.5, FTabBarRect.Top,
                FTabBarRect.Right - 0.5, FTabBarRect.Bottom);
            tpRight:
              AGraphics.DrawLine(LPen, FTabBarRect.Left + 0.5, FTabBarRect.Top,
                FTabBarRect.Left + 0.5, FTabBarRect.Bottom);
          end;
        finally
          LPen.Free;
        end;
      end;
  end;
end;

procedure TFluiPageControl.PaintFloatingIndicator(AGraphics: TGPGraphics);
var
  LPath: TGPGraphicsPath;
  LBrush: TGPSolidBrush;
  LPen: TGPPen;
  LShadowRect: TGPRectF;
  LRad: Single;
begin
  if (not FIndicatorInitialized) or (FActivePage = nil) then
    Exit;

  case FTabStyle of
    tsUnderline:
      begin
        LPath := CreateRoundRectPath(FIndicatorCurrent, FIndicatorHeight / 2.0);
        try
          LBrush := TGPSolidBrush.Create(ColorToGP(FIndicatorColor));
          try
            AGraphics.FillPath(LBrush, LPath);
          finally
            LBrush.Free;
          end;
        finally
          LPath.Free;
        end;
      end;

    tsPills:
      begin
        LRad := Min(Single(FTabRounding), FIndicatorCurrent.Height / 2.0);
        LPath := CreateRoundRectPath(FIndicatorCurrent, LRad);
        try
          LBrush := TGPSolidBrush.Create(ColorToGP(GetEffectiveActiveFillColor));
          try
            AGraphics.FillPath(LBrush, LPath);
          finally
            LBrush.Free;
          end;
        finally
          LPath.Free;
        end;
      end;

    tsSegmented:
      begin
        LRad := Min(Single(FTabRounding), FIndicatorCurrent.Height / 2.0);
        // Subtle 2-layer elevation shadow
        LShadowRect := MakeRect(FIndicatorCurrent.X, FIndicatorCurrent.Y + 2.0,
          FIndicatorCurrent.Width, FIndicatorCurrent.Height);
        LPath := CreateRoundRectPath(LShadowRect, LRad);
        try
          LBrush := TGPSolidBrush.Create(MakeColor(16, 0, 0, 0));
          try
            AGraphics.FillPath(LBrush, LPath);
          finally
            LBrush.Free;
          end;
        finally
          LPath.Free;
        end;

        LShadowRect := MakeRect(FIndicatorCurrent.X, FIndicatorCurrent.Y + 1.0,
          FIndicatorCurrent.Width, FIndicatorCurrent.Height);
        LPath := CreateRoundRectPath(LShadowRect, LRad);
        try
          LBrush := TGPSolidBrush.Create(MakeColor(20, 0, 0, 0));
          try
            AGraphics.FillPath(LBrush, LPath);
          finally
            LBrush.Free;
          end;
        finally
          LPath.Free;
        end;

        // Crisp white elevated pill
        LPath := CreateRoundRectPath(FIndicatorCurrent, LRad);
        try
          LBrush := TGPSolidBrush.Create(ColorToGP(GetEffectiveActiveFillColor));
          try
            AGraphics.FillPath(LBrush, LPath);
          finally
            LBrush.Free;
          end;
          LPen := TGPPen.Create(MakeColor(24, 0, 0, 0), 1.0);
          try
            AGraphics.DrawPath(LPen, LPath);
          finally
            LPen.Free;
          end;
        finally
          LPath.Free;
        end;
      end;

    tsSidebar:
      begin
        LPath := CreateRoundRectPath(FIndicatorCurrent, FIndicatorHeight / 2.0);
        try
          LBrush := TGPSolidBrush.Create(ColorToGP(FIndicatorColor));
          try
            AGraphics.FillPath(LBrush, LPath);
          finally
            LBrush.Free;
          end;
        finally
          LPath.Free;
        end;
      end;
  end;
end;

procedure TFluiPageControl.PaintTabItem(AGraphics: TGPGraphics;
  const AItem: TFluiTabLayoutItem; AIsActive, AIsHovered, AIsCloseHovered: Boolean);
var
  LRF, LSeamRect: TGPRectF;
  LPath: TGPGraphicsPath;
  LBrush: TGPSolidBrush;
  LPen: TGPPen;
  LRad, LBorderW: Single;
  LRTL, LRTR, LRBR, LRBL: Boolean;
  LFillColor, LStrokeColor: TColor;
begin
  LRF := MakeRect(
    AItem.TabRect.Left + 0.5,
    AItem.TabRect.Top + 0.5,
    Max(1.0, (AItem.TabRect.Right - AItem.TabRect.Left) - 1.0),
    Max(1.0, (AItem.TabRect.Bottom - AItem.TabRect.Top) - 1.0)
  );
  LRad := Min(Single(FTabRounding), Min(LRF.Width / 2.0, LRF.Height / 2.0));

  case FTabStyle of
    tsUnderline:
      begin
        if AIsHovered and (not AIsActive) and AItem.Page.TabEnabled then
        begin
          LPath := CreateRoundRectPath(
            MakeRect(LRF.X + 2, LRF.Y + 4, Max(1.0, LRF.Width - 4), Max(1.0, LRF.Height - 8)),
            LRad
          );
          try
            LBrush := TGPSolidBrush.Create(ColorToGP(FHoverTabColor, 200));
            try
              AGraphics.FillPath(LBrush, LPath);
            finally
              LBrush.Free;
            end;
          finally
            LPath.Free;
          end;
        end;
      end;

    tsPills:
      begin
        if AIsHovered and (not AIsActive) and AItem.Page.TabEnabled then
        begin
          LPath := CreateRoundRectPath(LRF, LRad);
          try
            LBrush := TGPSolidBrush.Create(ColorToGP(FHoverTabColor));
            try
              AGraphics.FillPath(LBrush, LPath);
            finally
              LBrush.Free;
            end;
          finally
            LPath.Free;
          end;
        end;
      end;

    tsSegmented:
      begin
        if AIsHovered and (not AIsActive) and AItem.Page.TabEnabled then
        begin
          LPath := CreateRoundRectPath(LRF, LRad);
          try
            LBrush := TGPSolidBrush.Create(MakeColor(90, 255, 255, 255));
            try
              AGraphics.FillPath(LBrush, LPath);
            finally
              LBrush.Free;
            end;
          finally
            LPath.Free;
          end;
        end;
      end;

    tsCard:
      begin
        LRTL := FTabPosition in [tpTop, tpLeft];
        LRTR := FTabPosition in [tpTop, tpRight];
        LRBR := FTabPosition in [tpBottom, tpRight];
        LRBL := FTabPosition in [tpBottom, tpLeft];

        if AIsActive then
        begin
          // Extend slightly into content seam so active card merges seamlessly
          case FTabPosition of
            tpTop:    LRF.Height := LRF.Height + Max(1, FBorderWidth) + 1.0;
            tpBottom: begin LRF.Y := LRF.Y - Max(1, FBorderWidth) - 1.0; LRF.Height := LRF.Height + Max(1, FBorderWidth) + 1.0; end;
            tpLeft:   LRF.Width := LRF.Width + Max(1, FBorderWidth) + 1.0;
            tpRight:  begin LRF.X := LRF.X - Max(1, FBorderWidth) - 1.0; LRF.Width := LRF.Width + Max(1, FBorderWidth) + 1.0; end;
          end;
          LFillColor := GetEffectiveActiveFillColor;
          LStrokeColor := FBorderColor;
        end
        else
        begin
          if AIsHovered and AItem.Page.TabEnabled then
            LFillColor := FHoverTabColor
          else
            LFillColor := FLUI_COLOR_ZINC_50;
          LStrokeColor := FBorderColor;
        end;

        LPath := CreateRoundRectPath(LRF, LRad, LRTL, LRTR, LRBR, LRBL);
        try
          LBrush := TGPSolidBrush.Create(ColorToGP(LFillColor));
          try
            AGraphics.FillPath(LBrush, LPath);
          finally
            LBrush.Free;
          end;

          if FShowContentBorder and (FBorderWidth > 0) then
          begin
            LPen := TGPPen.Create(ColorToGP(LStrokeColor), Max(1, FBorderWidth));
            try
              AGraphics.DrawPath(LPen, LPath);
            finally
              LPen.Free;
            end;
          end;
        finally
          LPath.Free;
        end;

        // Erase seam line between active card and content container
        if AIsActive then
        begin
          LBorderW := Max(1, FBorderWidth) + 2.0;
          case FTabPosition of
            tpTop:
              LSeamRect := MakeRect(LRF.X + Max(1, FBorderWidth), AItem.TabRect.Bottom - 1.0,
                Max(1.0, LRF.Width - Max(1, FBorderWidth) * 2.0), LBorderW);
            tpBottom:
              LSeamRect := MakeRect(LRF.X + Max(1, FBorderWidth), AItem.TabRect.Top - LBorderW + 1.0,
                Max(1.0, LRF.Width - Max(1, FBorderWidth) * 2.0), LBorderW);
            tpLeft:
              LSeamRect := MakeRect(AItem.TabRect.Right - 1.0, LRF.Y + Max(1, FBorderWidth),
                LBorderW, Max(1.0, LRF.Height - Max(1, FBorderWidth) * 2.0));
            tpRight:
              LSeamRect := MakeRect(AItem.TabRect.Left - LBorderW + 1.0, LRF.Y + Max(1, FBorderWidth),
                LBorderW, Max(1.0, LRF.Height - Max(1, FBorderWidth) * 2.0));
          else
            LSeamRect := MakeRect(0.0, 0.0, 0.0, 0.0);
          end;

          LBrush := TGPSolidBrush.Create(ColorToGP(LFillColor));
          try
            AGraphics.FillRectangle(LBrush, LSeamRect);
          finally
            LBrush.Free;
          end;
        end;
      end;

    tsBordered:
      begin
        if AIsActive then
        begin
          LFillColor := GetEffectiveActiveFillColor;
          LStrokeColor := FIndicatorColor;
          LBorderW := 1.5;
        end
        else if AIsHovered and AItem.Page.TabEnabled then
        begin
          LFillColor := FHoverTabColor;
          LStrokeColor := BlendColor(FBorderColor, FLUI_COLOR_ZINC_500, 0.7);
          LBorderW := 1.0;
        end
        else
        begin
          LFillColor := FContentColor;
          LStrokeColor := FBorderColor;
          LBorderW := 1.0;
        end;

        LPath := CreateRoundRectPath(LRF, LRad);
        try
          LBrush := TGPSolidBrush.Create(ColorToGP(LFillColor));
          try
            AGraphics.FillPath(LBrush, LPath);
          finally
            LBrush.Free;
          end;

          LPen := TGPPen.Create(ColorToGP(LStrokeColor), LBorderW);
          try
            AGraphics.DrawPath(LPen, LPath);
          finally
            LPen.Free;
          end;
        finally
          LPath.Free;
        end;
      end;

    tsSidebar:
      begin
        if AIsActive then
        begin
          LPath := CreateRoundRectPath(LRF, LRad);
          try
            LBrush := TGPSolidBrush.Create(ColorToGP(GetEffectiveActiveFillColor));
            try
              AGraphics.FillPath(LBrush, LPath);
            finally
              LBrush.Free;
            end;
          finally
            LPath.Free;
          end;
        end
        else if AIsHovered and AItem.Page.TabEnabled then
        begin
          LPath := CreateRoundRectPath(LRF, LRad);
          try
            LBrush := TGPSolidBrush.Create(ColorToGP(FHoverTabColor));
            try
              AGraphics.FillPath(LBrush, LPath);
            finally
              LBrush.Free;
            end;
          finally
            LPath.Free;
          end;
        end;
      end;

    tsFolder:
      begin
        if AIsActive then
        begin
          LFillColor := GetEffectiveActiveFillColor;
          case FTabPosition of
            tpTop:    LRF.Height := LRF.Height + Max(1, FBorderWidth);
            tpBottom: begin LRF.Y := LRF.Y - Max(1, FBorderWidth); LRF.Height := LRF.Height + Max(1, FBorderWidth); end;
            tpLeft:   LRF.Width := LRF.Width + Max(1, FBorderWidth);
            tpRight:  begin LRF.X := LRF.X - Max(1, FBorderWidth); LRF.Width := LRF.Width + Max(1, FBorderWidth); end;
          end;

          LPath := CreateFolderTabPath(LRF, LRad, 10.0);
          try
            LBrush := TGPSolidBrush.Create(ColorToGP(LFillColor));
            try
              AGraphics.FillPath(LBrush, LPath);
            finally
              LBrush.Free;
            end;

            if FShowContentBorder and (FBorderWidth > 0) then
            begin
              LPen := TGPPen.Create(ColorToGP(FBorderColor), Max(1, FBorderWidth));
              try
                AGraphics.DrawPath(LPen, LPath);
              finally
                LPen.Free;
              end;
            end;
          finally
            LPath.Free;
          end;

          // Cover bottom seam so Chrome folder merges smoothly into content area
          LBorderW := Max(1, FBorderWidth) + 2.0;
          case FTabPosition of
            tpTop:
              LSeamRect := MakeRect(LRF.X - 8.0, AItem.TabRect.Bottom - 1.0, LRF.Width + 16.0, LBorderW);
            tpBottom:
              LSeamRect := MakeRect(LRF.X - 8.0, AItem.TabRect.Top - LBorderW + 1.0, LRF.Width + 16.0, LBorderW);
            tpLeft:
              LSeamRect := MakeRect(AItem.TabRect.Right - 1.0, LRF.Y - 8.0, LBorderW, LRF.Height + 16.0);
            tpRight:
              LSeamRect := MakeRect(AItem.TabRect.Left - LBorderW + 1.0, LRF.Y - 8.0, LBorderW, LRF.Height + 16.0);
          else
            LSeamRect := MakeRect(0.0, 0.0, 0.0, 0.0);
          end;

          LBrush := TGPSolidBrush.Create(ColorToGP(LFillColor));
          try
            AGraphics.FillRectangle(LBrush, LSeamRect);
          finally
            LBrush.Free;
          end;
        end
        else
        begin
          if AIsHovered and AItem.Page.TabEnabled then
          begin
            LPath := CreateRoundRectPath(
              MakeRect(LRF.X + 2, LRF.Y + 2, Max(1.0, LRF.Width - 4), Max(1.0, LRF.Height - 5)),
              LRad
            );
            try
              LBrush := TGPSolidBrush.Create(MakeColor(145, 255, 255, 255));
              try
                AGraphics.FillPath(LBrush, LPath);
              finally
                LBrush.Free;
              end;
            finally
              LPath.Free;
            end;
          end;
        end;
      end;
  end;

  // Hover tab glow micro-interaction
  if FMotion.Enabled and FMotion.HoverTabGlow and AIsHovered and (not AIsActive) and AItem.Page.TabEnabled then
  begin
    LPath := CreateRoundRectPath(
      MakeRect(LRF.X + 1.0, LRF.Y + 1.0, Max(1.0, LRF.Width - 2.0), Max(1.0, LRF.Height - 2.0)),
      LRad
    );
    try
      LPen := TGPPen.Create(ColorToGP(FIndicatorColor, 72), 1.2);
      try
        AGraphics.DrawPath(LPen, LPath);
      finally
        LPen.Free;
      end;
    finally
      LPath.Free;
    end;
  end;

  // BorderBeam micro-interaction on active tab
  if FMotion.Enabled and FMotion.BorderBeamOnActiveTab and AIsActive then
  begin
    PaintBorderBeam(
      AGraphics,
      MakeRect(LRF.X + 0.5, LRF.Y + 0.5, Max(2.0, LRF.Width - 1.0), Max(2.0, LRF.Height - 1.0)),
      LRad,
      FBeamPhase,
      FMotion.BorderBeamColorStart,
      FMotion.BorderBeamColorEnd,
      2.0
    );
  end;

  PaintTabInnerContent(AGraphics, AItem, AIsActive, AIsCloseHovered);
end;

procedure TFluiPageControl.PaintTabInnerContent(AGraphics: TGPGraphics;
  const AItem: TFluiTabLayoutItem; AIsActive, AIsCloseHovered: Boolean);
var
  LPage: TFluiTabSheet;
  LTextColor: TColor;
  LAlpha: Byte;
  LFontFamily: TGPFontFamily;
  LFont, LBadgeFont: TGPFont;
  LFormat: TGPStringFormat;
  LTextBrush, LBadgeBgBrush, LBadgeTxtBrush, LCloseHoverBrush: TGPSolidBrush;
  LClosePen: TGPPen;
  LBadgePath: TGPGraphicsPath;
  LFontStyle: Integer;
  LIconReserve, LCloseReserve, LBadgeW, LBadgeH, LTextW, LContentTotal: Integer;
  LCurX, LAvailTextW, LMaxRight: Integer;
  LTextRect, LBadgeRect: TGPRectF;
  LCX, LCY, LOff: Single;
begin
  LPage := AItem.Page;

  if not LPage.TabEnabled then
  begin
    LTextColor := FTabTextColor;
    LAlpha := 115;
  end
  else if AIsActive then
  begin
    LTextColor := GetEffectiveActiveTextColor;
    LAlpha := 255;
  end
  else
  begin
    LTextColor := FTabTextColor;
    LAlpha := 255;
  end;

  if AItem.HasIcon then
    LIconReserve := (AItem.IconRect.Right - AItem.IconRect.Left) + 6
  else
    LIconReserve := 0;

  if AItem.HasClose then
    LCloseReserve := 24
  else
    LCloseReserve := 0;

  if LPage.BadgeText <> '' then
  begin
    LBadgeW := Max(20, MeasureTextWidth(LPage.BadgeText, True, -2) + 12);
    LBadgeH := 18;
  end
  else
  begin
    LBadgeW := 0;
    LBadgeH := 0;
  end;

  LTextW := MeasureTextWidth(LPage.Caption, AIsActive);
  LContentTotal := LIconReserve + LTextW;
  if LBadgeW > 0 then
    Inc(LContentTotal, 8 + LBadgeW);

  if IsVertical and (FTabStyle = tsSidebar) then
    LCurX := AItem.TabRect.Left + FTabPaddingX + LIconReserve
  else
    LCurX := AItem.TabRect.Left +
      Max(FTabPaddingX, ((AItem.TabRect.Right - AItem.TabRect.Left) - LCloseReserve - LContentTotal) div 2) +
      LIconReserve;

  LMaxRight := AItem.TabRect.Right - LCloseReserve - 6;
  if LBadgeW > 0 then
    LAvailTextW := Max(10, LMaxRight - LCurX - LBadgeW - 8)
  else
    LAvailTextW := Max(10, LMaxRight - LCurX);

  // Draw Caption
  LFontStyle := FontStyleRegular;
  if AIsActive or (fsBold in Font.Style) then
    LFontStyle := LFontStyle or FontStyleBold;
  if fsItalic in Font.Style then
    LFontStyle := LFontStyle or FontStyleItalic;

  LFontFamily := TGPFontFamily.Create(Font.Name);
  try
    if LFontFamily.GetLastStatus <> Ok then
    begin
      LFontFamily.Free;
      LFontFamily := TGPFontFamily.Create('Segoe UI');
    end;

    LFont := TGPFont.Create(LFontFamily, Max(8, Font.Size), LFontStyle, UnitPoint);
    try
      LFormat := TGPStringFormat.Create;
      try
        LFormat.SetAlignment(StringAlignmentNear);
        LFormat.SetLineAlignment(StringAlignmentCenter);
        LFormat.SetTrimming(StringTrimmingEllipsisCharacter);
        LFormat.SetFormatFlags(StringFormatFlagsNoWrap);

        LTextRect := MakeRect(
          Single(LCurX),
          Single(AItem.TabRect.Top),
          Single(Min(LAvailTextW, LTextW + 4)),
          Single(AItem.TabRect.Bottom - AItem.TabRect.Top)
        );

        LTextBrush := TGPSolidBrush.Create(ColorToGP(LTextColor, LAlpha));
        try
          AGraphics.DrawString(LPage.Caption, -1, LFont, LTextRect, LFormat, LTextBrush);
        finally
          LTextBrush.Free;
        end;

        // Draw Badge
        if (LBadgeW > 0) and ((LCurX + Min(LAvailTextW, LTextW) + 6 + LBadgeW) <= (AItem.TabRect.Right - LCloseReserve - 2)) then
        begin
          LBadgeRect := MakeRect(
            LCurX + Min(LAvailTextW, LTextW) + 6,
            AItem.TabRect.Top + ((AItem.TabRect.Bottom - AItem.TabRect.Top) - LBadgeH) / 2.0,
            LBadgeW,
            LBadgeH
          );

          LBadgePath := CreateRoundRectPath(LBadgeRect, LBadgeH / 2.0);
          try
            if AIsActive and (FTabStyle = tsPills) then
            begin
              LBadgeBgBrush := TGPSolidBrush.Create(MakeColor(55, 255, 255, 255));
              LBadgeTxtBrush := TGPSolidBrush.Create(ColorToGP(clWhite, LAlpha));
            end
            else
            begin
              LBadgeBgBrush := TGPSolidBrush.Create(ColorToGP(LPage.BadgeColor, LAlpha));
              LBadgeTxtBrush := TGPSolidBrush.Create(ColorToGP(LPage.BadgeTextColor, LAlpha));
            end;
            try
              AGraphics.FillPath(LBadgeBgBrush, LBadgePath);

              LBadgeFont := TGPFont.Create(LFontFamily, Max(7, Font.Size - 2), FontStyleBold, UnitPoint);
              try
                LFormat.SetAlignment(StringAlignmentCenter);
                AGraphics.DrawString(LPage.BadgeText, -1, LBadgeFont, LBadgeRect, LFormat, LBadgeTxtBrush);
              finally
                LBadgeFont.Free;
              end;
            finally
              LBadgeBgBrush.Free;
              LBadgeTxtBrush.Free;
            end;
          finally
            LBadgePath.Free;
          end;
        end;
      finally
        LFormat.Free;
      end;
    finally
      LFont.Free;
    end;
  finally
    LFontFamily.Free;
  end;

  // Draw Close Button ('x')
  if AItem.HasClose then
  begin
    if AIsCloseHovered and LPage.TabEnabled then
    begin
      if AIsActive and (FTabStyle = tsPills) then
        LCloseHoverBrush := TGPSolidBrush.Create(MakeColor(60, 255, 255, 255))
      else
        LCloseHoverBrush := TGPSolidBrush.Create(MakeColor(32, 24, 24, 27));
      try
        AGraphics.FillEllipse(LCloseHoverBrush,
          AItem.CloseRect.Left, AItem.CloseRect.Top,
          AItem.CloseRect.Right - AItem.CloseRect.Left,
          AItem.CloseRect.Bottom - AItem.CloseRect.Top);
      finally
        LCloseHoverBrush.Free;
      end;
    end;

    LCX := (AItem.CloseRect.Left + AItem.CloseRect.Right) / 2.0;
    LCY := (AItem.CloseRect.Top + AItem.CloseRect.Bottom) / 2.0;
    LOff := 3.4;

    if AIsActive and (FTabStyle = tsPills) then
      LClosePen := TGPPen.Create(ColorToGP(clWhite, LAlpha), 1.4)
    else if AIsCloseHovered then
      LClosePen := TGPPen.Create(ColorToGP(FLUI_COLOR_ZINC_900, LAlpha), 1.5)
    else
      LClosePen := TGPPen.Create(ColorToGP(FTabTextColor, LAlpha), 1.3);
    try
      LClosePen.SetStartCap(LineCapRound);
      LClosePen.SetEndCap(LineCapRound);
      AGraphics.DrawLine(LClosePen, LCX - LOff, LCY - LOff, LCX + LOff, LCY + LOff);
      AGraphics.DrawLine(LClosePen, LCX + LOff, LCY - LOff, LCX - LOff, LCY + LOff);
    finally
      LClosePen.Free;
    end;
  end;
end;

procedure TFluiPageControl.PaintScrollButton(AGraphics: TGPGraphics;
  const ARect: TRect; AIsNext, AEnabled, AHovered: Boolean);
var
  LRF: TGPRectF;
  LPath: TGPGraphicsPath;
  LBrush: TGPSolidBrush;
  LPen: TGPPen;
  LCX, LCY: Single;
  LAlpha: Byte;
begin
  if (ARect.Right <= ARect.Left) or (ARect.Bottom <= ARect.Top) then
    Exit;

  LRF := MakeRect(ARect.Left + 0.5, ARect.Top + 0.5,
    (ARect.Right - ARect.Left) - 1.0, (ARect.Bottom - ARect.Top) - 1.0);
  LPath := CreateRoundRectPath(LRF, 6.0);
  try
    if AHovered and AEnabled then
      LBrush := TGPSolidBrush.Create(ColorToGP(FHoverTabColor))
    else
      LBrush := TGPSolidBrush.Create(ColorToGP(FContentColor, 220));
    try
      AGraphics.FillPath(LBrush, LPath);
    finally
      LBrush.Free;
    end;

    LPen := TGPPen.Create(ColorToGP(FBorderColor), 1.0);
    try
      AGraphics.DrawPath(LPen, LPath);
    finally
      LPen.Free;
    end;
  finally
    LPath.Free;
  end;

  if AEnabled then
    LAlpha := 255
  else
    LAlpha := 80;

  LCX := (ARect.Left + ARect.Right) / 2.0;
  LCY := (ARect.Top + ARect.Bottom) / 2.0;

  LPen := TGPPen.Create(ColorToGP(FLUI_COLOR_ZINC_900, LAlpha), 1.6);
  try
    LPen.SetStartCap(LineCapRound);
    LPen.SetEndCap(LineCapRound);
    LPen.SetLineJoin(LineJoinRound);
    if IsVertical then
    begin
      if AIsNext then
      begin
        // Down chevron
        AGraphics.DrawLine(LPen, LCX - 4.0, LCY - 1.5, LCX, LCY + 2.5);
        AGraphics.DrawLine(LPen, LCX, LCY + 2.5, LCX + 4.0, LCY - 1.5);
      end
      else
      begin
        // Up chevron
        AGraphics.DrawLine(LPen, LCX - 4.0, LCY + 1.5, LCX, LCY - 2.5);
        AGraphics.DrawLine(LPen, LCX, LCY - 2.5, LCX + 4.0, LCY + 1.5);
      end;
    end
    else
    begin
      if AIsNext then
      begin
        // Right chevron '>'
        AGraphics.DrawLine(LPen, LCX - 1.5, LCY - 4.0, LCX + 2.5, LCY);
        AGraphics.DrawLine(LPen, LCX + 2.5, LCY, LCX - 1.5, LCY + 4.0);
      end
      else
      begin
        // Left chevron '<'
        AGraphics.DrawLine(LPen, LCX + 1.5, LCY - 4.0, LCX - 2.5, LCY);
        AGraphics.DrawLine(LPen, LCX - 2.5, LCY, LCX + 1.5, LCY + 4.0);
      end;
    end;
  finally
    LPen.Free;
  end;
end;

procedure TFluiPageControl.PaintAddButton(AGraphics: TGPGraphics;
  const ARect: TRect; AHovered: Boolean);
var
  LRF: TGPRectF;
  LPath: TGPGraphicsPath;
  LBrush: TGPSolidBrush;
  LPen: TGPPen;
  LCX, LCY, LArm: Single;
begin
  if (ARect.Right <= ARect.Left) or (ARect.Bottom <= ARect.Top) then
    Exit;

  LRF := MakeRect(ARect.Left + 0.5, ARect.Top + 0.5,
    (ARect.Right - ARect.Left) - 1.0, (ARect.Bottom - ARect.Top) - 1.0);
  LPath := CreateRoundRectPath(LRF, 6.0);
  try
    if AHovered then
      LBrush := TGPSolidBrush.Create(ColorToGP(BlendColor(FIndicatorColor, clWhite, 0.14)))
    else
      LBrush := TGPSolidBrush.Create(ColorToGP(FHoverTabColor, 200));
    try
      AGraphics.FillPath(LBrush, LPath);
    finally
      LBrush.Free;
    end;

    if AHovered then
      LPen := TGPPen.Create(ColorToGP(FIndicatorColor), 1.0)
    else
      LPen := TGPPen.Create(ColorToGP(FBorderColor), 1.0);
    try
      AGraphics.DrawPath(LPen, LPath);
    finally
      LPen.Free;
    end;
  finally
    LPath.Free;
  end;

  LCX := (ARect.Left + ARect.Right) / 2.0;
  LCY := (ARect.Top + ARect.Bottom) / 2.0;
  LArm := 4.5;

  if AHovered then
    LPen := TGPPen.Create(ColorToGP(FIndicatorColor), 1.8)
  else
    LPen := TGPPen.Create(ColorToGP(FTabTextColor), 1.6);
  try
    LPen.SetStartCap(LineCapRound);
    LPen.SetEndCap(LineCapRound);
    AGraphics.DrawLine(LPen, LCX - LArm, LCY, LCX + LArm, LCY);
    AGraphics.DrawLine(LPen, LCX, LCY - LArm, LCX, LCY + LArm);
  finally
    LPen.Free;
  end;
end;

procedure TFluiPageControl.PaintTabIconsVCL;
var
  I: Integer;
  LSaveDC: Integer;
  LPage: TFluiTabSheet;
  LItem: TFluiTabLayoutItem;
begin
  if Length(FLayoutItems) = 0 then
    Exit;

  LSaveDC := SaveDC(Canvas.Handle);
  try
    IntersectClipRect(Canvas.Handle,
      FScrollViewportRect.Left, FScrollViewportRect.Top,
      FScrollViewportRect.Right, FScrollViewportRect.Bottom);

    for I := 0 to Length(FLayoutItems) - 1 do
    begin
      LItem := FLayoutItems[I];
      if not LItem.HasIcon then
        Continue;

      LPage := LItem.Page;
      if Assigned(LPage.Icon) and Assigned(LPage.Icon.Graphic) and (not LPage.Icon.Graphic.Empty) then
      begin
        Canvas.StretchDraw(LItem.IconRect, LPage.Icon.Graphic);
      end
      else if Assigned(FImages) and (LPage.ImageIndex >= 0) and (LPage.ImageIndex < FImages.Count) then
      begin
        FImages.Draw(Canvas, LItem.IconRect.Left, LItem.IconRect.Top,
          LPage.ImageIndex, LPage.TabEnabled);
      end;
    end;
  finally
    RestoreDC(Canvas.Handle, LSaveDC);
  end;
end;

procedure TFluiPageControl.Paint;
var
  LGraphics: TGPGraphics;
  LBgBrush: TGPSolidBrush;
  LSepPen: TGPPen;
  LClipRect: TGPRect;
  I, LActiveLayoutIdx, LSeamPad: Integer;
  LItem: TFluiTabLayoutItem;
  LIsHovered, LIsCloseHovered: Boolean;
  LNextIsActive, LNextIsHovered: Boolean;
  LSepPos: Single;
begin
  if FLayoutDirty then
    UpdateLayout(False);

  LGraphics := TGPGraphics.Create(Canvas.Handle);
  try
    LGraphics.SetSmoothingMode(SmoothingModeAntiAlias);
    LGraphics.SetPixelOffsetMode(PixelOffsetModeHighQuality);
    LGraphics.SetTextRenderingHint(TextRenderingHintClearTypeGridFit);

    // 1. Fill overall control background
    LBgBrush := TGPSolidBrush.Create(ColorToGP(Color));
    try
      LGraphics.FillRectangle(LBgBrush, 0, 0, Width, Height);
    finally
      LBgBrush.Free;
    end;

    // 2. Paint tab bar background (track, folder strip, sidebar rail, underline divider)
    PaintTabBarBackground(LGraphics);

    // 3. Paint content area (drawn before tabs so tsCard / tsFolder can seamlessly bridge the seam!)
    PaintContentArea(LGraphics);

    // 4. Clip tab items to scroll viewport (expanding perpendicular edge for seamless card/folder seam)
    LSeamPad := Max(FBorderWidth, 1) + 4;
    if IsVertical then
    begin
      LClipRect.X := FScrollViewportRect.Left - LSeamPad;
      LClipRect.Y := FScrollViewportRect.Top;
      LClipRect.Width := Max(0, (FScrollViewportRect.Right - FScrollViewportRect.Left) + LSeamPad * 2);
      LClipRect.Height := Max(0, FScrollViewportRect.Bottom - FScrollViewportRect.Top);
    end
    else
    begin
      LClipRect.X := FScrollViewportRect.Left;
      LClipRect.Y := FScrollViewportRect.Top - LSeamPad;
      LClipRect.Width := Max(0, FScrollViewportRect.Right - FScrollViewportRect.Left);
      LClipRect.Height := Max(0, (FScrollViewportRect.Bottom - FScrollViewportRect.Top) + LSeamPad * 2);
    end;
    LGraphics.SetClip(LClipRect);

    // 4a. For tsPills and tsSegmented, paint the sliding pill indicator BEHIND the text
    if FTabStyle in [tsPills, tsSegmented] then
      PaintFloatingIndicator(LGraphics);

    // 4b. Paint inactive tabs first (with subtle folder dividers between adjacent inactive tabs)
    LActiveLayoutIdx := -1;
    for I := 0 to Length(FLayoutItems) - 1 do
    begin
      LItem := FLayoutItems[I];
      if LItem.Page = FActivePage then
      begin
        LActiveLayoutIdx := I;
        Continue;
      end;
      LIsHovered := (FHoveredTabIndex = LItem.PageIndex);
      LIsCloseHovered := (FHoveredCloseIndex = LItem.PageIndex);
      PaintTabItem(LGraphics, LItem, False, LIsHovered, LIsCloseHovered);

      if (FTabStyle = tsFolder) and (I < Length(FLayoutItems) - 1) and (not LIsHovered) then
      begin
        LNextIsActive := (FLayoutItems[I + 1].Page = FActivePage);
        LNextIsHovered := (FHoveredTabIndex = FLayoutItems[I + 1].PageIndex);
        if (not LNextIsActive) and (not LNextIsHovered) then
        begin
          LSepPen := TGPPen.Create(ColorToGP(FBorderColor, 200), 1.0);
          try
            if IsVertical then
            begin
              LSepPos := LItem.TabRect.Bottom + FTabSpacing / 2.0;
              LGraphics.DrawLine(LSepPen, LItem.TabRect.Left + 10, LSepPos, LItem.TabRect.Right - 10, LSepPos);
            end
            else
            begin
              LSepPos := LItem.TabRect.Right + FTabSpacing / 2.0;
              LGraphics.DrawLine(LSepPen, LSepPos, LItem.TabRect.Top + 8, LSepPos, LItem.TabRect.Bottom - 8);
            end;
          finally
            LSepPen.Free;
          end;
        end;
      end;
    end;

    // 4c. Paint active tab on top (crucial for tsCard and tsFolder curved shoulders!)
    if LActiveLayoutIdx >= 0 then
    begin
      LItem := FLayoutItems[LActiveLayoutIdx];
      LIsHovered := (FHoveredTabIndex = LItem.PageIndex);
      LIsCloseHovered := (FHoveredCloseIndex = LItem.PageIndex);
      PaintTabItem(LGraphics, LItem, True, LIsHovered, LIsCloseHovered);
    end;

    // 4d. For tsUnderline and tsSidebar, paint the sliding accent bar ON TOP
    if FTabStyle in [tsUnderline, tsSidebar] then
      PaintFloatingIndicator(LGraphics);

    // 5. Reset clip and paint scroll arrows & add button
    LGraphics.ResetClip;

    if FOverflowing then
    begin
      PaintScrollButton(LGraphics, FScrollPrevRect, False, FScrollOffset > 0, FHoveredScrollPrev);
      PaintScrollButton(LGraphics, FScrollNextRect, True, FScrollOffset < FMaxScrollOffset, FHoveredScrollNext);
    end;

    if FShowAddButton then
      PaintAddButton(LGraphics, FAddButtonRect, FHoveredAddBtn);
  finally
    LGraphics.Free;
  end;

  // 6. Draw VCL ImageList / TPicture icons cleanly after releasing GDI+ HDC lock
  PaintTabIconsVCL;
end;

end.
