# gokigen_memo 設計書

## 1. アーキテクチャ

### 1.1 全体構成

```
┌──────────────────────────────────────────────────────┐
│                    Presentation Layer                  │
│  screens/ (Home, Editor, MemoList, Settings)          │
│  widgets/ (RuledTextField, MemoCard, SearchBar, ...)  │
│  providers/ (MemoProvider, SettingsProvider, ...)     │
├──────────────────────────────────────────────────────┤
│                    Service Layer                       │
│  services/ (MemoService, SearchService,               │
│             ImportExportService, AutoSaveService,     │
│             UndoRedoService, EditorSearch,           │
│             MemoExporter)                             │
├──────────────────────────────────────────────────────┤
│                    Data Layer                          │
│  data/ (MemoDao, MemoRepository, SettingsRepository)  │
│  data/connection/ (conditional imports)               │
│  models/ (Memo, AppSettings)                          │
├──────────────────────────────────────────────────────┤
│                    Infrastructure                      │
│  drift (SQLite) / path_provider / intl                │
└──────────────────────────────────────────────────────┘
```

### 1.2 技術スタック

| 用途 | パッケージ | 備考 |
|------|----------|------|
| 状態管理 | provider | 軽量・学習コスト低い |
| データベース | drift + drift_dev | SQLite 抽象化、型安全 |
| パス解決 | path_provider | 各プラットフォーム対応 |
| i18n | flutter_localizations + intl | ARB ファイル |
| UUID | uuid | メモ ID 生成 |
| 日付 | intl | 日付フォーマット |
| ファイル選択 | file_picker | インポート/エクスポート |
| 色選択 | flutter_colorpicker | 罫線色設定 |
| UI | material_ui | Material 3 コンポーネント |

### 1.3 状態管理方針

- **Provider** を使用（Riverpod / Bloc は過剰と判断）
- `MemoProvider`: メモ一覧・現在表示メモの管理
- `SettingsProvider`: アプリ設定の管理
- `EditorProvider`: エディタ状態（フォントサイズ、検索状態、currentText、highlightRanges）の管理
- 各 Provider は Service 層を介して Data 層にアクセス

## 2. ファイル構造

