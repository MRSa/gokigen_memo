# Gokigen Memo User Manual

Gokigen Memo is a cross-platform application for creating and managing text memos. Its notebook-style editor with ruled lines gives you the feel of writing in a physical notebook, and it lets you manage multiple memos.

Supported platforms: **Android** (API 21+), **Web** (latest Chrome / Edge / Firefox), **Windows** (10+), **Linux** (Ubuntu 20.04+).

![Main screen (portrait layout)](../images/ss-memo01.png)

## Table of Contents

1. [Screen Layout](#1-screen-layout)
2. [Creating and Editing Memos](#2-creating-and-editing-memos)
3. [Memo List](#3-memo-list)
4. [Trash (Delete and Restore)](#4-trash-delete-and-restore)
5. [Import / Export](#5-import--export)
6. [Settings](#6-settings)
7. [Keyboard Shortcuts](#7-keyboard-shortcuts)
8. [Data Storage Locations](#8-data-storage-locations)
9. [Platform Examples](#9-platform-examples)
10. [FAQ](#10-faq)

---

## 1. Screen Layout

The main screen consists of the following elements:

| Area | Description |
|------|-------------|
| Title (dotted underline) | Title of the current memo. Click it or the pencil icon to open the "Edit Title" dialog |
| Pencil icon | Edit the title, subtitle, and description |
| Trash icon | Move the current memo to the Trash (with confirmation dialog) |
| + (New memo) | Create a new memo |
| List icon | Open the memo list dialog |
| Sort icon | Change the sort order of the memo list |
| Settings icon (⚙) | Open the settings screen |
| Editor body | Multi-line text input area with ruled lines |
| Bottom status bar | Left: current character count / limit (256,000 characters); Right: save status (e.g., "Saved") |

### Responsive Layout

- **Wide screens (width 600px or more)**: A collapsible "Memo List" panel is always shown on the left edge. Tap the tab at the edge of the panel to expand or collapse it.

![Main screen (landscape layout with list panel)](../images/ss-memo03.png)

- **Narrow screens (width less than 600px)**: The list panel is hidden. Tap the list icon in the AppBar to open the memo list as a dialog.

---

## 2. Creating and Editing Memos

### Creating a Memo

- Tap the **+ (New memo)** button in the AppBar to create a new memo and start editing it right away.
- On startup, the memo you edited last is displayed automatically. If no memos exist yet, a new memo is created automatically.

### Entering Memo Content

- The editor is a notebook-style input area with horizontal ruled lines. Your input is saved automatically.
- **Auto-save**: Content is saved automatically about 500ms after you stop typing. You do not need to save manually.
- **Character limit**: Each memo can hold up to **256,000 characters**. When you approach the limit, a warning dialog appears and suggests creating a new memo.
- **Undo / Redo**: `Ctrl+Z` (undo) and `Ctrl+Y` or `Ctrl+Shift+Z` (redo) are available.

### Editing Title, Subtitle, and Description

Click the title in the AppBar (with the dotted underline) or tap the pencil icon to open the "Edit Title" dialog. Enter the title (required), subtitle (optional), and description (optional), then confirm with "Update".

![Edit Title dialog](../images/ss-memo08.png)

---

## 3. Memo List

Tap the list icon in the AppBar, or use the panel on the left edge on wide screens, to view your memos.

![Memo list dialog](../images/ss-memo04.png)

Each memo card shows the **title**, **subtitle** (if any), **created date**, and **updated date** (yyyy-MM-dd HH:mm format). The memo currently being edited is highlighted in bold with an eye icon.

### Changing the Sort Order

Use the dropdown at the top of the list dialog (e.g., "By Updated") to change the sort order:

- Updated date, descending (default)
- Created date, descending
- By title (A-Z / gojuon order)

Your chosen sort order is preserved across app restarts.

![Sort order selection](../images/ss-memo07.png)

### Switching Memos

Tap a memo in the list to display it in the editor.

---

## 4. Trash (Delete and Restore)

Memos are deleted using a "soft delete" approach. Memos moved to the Trash remain there until you permanently delete or restore them.

### Moving to Trash

- Tap the trash icon on a memo card in the list, or the trash icon in the AppBar, to move the memo to the Trash after a confirmation dialog.
- Tap the header of the memo list dialog (the "Memo List (count)" title) to switch to the **Trash view**.

![Trash view](../images/ss-memo17.png)

### Restoring or Permanently Deleting from Trash

- Long-press a memo to open its menu, then choose "Restore" (with confirmation) or "Delete permanently" (with confirmation).

![Long-press menu for a trashed memo (Restore / Delete Permanently)](../images/ss-memo11.png)

- The toolbar in the Trash view includes **Empty Trash** (with confirmation) and **Switch to memo list** buttons.

### Confirmation Dialogs

Delete actions are protected by confirmation dialogs to prevent accidental loss.

![Confirmation dialogs (Move to Trash / Empty Trash)](../images/ss-memo12.png)

> **Note**: Memos that have been permanently deleted cannot be recovered.

---

## 5. Import / Export

From the import/export action in the AppBar, a dialog offers the following options:

![Import / Export dialog](../images/ss-memo06.png)

| Option | Description |
|--------|-------------|
| Export (JSON) | Exports the current memo as JSON (metadata + content) |
| Export (TXT) | Exports the current memo body as plain text (.txt) |
| Import | Imports JSON (Gokigen Memo format) or TXT files. Batch import of multiple files is supported |

- On import, the file name is automatically set as the **title**, and the file path as the **subtitle**.
- JSON format: `{ "version": 1, "title": "...", "subtitle": "...", "description": "...", "content": "...", "createdAt": "...", "updatedAt": "..." }`

---

## 6. Settings

Tap the settings icon (⚙) in the AppBar to open the settings screen.

![Settings screen](../images/ss-memo09.png)

With the theme set to Dark, the entire editor is displayed in a dark theme.

![Screen with the dark theme applied](../images/ss-memo13.png)

| Setting | Description |
|---------|-------------|
| Font Size | Slider from 10pt to 32pt (default: 16pt). Changes apply in real time while editing |
| Show Ruled Lines | Toggle the horizontal ruled lines in the editor on/off |
| Line Color | Choose the ruled line color (default: light blue) |
| Line Thickness | Choose 1px / 2px / 3px |
| Theme | Light / Dark / Follow system |
| Display Language | Japanese / English / Follow system |
| Reset All Settings | Restore all settings to their defaults |
| User Manual | Open the user manual (GitHub) in a browser, in the language matching the display language |
| Licenses | View third-party licenses |

---

## 7. Keyboard Shortcuts

| Shortcut | Action |
|----------|--------|
| `Ctrl+N` | Create a new memo |
| `Ctrl+F` | Search |
| `Ctrl+H` | Replace |
| `Ctrl+S` | Save manually |
| `Ctrl+Delete` | Delete memo (with confirmation dialog) |
| `Ctrl+=` / `Ctrl+-` | Increase / decrease font size |
| `Ctrl+Z` | Undo |
| `Ctrl+Y` / `Ctrl+Shift+Z` | Redo |

> **Note**: Search and replace logic is implemented, but the UI is currently hidden in this version and cannot be used.

---

## 8. Data Storage Locations

Memos are stored as follows depending on the platform:

| Platform | Memo DB (SQLite) | Settings & sort order |
|----------|------------------|-----------------------|
| Windows | `C:\Users\[user name]\Documents\gokigen_memo.sqlite` | `%APPDATA%\com.gokigen\gokigen_memo\shared_preferences.json` |
| Android | `/data/user/0/[package name]/app_flutter/gokigen_memo.sqlite` | Same directory |
| Web | Browser IndexedDB (DB name: `gokigen_memo`) | Browser localStorage |

---

## 9. Platform Examples

### Japanese UI (Windows, dark theme)

When the display language is set to Japanese, the app shows a Japanese UI like the following:

![Main screen in the Japanese UI (dark theme)](../images/ss-memo14.png)

### Android (Japanese UI)

The Android version uses the same layout. On narrow screens the list panel is hidden; open the memo list dialog from the list icon in the AppBar.

![Android main screen (Japanese UI)](../images/ss-memo15_ja.png)

### Android (English UI)

![Android main screen (English UI)](../images/ss-memo15_en.png)

## 10. FAQ

**Q. I deleted a memo by mistake. Can I get it back?**
A. Yes, from the Trash. Tap the header of the memo list dialog to switch to the Trash view, long-press the memo, and choose "Restore". Memos that were permanently deleted cannot be recovered.

**Q. What happens when I reach the character limit?**
A. Each memo can hold up to 256,000 characters. A warning dialog appears when you approach the limit; we recommend splitting long memos into separate ones.

**Q. How do I change the display language?**
A. Use "Display Language" in the settings screen to choose Japanese, English, or follow the system language.

**Q. Can I back up my data?**
A. Yes. Use JSON export to save memos (metadata and content) to a file, then import them on another device or environment.