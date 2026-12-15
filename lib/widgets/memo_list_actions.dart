import 'package:material_ui/material_ui.dart';
import '../l10n/app_localizations.dart';
import '../models/memo.dart';
import '../providers/memo_provider.dart';
import 'confirm_dialog.dart';
import 'memo_meta_dialog.dart';

/// メモカードの長押しメニューを表示し、選択されたアクションを実行する
Future<void> showMemoMenu(
  BuildContext context,
  MemoProvider provider,
  Memo memo,
) async {
  final l10n = AppLocalizations.of(context);
  final action = await showDialog<String>(
    context: context,
    builder: (ctx) => SimpleDialog(
      title: Text(memo.title),
      children: [
        if (!memo.isDeleted)
          SimpleDialogOption(
            onPressed: () => Navigator.pop(ctx, 'rename'),
            child: Text(l10n.renameTitle),
          )
        else
          SimpleDialogOption(
            onPressed: () => Navigator.pop(ctx, 'restore'),
            child: Text(l10n.restore),
          ),
        SimpleDialogOption(
          onPressed: () => Navigator.pop(ctx, 'delete'),
          child: Text(memo.isDeleted ? l10n.hardDelete : l10n.deleteToTrash),
        ),
      ],
    ),
  );
  if (action == 'rename' && context.mounted) {
    await showMemoMetaDialog(
      context,
      memo,
      (title, subtitle, description) =>
          provider.updateCurrentMeta(title, subtitle, description),
    );
  }
  if (action == 'restore' && context.mounted) {
    await restoreMemoConfirm(context, provider, memo);
  }
  if (action == 'delete' && context.mounted) {
    await deleteMemoConfirm(context, provider, memo);
  }
}

/// 復元確認（ゴミ箱からメモを復元する前に確認する）
Future<void> restoreMemoConfirm(
  BuildContext context,
  MemoProvider provider,
  Memo memo,
) async {
  final l10n = AppLocalizations.of(context);
  final confirmed = await showConfirmDialog(
    context,
    title: l10n.restoreConfirmTitle,
    message: l10n.restoreConfirmMessage(memo.title),
    confirmLabel: l10n.restore,
  );
  if (confirmed) await provider.restoreMemo(memo.id);
}

/// 削除確認（ゴミ箱移動 / 完全削除）
Future<void> deleteMemoConfirm(
  BuildContext context,
  MemoProvider provider,
  Memo memo,
) async {
  final l10n = AppLocalizations.of(context);
  final confirmed = await showConfirmDialog(
    context,
    title: memo.isDeleted ? l10n.hardDeleteConfirmTitle : l10n.deleteConfirmTitle,
    message: memo.isDeleted
        ? l10n.hardDeleteConfirmMessage(memo.title)
        : l10n.deleteConfirmMessage(memo.title),
    confirmLabel: memo.isDeleted ? l10n.delete : l10n.move,
  );
  if (!confirmed) return;
  if (memo.isDeleted) {
    await provider.hardDeleteMemo(memo.id);
  } else {
    await provider.deleteMemo(memo.id);
  }
}