```
lib/
├── main.dart                          # エントリポイント (~9行)
├── app.dart                           # MaterialApp 設定・Provider 構成 (~100行)
│
├── models/
│   ├── memo.dart                      # Memo エンティティ (~73行)
│   └── app_settings.dart              # AppSettings エンティティ (~64行)
│
├── data/
│   ├── app_database.dart              # Drift DB 定義 (~33行)
│   ├── memo_dao.dart                  # Memo DAO (~108行)
│   ├── memo_repository.dart           # Memo Repository・SortOrder 定義 (~90行)
│   ├── settings_repository.dart       # Settings Repository (~26行)
│   └── connection/
│       ├── connection.dart            # 条件付きインポート (~10行)
│       ├── native.dart                # ネイティブ DB (~16行)
│       ├── web.dart                   # Web DB (~24行)
│       └── unsupported.dart           # 未対応プラットフォーム (~4行)
│
├── services/
│   ├── memo_service.dart              # メモ CRUD ビジネスロジック (~89行)
│   ├── search_service.dart            # 検索/置換ロジック (~65行)
│   ├── import_export_service.dart     # インポート/エクスポート (~61行)
│   ├── memo_exporter.dart             # メモエクスポート (~25行)
│   ├── auto_save_service.dart         # 自動保存 (debounce) (~44行)
│   ├── undo_redo_service.dart         # Undo/Redo 履歴管理 (~68行)
│   └── editor_search.dart            # TextEditingController ブリッジ (~88行)
│
├── providers/
│   ├── memo_provider.dart             # メモ状態管理・並び順永続化 (~124行)
│   ├── settings_provider.dart         # 設定状態管理 (~23行)
│   └── editor_provider.dart           # エディタ状態管理 (~86行)
│
├── screens/
│   ├── home_screen.dart               # メイン画面 (~64行)
│   ├── home_title_bar.dart            # AppBar タイトル（ゴミ箱内メモ対応） (~77行)
│   ├── home_app_bar_actions.dart      # AppBar アクション群 (~67行)
│   ├── home_body.dart                 # 本文レイアウト (~28行)
│   ├── editor_screen.dart             # エディタ画面 (~114行)
│   ├── memo_list_screen.dart          # メモ一覧画面 (~121行)
│   └── settings_screen.dart           # 設定画面 (~84行)
│
├── widgets/
│   ├── ruled_text_field.dart          # 罫線付きテキストフィールド (~99行)
│   ├── ruled_line_painter.dart        # 罫線 CustomPainter (~36行)
│   ├── ruled_line_metrics.dart        # 罫線と文字のレイアウト共通値管理 (~115行)
│   ├── memo_card.dart                 # メモ一覧カード (~87行)
│   ├── memo_list_panel.dart           # メモ一覧パネル（横折り畳み） (~106行)
│   ├── memo_list_actions.dart         # メモ一覧アクション（長押しメニュー・確認ダイアログ） (~90行)
│   ├── memo_meta_dialog.dart          # メタデータ編集ダイアログ (~69行)
│   ├── import_export_dialog.dart      # インポート/エクスポートダイアログ (~110行)
│   ├── search_bar.dart                # 検索/置換バー (~97行)
│   ├── replace_row.dart              # 置換行 (~68行)
│   ├── font_size_control.dart         # フォントサイズ操作 (~42行)
│   ├── char_count_indicator.dart      # 文字数表示 (~37行)
│   ├── confirm_dialog.dart            # 確認ダイアログ (~29行)
│   ├── limit_warning.dart             # 文字数上限警告 (~16行)
│   ├── settings_ruled_section.dart    # 罫線設定セクション (~111行)
│   ├── settings_theme_section.dart    # テーマ/言語設定セクション (~52行)
│   └── settings_font_theme_section.dart # フォントサイズ設定セクション (~46行)
│
├── utils/
│   ├── constants.dart                 # 定数定義 (~14行)
│   ├── date_formatter.dart            # 日付フォーマット (~17行)
│   ├── text_utils.dart                # テキストユーティリティ (~32行)
│   ├── highlight_utils.dart            # 検索ハイライト spans 構築 (~28行)
│   └── shortcuts.dart                 # キーボードショートカット定義 (~108行)
│
└── l10n/
    ├── app_en.arb                     # 英語リソース (~96行)
    ├── app_ja.arb                     # 日本語リソース (~96行)
    ├── app_localizations.dart          # 自動生成
    ├── app_localizations_en.dart       # 自動生成
    └── app_localizations_ja.dart       # 自動生成
```

**合計: 約 48 ファイル**（自動生成の app_database.g.dart を除く。一部ファイルは機能追加により 100 行を超えている）

## 3. クラス設計

### 3.1 データモデル

```dart
// models/memo.dart
class Memo {
  final String id;          // UUID
  final String title;       // 題名
  final String? subtitle;   // サブタイトル
  final String? description;// 説明
  final String content;     // 本文
  final DateTime createdAt;
  final DateTime updatedAt;
  final bool isDeleted;
  final DateTime? deletedAt;
}
```

```dart
// models/app_settings.dart
class AppSettings {
  final bool showRuledLines;
  final String ruledLineColor;   // hex
  final int ruledLineThickness;  // px
  final double defaultFontSize;  // pt
  final String themeMode;        // light/dark/system
  final String? locale;          // null = system（copyWith(clearLocale: true) でリセット）
  final String sortOrder;        // SortOrder の名前文字列（shared_preferences に保存）
}
```

### 3.2 データ層

```dart
// data/app_database.dart
@DriftDatabase(tables: [MemoRecords, AppConfig])
class AppDatabase extends _$AppDatabase {
  // Drift 自動生成
}
```

