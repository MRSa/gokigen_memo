import 'package:flutter_colorpicker/flutter_colorpicker.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import '../l10n/app_localizations.dart';
import '../models/app_settings.dart';
import '../providers/settings_provider.dart';
import '../utils/constants.dart';

/// 罫線設定セクション
class SettingsRuledSection extends StatelessWidget {
  const SettingsRuledSection({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final settings = context.watch<SettingsProvider>().settings;
    final provider = context.read<SettingsProvider>();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(l10n.ruledLines, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
        const SizedBox(height: 8),
        SwitchListTile(
          title: Text(l10n.showRuledLines),
          value: settings.showRuledLines,
          onChanged: (v) => provider.update(settings.copyWith(showRuledLines: v)),
        ),
        if (settings.showRuledLines) ...[
          ListTile(
            title: Text(l10n.ruledLineColor),
            trailing: _ColorSwatch(color: settings.ruledLineColor),
            onTap: () => _showColorPicker(context, l10n, settings, provider),
          ),
          if (settings.ruledLineColor.toUpperCase() !=
              AppConstants.kDefaultRuledLineColor.toUpperCase())
            ListTile(
              leading: const Icon(Icons.undo),
              title: Text(l10n.resetRuledLineColor),
              onTap: () => provider.update(
                  settings.copyWith(ruledLineColor: AppConstants.kDefaultRuledLineColor)),
            ),
          ListTile(
            title: Text(l10n.ruledLineThickness),
            trailing: DropdownButton<int>(
              value: settings.ruledLineThickness,
              items: const [
                DropdownMenuItem(value: 1, child: Text('1px')),
                DropdownMenuItem(value: 2, child: Text('2px')),
                DropdownMenuItem(value: 3, child: Text('3px')),
              ],
              onChanged: (v) {
                if (v != null) provider.update(settings.copyWith(ruledLineThickness: v));
              },
            ),
          ),
        ],
      ],
    );
  }

  void _showColorPicker(BuildContext context, AppLocalizations l10n, AppSettings settings, SettingsProvider provider) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(l10n.selectColor),
        content: SizedBox(
          width: 300,
          child: BlockPicker(
            pickerColor: _parseColor(settings.ruledLineColor),
            onColorChanged: (color) => provider.update(
              settings.copyWith(ruledLineColor: _toHex(color)),
            ),
          ),
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx), child: Text(l10n.close)),
        ],
      ),
    );
  }
}

Color _parseColor(String hex) {
  final clean = hex.replaceFirst('#', '');
  final value = int.tryParse(clean, radix: 16) ?? 0xB3D4E6;
  return Color(0xFF000000 | value);
}

String _toHex(Color color) {
  final value = color.toARGB32() & 0xFFFFFF;
  return '#${value.toRadixString(16).padLeft(6, '0').toUpperCase()}';
}

class _ColorSwatch extends StatelessWidget {
  const _ColorSwatch({required this.color});
  final String color;

  @override
  Widget build(BuildContext context) {
    final clean = color.replaceFirst('#', '');
    final value = int.tryParse(clean, radix: 16) ?? 0xB3D4E6;
    return Container(
      width: 32, height: 32,
      decoration: BoxDecoration(
        color: Color(0xFF000000 | value),
        borderRadius: BorderRadius.circular(4),
        border: Border.all(color: Colors.grey),
      ),
    );
  }
}
