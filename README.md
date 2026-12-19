# ごきげんメモ : テキストメモ帳アプリ

テキストメモ帳アプリ — ノート風の罫線付きエディタで、複数のメモを作成・管理するクロスプラットフォーム Flutter アプリケーションです。

物理的なノートの感覚でテキストを入力でき、メモの一覧管理・インポート/エクスポート・多言語対応（日本語/英語）を備えています。

![ごきげんメモ](images/ss-memo01.png)

## 主な機能

- **ノート風エディタ**: 横罫線付きテキスト入力（表示/非表示、色・太さは設定可能）
- **自動保存**: 入力停止 500ms 後に自動保存（debounce）
- **文字数上限**: メモあたり最大 256,000 文字。超過時に警告を表示
- **メモ一覧**: 題名・サブタイトル・作成日/更新日（yyyy-MM-dd HH:mm）表示、ソート切り替え、題名編集ダイアログ
- **ゴミ箱**: ソフトデリート、復元、完全削除、ゴミ箱内の一括完全削除
- **検索/置換**: 前方/後方検索、1件置換/全置換、大文字小文字区別オプション（現在 UI 非表示、ロジックは残存）
- **インポート/エクスポート**: JSON（メタデータ＋本文）/ 純粋テキスト（.txt）。インポート時、ファイル名→題名、パス→サブタイトルに自動設定
- **設定**: フォントサイズ、罫線、テーマ（ライト/ダーク/システム）、言語切替
- **i18n**: 日本語 / 英語（ARB ファイル）
- **キーボードショートカット**: Ctrl+N（新規）、Ctrl+F（検索）、Ctrl+H（置換）、Ctrl+S（保存）、Ctrl+Delete（削除）、Ctrl+= / Ctrl+-（フォントサイズ）
- **Undo/Redo**: TextEditingController 標準（Ctrl+Z / Ctrl+Y）
- **レスポンシブレイアウト**: 横長画面（幅 >= 600px）では左端に横折り畳みメモ一覧パネル、縦長画面では非表示（AppBar の一覧ボタンでダイアログ表示）

## 画面遷移

![画面遷移図](images/ss-memo09.png)

## ターゲットプラットフォーム

| プラットフォーム | 最小要件 |
| ----------------- | --------- |
| Android | API 21 (Android 5.0) 以降（applicationId: `jp.osdn.gokigen.memo.simple`） |
| Web | Chrome / Edge / Firefox 最新 |
| Windows | Windows 10 以降 |
| Linux | Ubuntu 20.04 以降（APPLICATION_ID: `jp.osdn.gokigen.memo.simple`） |

## 開発環境

- Flutter 3.50.1 / Dart 3.14.0 以降
- データベース: SQLite（drift 経由）
- 状態管理: provider
- UI: material_ui（Material 3）

## ビルド方法

### 前提条件

```text
flutter --version   # 3.50.1 以降を確認
flutter doctor      # 対象プラットフォームのツールチェーンを確認
```

### Android（リリース APK / AAB）

```bash
# リリース署名用のキープロパティファイルを作成
# android/key.properties
#   storePassword=...
#   keyPassword=...
#   keyAlias=...
#   storeFile=...

# APK ビルド
flutter build apk --release

# AAB ビルド（Google Play 用）
flutter build appbundle --release

# 成果物:
#   build/app/outputs/flutter-apk/app-release.apk
#   build/app/outputs/bundle/release/app-release.aab
```

署名なしのリリースビルド（テスト用）:

```bash
flutter build apk --release
# 成果物に署名がない場合、インストールには開発者モードまたは
# 署名スキップ設定が必要です。実運用には key.properties を設定してください。
```

### Web（リリース）

```bash
flutter build web --release

# 成果物: build/web/
# 配信例:
#   python -m http.server 8080 --directory build/web
#   または任意の Web サーバー（nginx, Apache 等）に配置
```

> **注意**: Web ビルドには `web/sqlite3.wasm` と `web/drift_worker.js` が必要です（drift 2.35.4 のリリースから取得済み・リポジトリ同梱）。