```dart
// data/memo_dao.dart
class MemoDao {
  Future<List<Memo>> getAll({bool includeDeleted = false});
  Future<Memo?> getById(String id);
  Future<Memo> create(Memo memo);
  Future<void> update(Memo memo);
  Future<void> softDelete(String id);
  Future<void> restore(String id);
  Future<void> hardDelete(String id);
  Future<void> emptyTrash();
  Future<List<Memo>> search(String query);
}
```

```dart
// data/memo_repository.dart
enum SortOrder { updatedAtDesc, createdAtDesc, titleAsc }

// SortOrder の名前文字列 ⇔ enum 変換（永続化用）
extension SortOrderCodec on SortOrder {
  String get codecName;
  static SortOrder fromName(String? name);
}

class MemoRepository {
  Future<Memo> createMemo();
  Future<void> updateMemo(Memo memo);
  Future<void> deleteMemo(String id);
  Future<void> restoreMemo(String id);
  Future<void> hardDeleteMemo(String id);
  Future<void> emptyTrash();
  Future<void> saveSortOrder(String name); // shared_preferences に保存
  Future<Memo?> getLastEditedMemo();
  Future<List<Memo>> getMemoList({SortOrder order});
  Future<List<Memo>> getTrashList();
  Future<void> importMemo(Memo memo);
}
```

### 3.3 サービス層

```dart
// services/memo_service.dart
class MemoService {
  Future<Memo> createMemo();
  Future<void> updateContent(String id, String content); // 上限チェック
  Future<void> updateMeta(String id, {String? title, String? subtitle, String? description});
  Future<void> renameMemo(String id, String title);
  Future<void> deleteMemo(String id);
  Future<void> restoreMemo(String id);
  Future<void> hardDeleteMemo(String id);
  Future<void> emptyTrash();
  Future<void> saveSortOrder(String name); // 並び順の永続化（shared_preferences）
  Future<Memo?> getLastEditedMemo();
  Future<List<Memo>> getMemoList({SortOrder order});
  Future<List<Memo>> getTrashList({SortOrder order});
  Future<void> importMemo(Memo memo);
}
```

```dart
// services/search_service.dart
class SearchService {
  int findNext(String text, String query, int fromIndex, {bool caseSensitive});
  int findPrevious(String text, String query, int fromIndex, {bool caseSensitive});
  String replaceAll(String text, String query, String replacement, {bool caseSensitive});
  int countMatches(String text, String query, {bool caseSensitive});
  List<TextRange> findAllRanges(String text, String query, {bool caseSensitive});
}
```

```dart
// services/import_export_service.dart
class ImportExportService {
  String exportJson(Memo memo);
  String exportText(Memo memo);
  Memo importJson(String json);
  Memo importText(String text);
}
```

```dart
// services/memo_exporter.dart
class MemoExporter {
  Future<void> exportJson(Memo memo);
  Future<void> exportText(Memo memo);
}
```

```dart
// services/auto_save_service.dart
class AutoSaveService {
  void scheduleSave(void Function() onSave);
  void cancelSave();
  Future<void> flush(void Function() onSave);
  void saveNow(void Function() onSave);
  void dispose();
}
```

```dart
// services/undo_redo_service.dart
class UndoRedoService extends ChangeNotifier {
  void attach(TextEditingController controller);
  void detach();
  void record(String text);
  void undo();
  void redo();
  bool get canUndo;
  bool get canRedo;
}
```

```dart
// services/editor_search.dart
class EditorSearch {
  EditorSearch(TextEditingController controller);
  void searchNext(EditorProvider provider);
  void searchPrevious(EditorProvider provider);
  void replaceOne(EditorProvider provider);
  void replaceAll(EditorProvider provider);
  void updateHighlights(EditorProvider provider);
  int count(EditorProvider provider);
}
```

### 3.4 プロバイダ層

