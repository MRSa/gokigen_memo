import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'data/app_database.dart';
import 'data/memo_dao.dart';
import 'data/memo_repository.dart';
import 'data/settings_repository.dart';
import 'l10n/app_localizations.dart';
import 'providers/editor_provider.dart';
import 'providers/memo_provider.dart';
import 'providers/settings_provider.dart';
import 'screens/home_screen.dart';
import 'services/auto_save_service.dart';
import 'services/memo_service.dart';

/// アプリのタイトル。Localizations がまだない最初のビルドでは
/// AppLocalizations.of が null になるため、ハードコードの既定値を使う
const String _kAppTitle = 'gokigen_memo';

Locale? _parseLocale(String? code) {
  if (code == null) return null;
  return Locale(code);
}

ThemeMode _parseThemeMode(String mode) {
  switch (mode) {
    case 'light':
      return ThemeMode.light;
    case 'dark':
      return ThemeMode.dark;
    default:
      return ThemeMode.system;
  }
}

class GokigenMemoApp extends StatelessWidget {
  const GokigenMemoApp({super.key, required this.db});

  final AppDatabase db;

  @override
  Widget build(BuildContext context) {
    final dao = MemoDao(db);
    final memoRepo = MemoRepository(dao);
    final settingsRepo = SettingsRepository();
    final memoService = MemoService(memoRepo);

    return MultiProvider(
      providers: [
        Provider<AppDatabase>.value(value: db),
        Provider<MemoDao>.value(value: dao),
        Provider<MemoRepository>.value(value: memoRepo),
        Provider<SettingsRepository>.value(value: settingsRepo),
        Provider<MemoService>.value(value: memoService),
        Provider<AutoSaveService>(create: (_) => AutoSaveService()),
        ChangeNotifierProvider(
          create: (_) => MemoProvider(memoService)..loadMemoList(),
        ),
        ChangeNotifierProvider(
          create: (_) => SettingsProvider(settingsRepo)..load(),
        ),
        // 設定の読み込み完了後に、保存済みの並び順をメモ一覧へ反映する
        ChangeNotifierProxyProvider<SettingsProvider, MemoProvider>(
          create: (_) => throw UnimplementedError(),
          update: (_, settingsProvider, memoProvider) {
            final saved = settingsProvider.settings.sortOrder;
            if (memoProvider != null &&
                memoProvider.sortOrder.name != saved) {
              memoProvider.setSortOrder(SortOrderCodec.fromName(saved));
            }
            return memoProvider!;
          },
        ),
        ChangeNotifierProvider(create: (_) => EditorProvider()),
      ],
      child: Consumer<SettingsProvider>(
        builder: (context, settingsProvider, _) {
          final mode = _parseThemeMode(settingsProvider.settings.themeMode);
          final locale = _parseLocale(settingsProvider.settings.locale);
          return MaterialApp(
            title: _kAppTitle,
            themeMode: mode,
            locale: locale,
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
            theme: ThemeData(
              colorSchemeSeed: Colors.blue,
              useMaterial3: true,
            ),
            darkTheme: ThemeData(
              colorSchemeSeed: Colors.blue,
              useMaterial3: true,
              brightness: Brightness.dark,
            ),
            home: const HomeScreen(),
          );
        },
      ),
    );
  }
}