### Windows（リリース EXE）

```bash
flutter build windows --release

# 成果物: build/windows/x64/runner/Release/
# インストーラー不要。Release フォルダごと配布可能。
```

> **前提**: Visual Studio 2022（C++ デスクトップ開発ワークロード）と
> Visual Studio Build Tools が必要です。`flutter config --enable-windows-desktop` を実行してください。

### Linux（リリース）

```bash
# 前提パッケージのインストール（Ubuntu 系）
sudo apt install -y clang cmake ninja-build pkg-config \
  libgtk-3-dev libstdc++-12-dev

flutter config --enable-linux-desktop
flutter build linux --release

# 成果物: build/linux/x64/release/bundle/
# 実行: ./bundle/gokigen_memo
```

> **注意**: Linux ビルドには GTK 3 開発ライブラリが必要です。
> ウィンドウアイコンは `linux/icons/app_icon.png` から実行時に読み込まれます
> （CMakeLists.txt でバンドルに同梱済み）。

## アプリアイコン

`images/memo_icon.svg` をソースとしたアイコン変換は `tools/convert_icon.py` で実行します。

```bash
python tools/convert_icon.py
```

生成物:

| 出力先 | 内容 |
| -------- | ------ |
| `web/icons/Icon-192.png`, `Icon-512.png` | Web / PWA 用 |
| `web/icons/Icon-maskable-*.png` | マスク可能アイコン（セーフゾーン確保） |
| `web/favicon.png` | Web ファビコン |
| `windows/runner/resources/app_icon.ico` | Windows EXE 用（16〜256px 複数サイズ） |
| `android/app/src/main/res/mipmap-*/ic_launcher.png` | Android ランチャー用 |
| `linux/icons/app_icon.png` | Linux ウィンドウアイコン用 |

> **前提**: Python 3  + Pillow（`pip install pillow`）、および Chrome / Edge（SVG レンダリングにヘッドレスブラウザを使用）

## プロジェクト構成

```text
lib/
├── main.dart / app.dart       # エントリポイント、MaterialApp 設定
├── models/                    # Memo, AppSettings エンティティ
├── data/                      # Drift DB、DAO、Repository
│   └── connection/            # プラットフォーム別条件付きインポート
├── services/                  # MemoService, SearchService,
│                              # ImportExportService, AutoSaveService,
│                              # UndoRedoService, EditorSearch, MemoExporter
├── providers/                 # MemoProvider, SettingsProvider, EditorProvider
├── screens/                   # Home, Editor, MemoList, Settings
│   ├── home_screen.dart       # メイン画面（AppBar + ショートカット）
│   ├── home_app_bar_actions.dart # AppBar アクション群
│   ├── home_body.dart         # レスポンシブレイアウト
│   ├── editor_screen.dart     # エディタ画面
│   ├── memo_list_screen.dart  # メモ一覧ダイアログ
│   └── settings_screen.dart   # 設定画面
├── widgets/                   # RuledTextField, MemoCard, SearchBar 等
├── utils/                     # 定数、日付、ショートカット、ハイライト
└── l10n/                      # ARB（ja / en）
```

各ファイルは 100 行以内を維持するよう設計しています（詳細は `docs/specifications/design.md`）。

## ドキュメント

- [操作マニュアル（日本語）](docs/manual_ja.md) — エンドユーザー向け操作説明
- [User Manual (English)](docs/manual_en.md) — End-user operation manual
- [仕様書](docs/specifications/specification.md) — 機能仕様・データモデル・UI 仕様
- [設計書](docs/specifications/design.md) — アーキテクチャ・ファイル構造・依存関係図
- [作成プロンプト](docs/prompt/) — Phase 0〜6 の段階的実装プロンプト

## テスト

```bash
flutter test          # ユニットテスト（21件）
flutter analyze       # 静的解析
```

## ライセンス

[Apache 2.0](LICENSE.txt)
