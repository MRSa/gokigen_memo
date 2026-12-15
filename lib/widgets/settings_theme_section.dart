import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import '../l10n/app_localizations.dart';
import '../providers/settings_provider.dart';

/// テーマ・言語設定セクション
class SettingsThemeSection extends StatelessWidget {
  const SettingsThemeSection({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final settings = context.watch<SettingsProvider>().settings;
    final provider = context.read<SettingsProvider>();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(l10n.theme, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
        const SizedBox(height: 8),
        DropdownButtonFormField<String>(
          initialValue: settings.themeMode,
          decoration: InputDecoration(labelText: l10n.themeMode),
          items: [
            DropdownMenuItem(value: 'light', child: Text(l10n.themeLight)),
            DropdownMenuItem(value: 'dark', child: Text(l10n.themeDark)),
            DropdownMenuItem(value: 'system', child: Text(l10n.themeSystem)),
          ],
          onChanged: (v) {
            if (v != null) provider.update(settings.copyWith(themeMode: v));
          },
        ),
        const SizedBox(height: 16),
        Text(l10n.language, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
        const SizedBox(height: 8),
        DropdownButtonFormField<String?>(
          initialValue: settings.locale,
          decoration: InputDecoration(labelText: l10n.displayLanguage),
          items: [
            DropdownMenuItem(value: null, child: Text(l10n.langSystem)),
            DropdownMenuItem(value: 'ja', child: Text(l10n.langJa)),
            DropdownMenuItem(value: 'en', child: Text(l10n.langEn)),
          ],
          onChanged: (v) => provider.update(
            v == null
                ? settings.copyWith(clearLocale: true)
                : settings.copyWith(locale: v),
          ),
        ),
      ],
    );
  }
}
