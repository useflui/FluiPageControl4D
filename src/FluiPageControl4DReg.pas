unit FluiPageControl4DReg;

{ Suporte em tempo de projeto (IDE) do FluiPageControl4D.
  Adiciona ao menu de contexto do componente (e do Structure) as opções
  para criar, excluir e navegar entre as páginas. }

interface

uses
  System.SysUtils, System.Classes, DesignIntf, DesignEditors, DesignMenus,
  FluiPageControl4D;

type
  TFluiPageControlEditor = class(TComponentEditor)
  private
    function GetPageControl: TFluiPageControl;
  public
    function GetVerbCount: Integer; override;
    function GetVerb(Index: Integer): string; override;
    procedure PrepareItem(Index: Integer; const AItem: IMenuItem); override;
    procedure ExecuteVerb(Index: Integer); override;
  end;

procedure Register;

implementation

{ TFluiPageControlEditor }

function TFluiPageControlEditor.GetPageControl: TFluiPageControl;
begin
  if Component is TFluiPageControl then
    Result := TFluiPageControl(Component)
  else if Component is TFluiTabSheet then
    Result := TFluiTabSheet(Component).PageControl
  else
    Result := nil;
end;

function TFluiPageControlEditor.GetVerbCount: Integer;
begin
  Result := 4;
end;

function TFluiPageControlEditor.GetVerb(Index: Integer): string;
begin
  case Index of
    0: Result := 'Nova página';
    1: Result := 'Página anterior';
    2: Result := 'Próxima página';
    3: Result := 'Excluir página';
  else
    Result := '';
  end;
end;

procedure TFluiPageControlEditor.PrepareItem(Index: Integer; const AItem: IMenuItem);
var
  LPC: TFluiPageControl;
begin
  inherited PrepareItem(Index, AItem);
  LPC := GetPageControl;
  case Index of
    1, 2: AItem.Enabled := (LPC <> nil) and (LPC.PageCount > 1);
    3:    AItem.Enabled := (LPC <> nil) and (LPC.ActivePage <> nil);
  end;
end;

procedure TFluiPageControlEditor.ExecuteVerb(Index: Integer);
var
  LPC: TFluiPageControl;
  LPage: TFluiTabSheet;
begin
  LPC := GetPageControl;
  if LPC = nil then
    Exit;

  case Index of
    0:
      begin
        LPage := LPC.AddPage;
        LPage.Name := Designer.UniqueName('FluiTabSheet');
        LPC.ActivePage := LPage;
        Designer.SelectComponent(LPage);
        Designer.Modified;
      end;
    1, 2:
      begin
        LPC.SelectNextPage(Index = 2);
        if LPC.ActivePage <> nil then
          Designer.SelectComponent(LPC.ActivePage);
        Designer.Modified;
      end;
    3:
      if LPC.ActivePage <> nil then
      begin
        LPage := LPC.ActivePage;
        Designer.SelectComponent(LPC);
        LPC.RemovePage(LPage);
        Designer.Modified;
      end;
  end;
end;

procedure Register;
begin
  RegisterComponents('FLUI', [TFluiPageControl, TFluiTabSheet]);
  RegisterComponentEditor(TFluiPageControl, TFluiPageControlEditor);
  RegisterComponentEditor(TFluiTabSheet, TFluiPageControlEditor);
end;

end.
