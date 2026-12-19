import 'package:material_ui/material_ui.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:provider/provider.dart';
import 'package:url_launcher/url_launcher.dart';
import '../l10n/app_localizations.dart';
import '../models/app_settings.dart';
import '../providers/settings_provider.dart';
import '../widgets/confirm_dialog.dart';
import '../widgets/settings_font_theme_section.dart';
import '../widgets/settings_ruled_section.dart';
import '../widgets/settings_theme_section.dart';

/// ライセンス表示タイル
class _LicenseTile extends StatelessWidget {
  const _LicenseTile();

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return FutureBuilder<PackageInfo>(
      // pubspec.yaml の version（versionName）をライセンスページに表示する
      future: PackageInfo.fromPlatform(),
      builder: (context, snapshot) {
        final version = snapshot.data?.version ?? '';
        return ListTile(
          leading: const Icon(Icons.description_outlined),
          title: Text(l10n.licenses),
          trailing: const Icon(Icons.chevron_right),
          onTap: () => showLicensePage(
            context: context,
            applicationName: l10n.appTitle,
            applicationVersion: version,
            applicationIcon: Image.asset(
              'images/memo_icon.png',
              width: 48,
              height: 48,
            ),
            applicationLegalese: '© 2026- GOKIGEN Project.',
          ),
        );
      },
    );
  }
}

/// すべての設定を初期値に戻すタイル
class _ResetSettingsTile extends StatelessWidget {
  const _ResetSettingsTile();

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return ListTile(
      leading: const Icon(Icons.settings_backup_restore),
      title: Text(l10n.resetSettings),
      onTap: () => _reset(context),
    );
  }

  Future<void> _reset(BuildContext context) async {
    final l10n = AppLocalizations.of(context);
    final confirmed = await showConfirmDialog(
      context,
      title: l10n.resetSettingsConfirmTitle,
      message: l10n.resetSettingsConfirmMessage,
      confirmLabel: l10n.ok,
    );
    if (!confirmed || !context.mounted) return;
    await context.read<SettingsProvider>().update(const AppSettings());
  }
}

/// 操作マニュアル（GitHub）を開くタイル
class _ManualTile extends StatelessWidget {
  const _ManualTile();

  static const _manualUrlJa =
      'https://github.com/MRSa/gokigen_memo/blob/main/docs/manual_ja.md';
  static const _manualUrlEn =
      'https://github.com/MRSa/gokigen_memo/blob/main/docs/manual_en.md';

  Future<void> _open(BuildContext context) async {
    // 表示言語に合わせてマニュアルの URL を切り替える
    final url = Localizations.localeOf(context).languageCode == 'ja'
        ? _manualUrlJa
        : _manualUrlEn;
    try {
      await launchUrl(Uri.parse(url), mode: LaunchMode.externalApplication);
    } catch (_) {
      if (!context.mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(url)),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return ListTile(
      leading: const Icon(Icons.menu_book_outlined),
      title: Text(l10n.manual),
      trailing: const Icon(Icons.open_in_new),
      onTap: () => _open(context),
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
          _ResetSettingsTile(),
          SizedBox(height: 24),
          _ManualTile(),
          SizedBox(height: 24),
          _LicenseTile(),
        ],
      ),
    );
  }
}
