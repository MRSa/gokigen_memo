// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Japanese (`ja`).
class AppLocalizationsJa extends AppLocalizations {
  AppLocalizationsJa([String locale = 'ja']) : super(locale);

  @override
  String get appTitle => 'ごきげんメモ';

  @override
  String get memoList => 'メモ一覧';

  @override
  String get settings => '設定';

  @override
  String get search => '検索';

  @override
  String get replace => '置換';

  @override
  String get replaceOne => '置換';

  @override
  String get replaceAll => '全置換';

  @override
  String get close => '閉じる';

  @override
  String get previous => '前へ';

  @override
  String get next => '次へ';

  @override
  String get title => '題名';

  @override
  String get subtitle => 'サブタイトル';

  @override
  String get description => '説明';

  @override
  String charCount(int count, int max) {
    return '$count / $max 字';
  }

  @override
  String get saved => '保存済み';

  @override
  String get limitWarningTitle => '文字数上限に達しました';

  @override
  String limitWarningMessage(int max) {
    return 'メモは最大 $max 文字までです。\n新しいメモを作成して続きを入力してください。';
  }

  @override
  String get ok => 'OK';

  @override
  String get cancel => 'キャンセル';

  @override
  String get untitled => '無題';

  @override
  String get understand => '了解';

  @override
  String get noMemos => 'メモがありません';

  @override
  String get sortUpdatedAt => '更新日順';

  @override
  String get sortCreatedAt => '作成日順';

  @override
  String get sortTitle => '題名順';

  @override
  String get trash => 'ゴミ箱';

  @override
  String get newMemo => '新規メモ';

  @override
  String get renameTitle => '題名を変更';

  @override
  String get editTitle => '題名編集';

  @override
  String get restore => '復元';

  @override
  String get restoreConfirmTitle => '復元しますか？';

  @override
  String restoreConfirmMessage(Object title) {
    return '「$title」をゴミ箱から復元します。';
  }

  @override
  String get deleteToTrash => 'ゴミ箱に移動';

  @override
  String get hardDelete => '完全に削除';

  @override
  String get deleteConfirmTitle => 'ゴミ箱に移動しますか？';

  @override
  String get hardDeleteConfirmTitle => '完全に削除しますか？';

  @override
  String deleteConfirmMessage(Object title) {
    return '「$title」をゴミ箱に移動します。';
  }

  @override
  String hardDeleteConfirmMessage(Object title) {
    return '「$title」を完全に削除します。';
  }

  @override
  String get move => '移動';

  @override
  String get delete => '削除';

  @override
  String get created => '作成';

  @override
  String get updated => '更新';

  @override
  String get ruledLines => '罫線';

  @override
  String get showRuledLines => '罫線を表示';

  @override
  String get ruledLineColor => '罫線色';

  @override
  String get ruledLineThickness => '罫線太さ';

  @override
  String get selectColor => '罫線色を選択';

  @override
  String get resetRuledLineColor => '初期色に戻す';

  @override
  String get resetSettings => 'すべての設定を初期値に戻す';

  @override
  String get resetSettingsConfirmTitle => 'すべての設定を初期値に戻しますか？';

  @override
  String get resetSettingsConfirmMessage => 'すべての設定が初期値に戻されます。';

  @override
  String get theme => 'テーマ';

  @override
  String get themeMode => 'テーマモード';

  @override
  String get themeLight => 'ライト';

  @override
  String get themeDark => 'ダーク';

  @override
  String get themeSystem => 'システムに従う';

  @override
  String get language => '言語';

  @override
  String get displayLanguage => '表示言語';

  @override
  String get langSystem => 'システムに従う';

  @override
  String get langJa => '日本語';

  @override
  String get langEn => 'English';

  @override
  String get importExport => 'インポート / エクスポート';

  @override
  String get exportJson => 'エクスポート (JSON)';

  @override
  String get exportText => 'エクスポート (TXT)';

  @override
  String get import => 'インポート';

  @override
  String get saveAsJson => 'JSONとして保存';

  @override
  String get saveAsText => 'テキストとして保存';

  @override
  String get selectFile => 'メモファイルを選択';

  @override
  String get exportSuccess => 'エクスポートしました';

  @override
  String get exportFailed => 'エクスポートに失敗しました';

  @override
  String importSuccess(int count) {
    return '$count 件のメモをインポートしました';
  }

  @override
  String get importFailed => 'インポートに失敗しました';

  @override
  String get emptyTrash => 'ゴミ箱を空にする';

  @override
  String get emptyTrashConfirmTitle => 'ゴミ箱を空にしますか？';

  @override
  String get emptyTrashConfirmMessage => 'ゴミ箱内のメモがすべて完全に削除されます。';

  @override
  String get licenses => 'ライセンス';

  @override
  String get manual => '操作マニュアル';

  @override
  String get fontSmaller => '文字を小さく';

  @override
  String get fontLarger => '文字を大きく';

  @override
  String get font => 'フォントサイズ';

  @override
  String get expand => '展開';

  @override
  String get collapse => '折りたたむ';

  @override
  String get update => '更新';
}
