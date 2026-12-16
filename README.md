<p align="center">
  <img src="assets/FLUI-logo.png" alt="FLUI PageControl 4D Logo" width="280">
</p>

<h1 align="center">FluiPageControl4D</h1>

<p align="center">
  <strong>Componente moderno de abas e páginas (PageControl) para Delphi VCL com renderização GDI+ nativa, 7 estilos visuais distintos, animação suave em 60fps, badges, ícones, botões de fechar/adicionar e overflow automático.</strong>
</p>

<p align="center">
  <img src="https://img.shields.io/badge/Delphi-VCL-red.svg" alt="Delphi VCL">
  <img src="https://img.shields.io/badge/Render-GDI%2B%20Anti--Aliasing-blue.svg" alt="GDI+">
  <img src="https://img.shields.io/badge/Styles-7%20Modern%20Tab%20Styles-blueviolet.svg" alt="7 Tab Styles">
  <img src="https://img.shields.io/badge/License-MIT-green.svg" alt="License">
  <img src="https://img.shields.io/badge/Platform-Windows-lightgrey.svg" alt="Windows">
</p>

---

## 🌟 Destaques e Recursos

- 🎨 **7 Estilos Visuais Distintos (`TFluiTabStyle`):**
  - `tsUnderline`: barra indicadora inferior/lateral limpa com linha divisória sutil e animação deslizante suave.
  - `tsPills`: abas em pílulas arredondadas (aba ativa preenchida com cor de destaque, inativas transparentes com hover suave).
  - `tsSegmented`: controle segmentado no padrão iOS / shadcn (abas dentro de uma trilha arredondada, aba ativa branca elevada com sombra suave e deslize animado).
  - `tsCard`: abas clássicas em cartão moderno mescladas perfeitamente à borda arredondada do container de conteúdo.
  - `tsBordered`: abas em formato de botões contornados com borda e preenchimento de destaque na aba ativa.
  - `tsSidebar`: rail de navegação lateral ou horizontal com fundo hover suave e barra lateral/superior de destaque.
  - `tsFolder`: abas estilo navegador Chrome com ombros curvos desenhados com curvas Bézier em GDI+ (`AddBezier`).
- 📐 **Posicionamento e Alinhamento Flexíveis:** Suporte completo às 4 posições (`tpTop`, `tpBottom`, `tpLeft`, `tpRight`) e 4 modos de alinhamento (`taLeft`, `taCenter`, `taRight`, `taFullWidth`).
- ✨ **Animação Fluida em 60fps (`AnimateIndicator`):** Deslize ease-out do indicador e das pílulas ativas via `TTimer`, protegido contra execução em tempo de design (`csDesigning`).
- 🏷️ **Badges, Ícones e Botões Dinâmicos:** Cada `TFluiTabSheet` suporta `BadgeText`, `BadgeColor`, `BadgeTextColor`, `ImageIndex` (via `Images: TCustomImageList`), `Icon: TPicture` e `Closable`.
- ➕ **Botão `+` e Scroll Automático de Overflow:** Suporte a botão de adicionar aba (`ShowAddButton`), botões individuais de fechar (`ShowCloseButtons`), setas automáticas de rolagem (`<` / `>`) quando o total de abas excede a largura disponível e rolagem via roda do mouse.
- ⌨️ **Navegação por Teclado e Container VCL Completo:** Navegação nativa via `Left`, `Right`, `Up`, `Down`, `Home` e `End`, além de suporte completo a DFM streaming (`ReadState`, `SetParent`, `GetChildren`, `AdjustClientRect`, `AlignControls`, `ShowControl`).
- 🪶 **Zero Dependências Externas:** 100% Delphi VCL + GDI+ nativo do Windows (`Winapi.GDIPAPI`, `Winapi.GDIPOBJ`).

---

## 📦 Instalação

1. Abra o Delphi IDE.
2. Abra o pacote de execução `FluiPageControl4D.dpk` e clique em **Build** (ou `Shift + F9`).
3. Abra o pacote de design `FluiPageControl4DDesign.dpk`, clique em **Build** e depois em **Install**.
4. Os componentes `TFluiPageControl` e `TFluiTabSheet` serão registrados na paleta de componentes sob a categoria **FLUI**.
5. Adicione o caminho da pasta `src` ao **Library Path** do Delphi:
   - Acesse **Tools > Options > Language > Delphi > Library**.
   - Em **Selected Platform** (32-bit Windows / 64-bit Windows), adicione o caminho da pasta `...\FluiPageControl4D\src` ao campo **Library Path**.

### Criando páginas em tempo de projeto

Com o pacote de design instalado, clique com o botão direito no `TFluiPageControl` (no formulário ou na janela **Structure**) e use:

- **Nova página**: cria um `TFluiTabSheet` e o seleciona.
- **Página anterior** / **Próxima página**: navega entre as páginas.
- **Excluir página**: remove a página ativa.

---

## 📋 Propriedades do Componente

