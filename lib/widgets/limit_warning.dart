import 'package:material_ui/material_ui.dart';
import '../l10n/app_localizations.dart';
import '../utils/constants.dart';
import 'confirm_dialog.dart';

/// 文字数上限超過の警告ダイアログを表示する
Future<void> showLimitWarning(BuildContext context) {
  final l10n = AppLocalizations.of(context);
  return showConfirmDialog(
    context,
    title: l10n.limitWarningTitle,
    message: l10n.limitWarningMessage(AppConstants.kMaxContentLength),
    confirmLabel: l10n.understand,
    cancelLabel: '',
  );
}
