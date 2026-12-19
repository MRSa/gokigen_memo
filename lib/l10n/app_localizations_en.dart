// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'Gokigen Memo';

  @override
  String get memoList => 'Memo List';

  @override
  String get settings => 'Settings';

  @override
  String get search => 'Search';

  @override
  String get replace => 'Replace';

  @override
  String get replaceOne => 'Replace';

  @override
  String get replaceAll => 'Replace All';

  @override
  String get close => 'Close';

  @override
  String get previous => 'Previous';

  @override
  String get next => 'Next';

  @override
  String get title => 'Title';

  @override
  String get subtitle => 'Subtitle';

  @override
  String get description => 'Description';

  @override
  String charCount(int count, int max) {
    return '$count / $max chars';
  }

  @override
  String get saved => 'Saved';

  @override
  String get limitWarningTitle => 'Character Limit Reached';

  @override
  String limitWarningMessage(int max) {
    return 'A memo can hold up to $max characters.\nPlease create a new memo to continue.';
  }

  @override
  String get ok => 'OK';

  @override
  String get cancel => 'Cancel';

  @override
  String get untitled => 'no title';

  @override
  String get understand => 'OK';

  @override
  String get noMemos => 'No memos';

  @override
  String get sortUpdatedAt => 'By Updated';

  @override
  String get sortCreatedAt => 'By Created';

  @override
  String get sortTitle => 'By Title';

  @override
  String get trash => 'Trash';

  @override
  String get newMemo => 'New Memo';

  @override
  String get renameTitle => 'Rename';

  @override
  String get editTitle => 'Edit Title';

  @override
  String get restore => 'Restore';

  @override
  String get restoreConfirmTitle => 'Restore this memo?';

  @override
  String restoreConfirmMessage(Object title) {
    return 'Restore \"$title\" from the trash.';
  }

  @override
  String get deleteToTrash => 'Move to Trash';

  @override
  String get hardDelete => 'Delete Permanently';

  @override
  String get deleteConfirmTitle => 'Move to Trash?';

  @override
  String get hardDeleteConfirmTitle => 'Delete Permanently?';

  @override
  String deleteConfirmMessage(Object title) {
    return 'Move \"$title\" to trash.';
  }

  @override
  String hardDeleteConfirmMessage(Object title) {
    return 'Permanently delete \"$title\".';
  }

  @override
  String get move => 'Move';

  @override
  String get delete => 'Delete';

  @override
  String get created => 'Created';

  @override
  String get updated => 'Updated';

  @override
  String get ruledLines => 'Ruled Lines';

  @override
  String get showRuledLines => 'Show Ruled Lines';

  @override
  String get ruledLineColor => 'Line Color';

  @override
  String get ruledLineThickness => 'Line Thickness';

  @override
  String get selectColor => 'Select Line Color';

  @override
  String get resetRuledLineColor => 'Reset to Default Color';

  @override
  String get resetSettings => 'Reset All Settings';

  @override
  String get resetSettingsConfirmTitle => 'Reset All Settings?';

  @override
  String get resetSettingsConfirmMessage =>
      'All settings will be restored to their defaults.';

  @override
  String get theme => 'Theme';

  @override
  String get themeMode => 'Theme Mode';

  @override
  String get themeLight => 'Light';

  @override
  String get themeDark => 'Dark';

  @override
  String get themeSystem => 'System';

  @override
  String get language => 'Language';

  @override
  String get displayLanguage => 'Display Language';

  @override
  String get langSystem => 'System';

  @override
  String get langJa => 'Japanese';

  @override
  String get langEn => 'English';

  @override
  String get importExport => 'Import / Export';

  @override
  String get exportJson => 'Export (JSON)';

  @override
  String get exportText => 'Export (TXT)';

  @override
  String get import => 'Import';

  @override
  String get saveAsJson => 'Save as JSON';

  @override
  String get saveAsText => 'Save as Text';

  @override
  String get selectFile => 'Select Memo File';

  @override
  String get exportSuccess => 'Exported successfully';

  @override
  String get exportFailed => 'Export failed';

  @override
  String importSuccess(int count) {
    return 'Imported $count memo(s) successfully';
  }

  @override
  String get importFailed => 'Import failed';

  @override
  String get emptyTrash => 'Empty Trash';

  @override
  String get emptyTrashConfirmTitle => 'Empty Trash?';

  @override
  String get emptyTrashConfirmMessage =>
      'All items in the trash will be permanently deleted.';

  @override
  String get licenses => 'Licenses';

  @override
  String get manual => 'User Manual';

  @override
  String get fontSmaller => 'Decrease Font Size';

  @override
  String get fontLarger => 'Increase Font Size';

  @override
  String get font => 'Font Size';

  @override
  String get expand => 'Expand';

  @override
  String get collapse => 'Collapse';

  @override
  String get update => 'Update';
}