### 🎨 `TFluiPageControl` — Estilo, Layout e Aparência

| Propriedade | Tipo | Padrão | Descrição |
| :--- | :--- | :--- | :--- |
| `TabStyle` | `TFluiTabStyle` | `tsUnderline` | Estilo visual das abas (`tsUnderline`, `tsPills`, `tsSegmented`, `tsCard`, `tsBordered`, `tsSidebar`, `tsFolder`). |
| `TabPosition` | `TFluiTabPosition` | `tpTop` | Posição da barra de abas (`tpTop`, `tpBottom`, `tpLeft`, `tpRight`). |
| `TabAlignment` | `TFluiTabAlignment` | `taLeft` | Alinhamento das abas (`taLeft`, `taCenter`, `taRight`, `taFullWidth`). |
| `TabHeight` | `Integer` | `40` | Altura da barra/abas em pixels. |
| `TabWidth` | `Integer` | `0` | Largura fixa da aba (`0` = largura automática baseada no conteúdo; `>0` = largura fixa). |
| `TabSpacing` | `Integer` | `4` | Espaçamento em pixels entre abas adjacentes. |
| `TabPaddingX` | `Integer` | `14` | Espaçamento interno horizontal de cada aba. |
| `Rounding` | `Integer` | `10` | Raio de arredondamento dos cantos do container de conteúdo. |
| `TabRounding` | `Integer` | `8` | Raio de arredondamento individual de cada aba. |
| `BorderColor` | `TColor` | `$00E7E4E4` | Cor da borda do container e das abas (Zinc-200). |
| `BorderWidth` | `Integer` | `1` | Espessura da borda em pixels. |
| `ShowContentBorder` | `Boolean` | `True` | Exibe ou oculta a borda ao redor da área de conteúdo. |
| `ContentColor` | `TColor` | `clWhite` | Cor de fundo da área de conteúdo e das páginas filhas. |
| `IndicatorHeight` | `Integer` | `3` | Espessura da barra indicadora ativa em pixels. |
| `IndicatorColor` | `TColor` | `$00EB6325` | Cor de destaque principal do indicador e da aba ativa (Blue-600). |
| `AnimateIndicator` | `Boolean` | `True` | Ativa a animação suave (60fps ease-out) ao alternar de aba. |
| `ShowCloseButtons` | `Boolean` | `False` | Exibe o botão `×` para fechar abas com `Closable = True`. |
| `ShowAddButton` | `Boolean` | `False` | Exibe o botão `+` para criação dinâmica de novas abas. |
| `Images` | `TCustomImageList` | `nil` | Lista de imagens vinculada ao `ImageIndex` de cada `TFluiTabSheet`. |
| `ActivePage` | `TFluiTabSheet` | `nil` | Referência para a página atualmente ativa. |
| `ActivePageIndex` | `Integer` | `-1` | Índice da página ativa na coleção `Pages`. |

---

### 📄 `TFluiTabSheet` — Propriedades por Aba

| Propriedade | Tipo | Padrão | Descrição |
| :--- | :--- | :--- | :--- |
| `Caption` | `TCaption` | `''` | Título exibido na aba. |
| `PageControl` | `TFluiPageControl` | `nil` | Referência ao `TFluiPageControl` proprietário da aba. |
| `PageIndex` | `Integer` | `-1` | Posição/ordem da aba dentro do `TFluiPageControl`. |
| `TabVisible` | `Boolean` | `True` | Controla se a aba aparece na barra de abas. |
| `TabEnabled` | `Boolean` | `True` | Permite habilitar ou desabilitar a interação com a aba. |
| `BadgeText` | `string` | `''` | Texto curto exibido em formato de pílula/badge ao lado do título (ex: `'12'`, `'Live'`, `'Novo'`). |
| `BadgeColor` | `TColor` | `$00EB6325` | Cor de fundo do badge (Blue-600). |
| `BadgeTextColor` | `TColor` | `clWhite` | Cor do texto do badge. |
| `Closable` | `Boolean` | `True` | Define se a aba pode exibir o botão de fechar quando `ShowCloseButtons = True`. |
| `ImageIndex` | `TImageIndex` | `-1` | Índice do ícone em `PageControl.Images`. |
| `Icon` | `TPicture` | `nil` | Imagem personalizada direta (PNG, BMP, JPG, GIF) com prioridade sobre `ImageIndex`. |

---

### 🔔 Eventos e Métodos Principais

