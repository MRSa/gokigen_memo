import 'package:material_ui/material_ui.dart';
import '../l10n/app_localizations.dart';
import '../utils/constants.dart';

/// 文字数カウント表示（ステータスバー）
class CharCountIndicator extends StatelessWidget {
  const CharCountIndicator({super.key, required this.length});

  final int length;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final isWarning = length > AppConstants.kMaxContentLength * 0.9;
    final isError = length >= AppConstants.kMaxContentLength;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      color: Theme.of(context).colorScheme.surfaceContainerHighest,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            l10n.charCount(length, AppConstants.kMaxContentLength),
            style: TextStyle(
              color: isError
                  ? Colors.red
                  : isWarning
                      ? Colors.orange
                      : null,
            ),
          ),
          Text(l10n.saved),
        ],
      ),
    );
  }
}
