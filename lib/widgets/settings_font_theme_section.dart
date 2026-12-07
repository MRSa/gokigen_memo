import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import '../l10n/app_localizations.dart';
import '../providers/settings_provider.dart';
import '../utils/constants.dart';

/// フォントサイズ・テーマ設定セクション
class SettingsFontThemeSection extends StatelessWidget {
  const SettingsFontThemeSection({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final settings = context.watch<SettingsProvider>().settings;
    final provider = context.read<SettingsProvider>();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(l10n.font, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
        const SizedBox(height: 8),
        Row(
          children: [
            const Text('A-'),
            Expanded(
              child: Slider(
                value: settings.defaultFontSize,
                min: AppConstants.kMinFontSize,
                max: AppConstants.kMaxFontSize,
                divisions: (AppConstants.kMaxFontSize - AppConstants.kMinFontSize).round(),
                label: '${settings.defaultFontSize.toInt()}pt',
                onChanged: (v) => provider.update(
                    settings.copyWith(defaultFontSize: v)),
              ),
            ),
            const Text('A+'),
            Padding(
              padding: const EdgeInsets.only(left: 8),
              child: Text('${settings.defaultFontSize.toInt()}pt'),
            ),
          ],
        ),
        const SizedBox(height: 16),
      ],
    );
  }
}
