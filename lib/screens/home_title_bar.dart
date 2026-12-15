import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import '../l10n/app_localizations.dart';
import '../models/memo.dart';
import '../providers/memo_provider.dart';
import '../widgets/memo_list_actions.dart';
import '../widgets/memo_meta_dialog.dart';

/// ホーム画面の AppBar タイトル。
/// タイトルタップでメタデータ編集、ゴミ箱内メモでは「完全に削除」「復元」を配置する
class HomeTitleBar extends StatelessWidget {
  const HomeTitleBar({super.key, required this.memo});

  final Memo memo;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Row(
      children: [
        // タイトルを左隣に配置する「ゴミ箱内データ」アイコン（ゴミ箱内メモのみ）
        if (memo.isDeleted)
          IconButton(
            icon: const Icon(Icons.delete_forever, size: 18),
            tooltip: l10n.hardDelete,
            onPressed: () => deleteMemoConfirm(
                context, context.read<MemoProvider>(), memo),
          ),
        // タイトルタップでメタデータ編集ダイアログを表示する
        Expanded(
          child: InkWell(
            onTap: () => _editMeta(context),
            child: Text(
              memo.title,
              style: const TextStyle(
                decoration: TextDecoration.underline,
                decorationStyle: TextDecorationStyle.dotted,
              ),
            ),
          ),
        ),
        if (memo.isDeleted)
          // ごみ箱内のメモでは「題名編集」の代わりに「復元」を配置する
          IconButton(
            icon: const Icon(Icons.restore, size: 18),
            tooltip: l10n.restore,
            onPressed: () => restoreMemoConfirm(
                context, context.read<MemoProvider>(), memo),
          )
        else ...[
          IconButton(
            icon: const Icon(Icons.edit, size: 18),
            tooltip: l10n.renameTitle,
            onPressed: () => _editMeta(context),
          ),
          // ごみ箱内のメモ表示中は「ゴミ箱へ移動」アイコンを表示しない
          IconButton(
            icon: const Icon(Icons.delete_outline, size: 18),
            tooltip: l10n.deleteToTrash,
            onPressed: () => deleteMemoConfirm(
                context, context.read<MemoProvider>(), memo),
          ),
        ],
      ],
    );
  }

  void _editMeta(BuildContext context) {
    showMemoMetaDialog(
      context,
      memo,
      (title, subtitle, description) => context
          .read<MemoProvider>()
          .updateCurrentMeta(title, subtitle, description),
    );
  }
}