```dart
// providers/memo_provider.dart
class MemoProvider extends ChangeNotifier {
  // コンストラクタ: MemoProvider(service)
  // 起動時に loadMemoList() が shared_preferences から並び順を復元する
  List<Memo> memoList;
  List<Memo> trashList;
  Memo? currentMemo;
  SortOrder sortOrder;
  bool showTrash;
  Future<void> importMemo(Memo memo);
  Future<void> emptyTrash();
}
```

```dart
// providers/settings_provider.dart
class SettingsProvider extends ChangeNotifier {
  AppSettings settings;
  Future<void> load();
  Future<void> update(AppSettings newSettings);
}
```

```dart
// providers/editor_provider.dart
class EditorProvider extends ChangeNotifier {
  double fontSize;
  bool isSearching;
  String searchQuery;
  String replaceText;
  bool caseSensitive;
  String currentText;
  List<TextRange> highlightRanges;
}
```

### 3.5 UI 層

```dart
// screens/home_screen.dart
class HomeScreen extends StatefulWidget {
  // Scaffold: AppBar (HomeTitleBar + HomeAppBarActions) + Shortcuts/Actions + HomeBody
}
```

```dart
// screens/home_title_bar.dart
class HomeTitleBar extends StatelessWidget {
  // タイトル（タップでメタデータ編集）+ ごみ箱内メモでは「完全に削除」「復元」、
  // 通常メモでは「題名編集」「ゴミ箱へ移動」アイコン
}
```

```dart
// screens/home_app_bar_actions.dart
class HomeAppBarActions extends StatelessWidget {
  // 新規メモ、検索（現在非表示）、メモ一覧、インポート/エクスポート、設定
}
```

```dart
// screens/home_body.dart
class HomeBody extends StatelessWidget {
  // LayoutBuilder: 横長 (>=600) で左パネル、縦長でエディタのみ
}
```

```dart
// screens/editor_screen.dart
class EditorScreen extends StatefulWidget {
  // SearchBar (現在非表示) + RuledTextField + CharCountIndicator
  // UndoRedoService 統合
}
```

```dart
// widgets/ruled_text_field.dart
class RuledTextField extends StatefulWidget {
  // 罫線付きテキストエディタ
  // RuledLineMetrics でフォントサイズ・行間・上端・スクロール量を共通管理
  // CustomPaint (RuledLinePainter) で罫線を描画
  // highlightRanges で検索ハイライト
}
```

```dart
// widgets/ruled_line_metrics.dart
class RuledLineMetrics extends ChangeNotifier {
  // 罫線と文字のレイアウト共通値（fontSize, lineHeight, topPadding, scrollOffset）
  // を単一の情報源として管理する
}
```

```dart
// widgets/memo_list_panel.dart
class MemoListPanel extends StatefulWidget {
  // 横折り畳み可能なメモ一覧パネル
  // 現在のメモを太字 + 編集アイコンで区別
}
```

```dart
// widgets/memo_meta_dialog.dart
Future<void> showMemoMetaDialog(...)
// 題名・サブタイトル・説明をダイアログで編集（ダイアログタイトル: 「題名編集」）
```

```dart
// widgets/memo_list_actions.dart
Future<void> showMemoMenu(...)      // メモカード長押しメニュー（題名を変更/ゴミ箱に移動、復元/完全に削除）
Future<void> restoreMemoConfirm(...) // 復元確認ダイアログ（ゴミ箱から復元）
Future<void> deleteMemoConfirm(...)  // 削除確認ダイアログ（ゴミ箱移動 / 完全削除）
```

```dart
// widgets/import_export_dialog.dart
Future<void> showImportExportDialog(...)
// インポート/エクスポートボタンをダイアログで配置
```

## 4. データフロー

### 4.1 メモ編集フロー

```
User Input
    │
    ▼
RuledTextField (TextEditingController)
    │
    ├──► UndoRedoService.record() (debounce 800ms)
    │
    ▼
AutoSaveService.scheduleSave()
    │ (debounce 500ms)
    ▼
MemoService.updateContent()
    │ (256k 上限チェック)
    ▼
MemoRepository.updateMemo()
    │
    ▼
MemoDao.update() → Drift → SQLite
```

