import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import '../l10n/app_localizations.dart';
import '../providers/editor_provider.dart';
import '../utils/constants.dart';

/// フォントサイズ操作ウィジェット（A- / A+）
class FontSizeControl extends StatelessWidget {
  const FontSizeControl({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final editor = context.watch<EditorProvider>();
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        IconButton(
          icon: const Text('A-'),
          onPressed: editor.fontSize <= AppConstants.kMinFontSize
              ? null
              : editor.decreaseFontSize,
          tooltip: l10n.fontSmaller,
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8),
          child: Text(
            '${editor.fontSize.toInt()}pt',
            style: Theme.of(context).textTheme.bodyMedium,
          ),
        ),
        IconButton(
          icon: const Text('A+'),
          onPressed: editor.fontSize >= AppConstants.kMaxFontSize
              ? null
              : editor.increaseFontSize,
          tooltip: l10n.fontLarger,
        ),
      ],
    );
  }
}
