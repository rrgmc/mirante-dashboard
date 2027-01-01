# Design

## The parts

| Part | What it does |
|---|---|
| `DashboardPage` | One dashboard, shown. It follows the store. It can move whole to another window. It has the commands to maximize a panel, to move the focus between panels and to change the tab. |
| `DashboardTabBar` | The row of dashboards, and of other pages that the app shows beside them. Its menu offers only the commands whose signal the app has connected. |
| `EditBar` | The bar above a dashboard while its layout is edited. The app adds the buttons. |
| `PanelTypePopup` | The list of panel types, to click or to drag from. |
| `DashboardDialog` | The name and the color of a dashboard. |
| `DashboardStore` | The dashboards and their files, with undo and redo. Every change is made here, and the windows follow its signals. |
| `LayoutEditor` | Turns menus and drops into edits of a layout. One serves all windows, so a panel can be dragged from one into another. |
| `LockState` | Which dashboard is being edited. At most one is. |
| `DashboardDisplay` | What holds for all dashboards at once: a quick filter, whether title bars show, and the key that the tooltip of the maximize button names. |
| `PanelRegistry` | The kinds of panel that the app has. |
| `DashboardRules` | What only the app knows of saved settings. |

`DashboardServices` holds references to the objects that are shared. The app makes one of each, and they outlive its windows.

## Panels

- A **`PanelType`** is one kind of panel: its ID, name, icon and first settings. There is one object of it in the program.
- A **`PanelWidget`** is the content of one cell. It lives as long as its panel is shown, also when the layout changes or its dashboard moves to another window.
- **The settings** are one JSON object that only the panel understands. It reports a change with `settingsChanged()`, and the library saves them.
- **A filter** of a dashboard, and the quick filter, are JSON too. The library only passes them on to the panels.
- **A type that the app no longer has** shows a message. Its settings stay in the file.

## Layout

A layout is a tree of splits, tab groups and cells, in any combination. A cell holds one panel or is empty.

- **Locked by default.** The app turns editing on for one dashboard. Splits can be resized while it is locked.
- **Dragging.** A cell is dragged by its header, a tab by its tab. On the cell under the cursor, an edge splits it on that side, and the center makes a tab or fills an empty cell. Held over the tab of a dashboard, a drag opens that dashboard.
- **Only within one program.** Two apps with this library share the format of a drag, so it names the process that started it, and others refuse it.
- **Undo** brings back where the panels were, not their settings.

## Keys

The library listens for no keys of its own, as they could clash with those of the app. The app makes the shortcuts and calls `toggleMaximized()`, `moveFocus()` and `switchTab()` of the `DashboardPage` in sight, as the example does. It tells `DashboardDisplay::setMaximizeKey()` which key maximizes a panel. Without that, the tooltip names none.

## What the app keeps

The library never opens a folder that the app did not name, and the app gives the function that makes it, so it decides who can read it. Which tabs are open, where windows are, and detached windows are the app's too.

## The look

`AppStyle` changes the style of the system in places, and the widgets are drawn for it: set it with `QApplication::setStyle()`. Where `macLook()` is true, on macOS, it follows the conventions there.