### 4.2 メモ一覧フロー

```
MemoListScreen / MemoListPanel
    │
    ▼
MemoProvider.getMemoList()
    │
    ▼
MemoService.getMemoList()
    │
    ▼
MemoRepository → MemoDao → Drift → SQLite
```

### 4.3 検索フロー（現在 UI 非表示、ロジックは残存）

```
SearchBar (query, direction)
    │
    ▼
EditorSearch.searchNext/searchPrevious()
    │
    ▼
SearchService.findNext/findPrevious()
    │
    ▼
TextEditingController (selection update)
    │
    ▼
EditorSearch.updateHighlights()
    │
    ▼
EditorProvider.highlightRanges → RuledTextField (ハイライト描画)
```

### 4.4 Undo/Redo フロー

```
TextEditingController.addListener()
    │
    ▼
UndoRedoService.record() (debounce 800ms)
    │
    ▼
履歴スタックに追加
    │
    ▼
Ctrl+Z / Ctrl+Y → undo() / redo()
    │
    ▼
TextEditingController.value 更新
```

### 4.5 インポートフロー

```
FilePicker.pickFiles()
    │
    ▼
ImportExportService.importJson/importText()
    │
    ▼
Memo.copyWith(title: fileName, subtitle: filePath)
    │
    ▼
MemoProvider.importMemo() → MemoService → MemoRepository → MemoDao
```

## 5. ファイル分割指針

### 5.1 基本ルール

1. **1 ファイル 100 行以内**（コメント・空行含む）
2. **1 ファイル 1 主要クラス**（小さなヘルパー関数は除く）
3. **責務の単一性**: 各ファイルは 1 つの責務のみを持つ
4. **依存関係の方向**: screens → providers → services → data → models（下位から上位への依存は禁止）

### 5.2 分割判断基準

| 状況 | 対応 |
|------|------|
| ファイルが 80 行を超えた | 分割を検討 |
| 1 つのクラスが 2 つ以上の責務を持つ | 責務ごとに分割 |
| 1 つのメソッドが 30 行を超えた | 抽出して分割 |
| 定数・ユーティリティが散在 | utils/ に集約 |

### 5.3 命名規則

| 種別 | 規則 | 例 |
|------|------|-----|
| ファイル | snake_case | `memo_dao.dart` |
| クラス | PascalCase | `MemoDao` |
| 変数・関数 | camelCase | `getMemoList` |
| 定数 | camelCase (k 接頭辞) | `kMaxContentLength` |
| 定数ファイル | `constants.dart` | - |

## 6. 依存関係図

```
main.dart
  └── app.dart
        ├── screens/home_screen.dart
        │     ├── screens/home_title_bar.dart
        │     │     └── widgets/memo_list_actions.dart
        │     ├── screens/home_app_bar_actions.dart
        │     │     ├── widgets/import_export_dialog.dart
        │     │     │     └── services/memo_exporter.dart
        │     │     ├── screens/memo_list_screen.dart
        │     │     │     ├── widgets/memo_card.dart
        │     │     │     └── widgets/memo_list_actions.dart
        │     │     │           └── widgets/memo_meta_dialog.dart
        │     │     └── screens/settings_screen.dart
        │     │           ├── widgets/settings_font_theme_section.dart
        │     │           ├── widgets/settings_ruled_section.dart
        │     │           └── widgets/settings_theme_section.dart
        │     ├── screens/home_body.dart
        │     │     ├── widgets/memo_list_panel.dart
        │     │     └── screens/editor_screen.dart
        │     │           ├── widgets/ruled_text_field.dart
        │     │           │     ├── widgets/ruled_line_metrics.dart
        │     │           │     └── widgets/ruled_line_painter.dart
        │     │           ├── widgets/search_bar.dart
        │     │           │     └── widgets/replace_row.dart
        │     │           ├── widgets/char_count_indicator.dart
        │     │           ├── services/editor_search.dart
        │     │           │     └── services/search_service.dart
        │     │           ├── services/undo_redo_service.dart
        │     │           └── services/auto_save_service.dart
        │     ├── widgets/memo_meta_dialog.dart
        │     ├── widgets/memo_list_actions.dart
        │     └── utils/shortcuts.dart
        ├── providers/memo_provider.dart
        │     ├── services/memo_service.dart
        │     │     └── data/memo_repository.dart
        │     │           ├── data/memo_dao.dart
        │     │           │     └── data/app_database.dart
        │     │           │           └── models/memo.dart
        │     │           └── models/app_settings.dart (sortOrder 永続化)
        ├── providers/settings_provider.dart
        │     └── data/settings_repository.dart
        │           └── models/app_settings.dart
        ├── providers/editor_provider.dart
        └── l10n/app_localizations.dart
```