| Membro | Assinatura | Descrição |
| :--- | :--- | :--- |
| `OnChanging` | `procedure(Sender: TObject; NewPage: TFluiTabSheet; var AllowChange: Boolean)` | Disparado antes da troca de aba; permite cancelar a navegação definindo `AllowChange := False`. |
| `OnChange` | `TNotifyEvent` | Disparado após a alteração efetiva da aba ativa. |
| `OnTabClose` | `procedure(Sender: TObject; Page: TFluiTabSheet; var CanClose: Boolean)` | Disparado ao clicar no `×` de uma aba; permite cancelar o fechamento com `CanClose := False`. |
| `OnAddTabClick` | `TNotifyEvent` | Disparado ao clicar no botão `+` da barra de abas. |
| `AddPage` | `function AddPage(const ACaption: string = ''): TFluiTabSheet` | Cria e adiciona dinamicamente uma nova página ao controle. |
| `RemovePage` | `procedure RemovePage(AIndex: Integer)` / `RemovePage(APage: TFluiTabSheet)` | Remove e libera uma página existente com atualização automática da aba ativa. |
| `SelectNextPage` | `procedure SelectNextPage(GoForward: Boolean; CheckTabVisible: Boolean = True)` | Seleciona a próxima aba (ou anterior) visível e habilitada. |

---

## 🧩 Tipos e Enumeradores

```pascal
type
  TFluiTabStyle = (
    tsUnderline,  // Barra indicadora inferior/lateral com divisória limpa
    tsPills,      // Pílulas arredondadas preenchidas com hover suave
    tsSegmented,  // Controle segmentado estilo iOS / shadcn com trilha e elevação
    tsCard,       // Abas em cartão mescladas à borda do container
    tsBordered,   // Abas em botões com contorno e destaque ativo
    tsSidebar,    // Navegação estilo rail lateral/horizontal com barra de destaque
    tsFolder      // Abas estilo Chrome com ombros curvos Bézier em GDI+
  );

  TFluiTabPosition = (tpTop, tpBottom, tpLeft, tpRight);

  TFluiTabAlignment = (taLeft, taCenter, taRight, taFullWidth);
```

---

## 💻 Exemplo de Uso via Código

```pascal
uses
  FluiPageControl4D, Vcl.Graphics;

procedure TFormPrincipal.ConfigurarPageControl;
var
  LAba: TFluiTabSheet;
begin
  FluiPageControl.TabStyle := tsSegmented;
  FluiPageControl.TabPosition := tpTop;
  FluiPageControl.TabAlignment := taLeft;
  FluiPageControl.TabHeight := 40;
  FluiPageControl.IndicatorColor := FLUI_COLOR_BLUE_600;
  FluiPageControl.AnimateIndicator := True;
  FluiPageControl.ShowCloseButtons := True;
  FluiPageControl.ShowAddButton := True;

  LAba := FluiPageControl.AddPage('Dashboard');
  LAba.Closable := False;

  LAba := FluiPageControl.AddPage('Notificações');
  LAba.BadgeText := '12';
  LAba.BadgeColor := FLUI_COLOR_EMERALD;
  LAba.BadgeTextColor := clWhite;

  FluiPageControl.ActivePageIndex := 0;
end;
```

---

## 🖥️ Projeto Demo

<p align="center">
  <img src="assets/demo-preview.png" alt="Demonstração interativa do FluiPageControl4D" width="820">
</p>

O repositório inclui um projeto de demonstração interativo completo dentro da pasta [`demo/`](demo/):

- Alternância em tempo real entre todos os **7 estilos** (`tsUnderline`, `tsPills`, `tsSegmented`, `tsCard`, `tsBordered`, `tsSidebar`, `tsFolder`).
- Teste dinâmico das **4 posições** (`tpTop`, `tpBottom`, `tpLeft`, `tpRight`) e **4 alinhamentos** (`taLeft`, `taCenter`, `taRight`, `taFullWidth`).
- Controles ao vivo para `ShowCloseButtons`, `ShowAddButton`, `AnimateIndicator`, `ShowContentBorder`, ícones (`TImageList`), badges, dimensões e cores de destaque.
- Criação dinâmica de abas (`+ Nova Aba` e `+5 Overflow`) e log ao vivo dos eventos `OnChanging`, `OnChange`, `OnTabClose` e `OnAddTabClick`.

Para compilar via linha de comando (Delphi 10.3 Rio):

```bat
brcc32 -foFluiPageControl4D.res FluiPageControl4D.rc
dcc32 -B -Q -N0build -LEbuild -LNbuild FluiPageControl4D.dpk
brcc32 -fodemo\DemoPageControl.res demo\DemoPageControl.rc
dcc32 -B -Q -Usrc -Edemo\Win32\Debug -N0demo\Win32\Debug demo\DemoPageControl.dpr
```

---

## 🛠️ Tecnologias e Requisitos

- **Embarcadero Delphi:** Compatível com Delphi XE até Delphi 12 Athens (verificado em Delphi 10.3 Rio).
- **Framework:** VCL (Visual Component Library).
- **Bibliotecas Requeridas:** `rtl`, `vcl`, `vclimg`, `Winapi.GDIPOBJ`, `Winapi.GDIPAPI` (GDI+ nativo do Windows).

---

## 📄 Licença

Este projeto é disponibilizado sob a licença **MIT**. Sinta-se livre para usar, estudar, modificar e distribuir em seus projetos pessoais e comerciais.
