import 'package:material_ui/material_ui.dart';
import '../l10n/app_localizations.dart';
import '../widgets/settings_font_theme_section.dart';
import '../widgets/settings_ruled_section.dart';
import '../widgets/settings_theme_section.dart';

/// ライセンス表示タイル
class _LicenseTile extends StatelessWidget {
  const _LicenseTile();

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return ListTile(
      leading: const Icon(Icons.description_outlined),
      title: Text(l10n.licenses),
      trailing: const Icon(Icons.chevron_right),
      onTap: () => showLicensePage(
        context: context,
        applicationName: l10n.appTitle,
        applicationVersion: '1.0.0',
        applicationLegalese: '© 2026 gokigen_memo',
      ),
    );
  }
}

/// 設定画面
class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Scaffold(
      appBar: AppBar(title: Text(l10n.settings)),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: const [
          SettingsFontThemeSection(),
          SizedBox(height: 24),
          SettingsRuledSection(),
          SizedBox(height: 24),
          SettingsThemeSection(),
          SizedBox(height: 24),
          _LicenseTile(),
        ],
      ),
    );
  }
}