## 7. プラットフォーム対応

### 7.1 Drift Web 対応

Web プラットフォームでは `sqlite3.wasm` と `drift_worker.js` が必要。

```
web/
├── sqlite3.wasm          # SQLite WebAssembly バイナリ
└── drift_worker.js       # Drift Web Worker
```

条件付きインポートパターン:
```dart
// data/connection/connection.dart
export 'native.dart' if (dart.library.js_interop) 'web.dart'
    if (dart.library.ffi) 'native.dart'
    if (false) 'unsupported.dart';
```

### 7.2 material_ui 使用

`flutter/material.dart` は非推奨のため、`package:material_ui/material_ui.dart` を使用。
`SearchBar` の名前衝突を避けるため、`hide SearchBar` が必要。

### 7.3 レスポンシブレイアウト

`HomeBody` で `LayoutBuilder` を使用:
- 横幅 >= 600px: 左端に `MemoListPanel`（横折り畳み、トグルは画面上部）
- 横幅 < 600px: `EditorScreen` のみ（メモ一覧は AppBar の一覧ボタンでダイアログ表示）

### 7.4 アプリケーション ID

| プラットフォーム | ID | 設定場所 |
|-----------------|-----|---------|
| Android | `jp.osdn.gokigen.memo.simple` | `android/app/build.gradle.kts`（namespace, applicationId）、`MainActivity.kt`（package） |
| Linux | `jp.osdn.gokigen.memo.simple` | `linux/CMakeLists.txt`（APPLICATION_ID） |

### 7.5 データの格納場所

`getApplicationDocumentsDirectory()`（path_provider パッケージ）の仕様に基づく格納場所:

| プラットフォーム | メモ DB（drift/SQLite） | 設定・並び順（shared_preferences） |
|-----------------|------------------------|-----------------------------------|
| Windows | `C:\Users\[user_name]\Documents\gokigen_memo.sqlite`（OneDrive 等のドキュメントフォルダ移動設定に従う） | `%APPDATA%\com.gokigen\gokigen_memo\shared_preferences.json` |
| Android | `/data/user/0/[package_name]/app_flutter/gokigen_memo.sqlite` | 同上のディレクトリ内（`SharedPreferences` 形式） |
| Web | ブラウザの IndexedDB（DB 名: `gokigen_memo`、`WasmDatabase.open`） | ブラウザの localStorage |

ネイティブ（Windows / Linux / Android）は `data/connection/native.dart` の
`getApplicationDocumentsDirectory()` + `gokigen_memo.sqlite`、
Web は `data/connection/web.dart` の `WasmDatabase.open(databaseName: 'gokigen_memo')`
で決定される。shared_preferences の保存先はプラットフォーム標準のストア
（Windows: `%APPDATA%\<AppUserModelID>\shared_preferences.json`、
Android: アプリ内部の SharedPreferences ファイル）。
Windows の AppUserModelID `com.gokigen` は exe のバージョン情報
（`windows/runner/Runner.rc` の `CompanyName`）に由来する。