import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart' show GlobalMaterialLocalizations;
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_ja.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegates.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        ...GlobalMaterialLocalizations.delegates,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('ja'),
  ];

  /// No description provided for @appTitle.
  ///
  /// In en, this message translates to:
  /// **'Gokigen Memo'**
  String get appTitle;

  /// No description provided for @memoList.
  ///
  /// In en, this message translates to:
  /// **'Memo List'**
  String get memoList;

  /// No description provided for @settings.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settings;

  /// No description provided for @search.
  ///
  /// In en, this message translates to:
  /// **'Search'**
  String get search;

  /// No description provided for @replace.
  ///
  /// In en, this message translates to:
  /// **'Replace'**
  String get replace;

  /// No description provided for @replaceOne.
  ///
  /// In en, this message translates to:
  /// **'Replace'**
  String get replaceOne;

  /// No description provided for @replaceAll.
  ///
  /// In en, this message translates to:
  /// **'Replace All'**
  String get replaceAll;

  /// No description provided for @close.
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get close;

  /// No description provided for @previous.
  ///
  /// In en, this message translates to:
  /// **'Previous'**
  String get previous;

  /// No description provided for @next.
  ///
  /// In en, this message translates to:
  /// **'Next'**
  String get next;

  /// No description provided for @title.
  ///
  /// In en, this message translates to:
  /// **'Title'**
  String get title;

  /// No description provided for @subtitle.
  ///
  /// In en, this message translates to:
  /// **'Subtitle'**
  String get subtitle;

  /// No description provided for @description.
  ///
  /// In en, this message translates to:
  /// **'Description'**
  String get description;

  /// No description provided for @charCount.
  ///
  /// In en, this message translates to:
  /// **'{count} / {max} chars'**
  String charCount(int count, int max);

  /// No description provided for @saved.
  ///
  /// In en, this message translates to:
  /// **'Saved'**
  String get saved;

  /// No description provided for @limitWarningTitle.
  ///
  /// In en, this message translates to:
  /// **'Character Limit Reached'**
  String get limitWarningTitle;

  /// No description provided for @limitWarningMessage.
  ///
  /// In en, this message translates to:
  /// **'A memo can hold up to {max} characters.\nPlease create a new memo to continue.'**
  String limitWarningMessage(int max);

  /// No description provided for @ok.
  ///
  /// In en, this message translates to:
  /// **'OK'**
  String get ok;

  /// No description provided for @cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// No description provided for @untitled.
  ///
  /// In en, this message translates to:
  /// **'no title'**
  String get untitled;

  /// No description provided for @understand.
  ///
  /// In en, this message translates to:
  /// **'OK'**
  String get understand;

  /// No description provided for @noMemos.
  ///
  /// In en, this message translates to:
  /// **'No memos'**
  String get noMemos;

  /// No description provided for @sortUpdatedAt.
  ///
  /// In en, this message translates to:
  /// **'By Updated'**
  String get sortUpdatedAt;

  /// No description provided for @sortCreatedAt.
  ///
  /// In en, this message translates to:
  /// **'By Created'**
  String get sortCreatedAt;

  /// No description provided for @sortTitle.
  ///
  /// In en, this message translates to:
  /// **'By Title'**
  String get sortTitle;

  /// No description provided for @trash.
  ///
  /// In en, this message translates to:
  /// **'Trash'**
  String get trash;

  /// No description provided for @newMemo.
  ///
  /// In en, this message translates to:
  /// **'New Memo'**
  String get newMemo;

  /// No description provided for @renameTitle.
  ///
  /// In en, this message translates to:
  /// **'Rename'**
  String get renameTitle;

  /// No description provided for @editTitle.
  ///
  /// In en, this message translates to:
  /// **'Edit Title'**
  String get editTitle;

  /// No description provided for @restore.
  ///
  /// In en, this message translates to:
  /// **'Restore'**
  String get restore;

  /// No description provided for @restoreConfirmTitle.
  ///
  /// In en, this message translates to:
  /// **'Restore this memo?'**
  String get restoreConfirmTitle;

  /// No description provided for @restoreConfirmMessage.
  ///
  /// In en, this message translates to:
  /// **'Restore \"{title}\" from the trash.'**
  String restoreConfirmMessage(Object title);

  /// No description provided for @deleteToTrash.
  ///
  /// In en, this message translates to:
  /// **'Move to Trash'**
  String get deleteToTrash;

  /// No description provided for @hardDelete.
  ///
  /// In en, this message translates to:
  /// **'Delete Permanently'**
  String get hardDelete;

  /// No description provided for @deleteConfirmTitle.
  ///
  /// In en, this message translates to:
  /// **'Move to Trash?'**
  String get deleteConfirmTitle;

  /// No description provided for @hardDeleteConfirmTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete Permanently?'**
  String get hardDeleteConfirmTitle;

  /// No description provided for @deleteConfirmMessage.
  ///
  /// In en, this message translates to:
  /// **'Move \"{title}\" to trash.'**
  String deleteConfirmMessage(Object title);

  /// No description provided for @hardDeleteConfirmMessage.
  ///
  /// In en, this message translates to:
  /// **'Permanently delete \"{title}\".'**
  String hardDeleteConfirmMessage(Object title);

  /// No description provided for @move.
  ///
  /// In en, this message translates to:
  /// **'Move'**
  String get move;

  /// No description provided for @delete.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get delete;

  /// No description provided for @created.
  ///
  /// In en, this message translates to:
  /// **'Created'**
  String get created;

  /// No description provided for @updated.
  ///
  /// In en, this message translates to:
  /// **'Updated'**
  String get updated;

  /// No description provided for @ruledLines.
  ///
  /// In en, this message translates to:
  /// **'Ruled Lines'**
  String get ruledLines;

  /// No description provided for @showRuledLines.
  ///
  /// In en, this message translates to:
  /// **'Show Ruled Lines'**
  String get showRuledLines;

  /// No description provided for @ruledLineColor.
  ///
  /// In en, this message translates to:
  /// **'Line Color'**
  String get ruledLineColor;

  /// No description provided for @ruledLineThickness.
  ///
  /// In en, this message translates to:
  /// **'Line Thickness'**
  String get ruledLineThickness;

  /// No description provided for @selectColor.
  ///
  /// In en, this message translates to:
  /// **'Select Line Color'**
  String get selectColor;

  /// No description provided for @resetRuledLineColor.
  ///
  /// In en, this message translates to:
  /// **'Reset to Default Color'**
  String get resetRuledLineColor;

  /// No description provided for @resetSettings.
  ///
  /// In en, this message translates to:
  /// **'Reset All Settings'**
  String get resetSettings;

  /// No description provided for @resetSettingsConfirmTitle.
  ///
  /// In en, this message translates to:
  /// **'Reset All Settings?'**
  String get resetSettingsConfirmTitle;

  /// No description provided for @resetSettingsConfirmMessage.
  ///
  /// In en, this message translates to:
  /// **'All settings will be restored to their defaults.'**
  String get resetSettingsConfirmMessage;

  /// No description provided for @theme.
  ///
  /// In en, this message translates to:
  /// **'Theme'**
  String get theme;

  /// No description provided for @themeMode.
  ///
  /// In en, this message translates to:
  /// **'Theme Mode'**
  String get themeMode;

  /// No description provided for @themeLight.
  ///
  /// In en, this message translates to:
  /// **'Light'**
  String get themeLight;

  /// No description provided for @themeDark.
  ///
  /// In en, this message translates to:
  /// **'Dark'**
  String get themeDark;

  /// No description provided for @themeSystem.
  ///
  /// In en, this message translates to:
  /// **'System'**
  String get themeSystem;

  /// No description provided for @language.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get language;

  /// No description provided for @displayLanguage.
  ///
  /// In en, this message translates to:
  /// **'Display Language'**
  String get displayLanguage;

  /// No description provided for @langSystem.
  ///
  /// In en, this message translates to:
  /// **'System'**
  String get langSystem;

  /// No description provided for @langJa.
  ///
  /// In en, this message translates to:
  /// **'Japanese'**
  String get langJa;

  /// No description provided for @langEn.
  ///
  /// In en, this message translates to:
  /// **'English'**
  String get langEn;

  /// No description provided for @importExport.
  ///
  /// In en, this message translates to:
  /// **'Import / Export'**
  String get importExport;

  /// No description provided for @exportJson.
  ///
  /// In en, this message translates to:
  /// **'Export (JSON)'**
  String get exportJson;

  /// No description provided for @exportText.
  ///
  /// In en, this message translates to:
  /// **'Export (TXT)'**
  String get exportText;

  /// No description provided for @import.
  ///
  /// In en, this message translates to:
  /// **'Import'**
  String get import;

  /// No description provided for @saveAsJson.
  ///
  /// In en, this message translates to:
  /// **'Save as JSON'**
  String get saveAsJson;

  /// No description provided for @saveAsText.
  ///
  /// In en, this message translates to:
  /// **'Save as Text'**
  String get saveAsText;

  /// No description provided for @selectFile.
  ///
  /// In en, this message translates to:
  /// **'Select Memo File'**
  String get selectFile;

  /// No description provided for @exportSuccess.
  ///
  /// In en, this message translates to:
  /// **'Exported successfully'**
  String get exportSuccess;

  /// No description provided for @exportFailed.
  ///
  /// In en, this message translates to:
  /// **'Export failed'**
  String get exportFailed;

  /// No description provided for @importSuccess.
  ///
  /// In en, this message translates to:
  /// **'Imported {count} memo(s) successfully'**
  String importSuccess(int count);

  /// No description provided for @importFailed.
  ///
  /// In en, this message translates to:
  /// **'Import failed'**
  String get importFailed;

  /// No description provided for @emptyTrash.
  ///
  /// In en, this message translates to:
  /// **'Empty Trash'**
  String get emptyTrash;

  /// No description provided for @emptyTrashConfirmTitle.
  ///
  /// In en, this message translates to:
  /// **'Empty Trash?'**
  String get emptyTrashConfirmTitle;

  /// No description provided for @emptyTrashConfirmMessage.
  ///
  /// In en, this message translates to:
  /// **'All items in the trash will be permanently deleted.'**
  String get emptyTrashConfirmMessage;

  /// No description provided for @licenses.
  ///
  /// In en, this message translates to:
  /// **'Licenses'**
  String get licenses;

  /// No description provided for @manual.
  ///
  /// In en, this message translates to:
  /// **'User Manual'**
  String get manual;

  /// No description provided for @fontSmaller.
  ///
  /// In en, this message translates to:
  /// **'Decrease Font Size'**
  String get fontSmaller;

  /// No description provided for @fontLarger.
  ///
  /// In en, this message translates to:
  /// **'Increase Font Size'**
  String get fontLarger;

  /// No description provided for @font.
  ///
  /// In en, this message translates to:
  /// **'Font Size'**
  String get font;

  /// No description provided for @expand.
  ///
  /// In en, this message translates to:
  /// **'Expand'**
  String get expand;

  /// No description provided for @collapse.
  ///
  /// In en, this message translates to:
  /// **'Collapse'**
  String get collapse;

  /// No description provided for @update.
  ///
  /// In en, this message translates to:
  /// **'Update'**
  String get update;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['en', 'ja'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'ja':
      return AppLocalizationsJa();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
