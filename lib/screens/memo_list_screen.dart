import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import '../data/memo_repository.dart';
import '../l10n/app_localizations.dart';
import '../models/memo.dart';
import '../providers/memo_provider.dart';
import '../widgets/confirm_dialog.dart';
import '../widgets/memo_card.dart';
import '../widgets/memo_list_actions.dart';

/// メモ一覧画面
class MemoListScreen extends StatelessWidget {
  const MemoListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final provider = context.watch<MemoProvider>();
    final memos = provider.showTrash ? provider.trashList : provider.memoList;
    return Column(
      children: [
        _buildHeader(context, l10n, provider, memos.length),
        _buildToolbar(context, l10n, provider),
        Expanded(
          child: memos.isEmpty
              ? Center(child: Text(l10n.noMemos))
              : ListView.separated(
                  padding: const EdgeInsets.only(bottom: 4),
                  itemCount: memos.length,
                  separatorBuilder: (_, _) => const SizedBox(height: 4),
                  itemBuilder: (ctx, i) => MemoCard(
                    memo: memos[i],
                    onTap: () => _openMemo(ctx, provider, memos[i]),
                    onLongPress: () => showMemoMenu(ctx, provider, memos[i]),
                    // メモ一覧表示中のみ「ゴミ箱に移動」アイコンを表示する
                    onMoveToTrash: provider.showTrash
                        ? null
                        : () => deleteMemoConfirm(ctx, provider, memos[i]),
                  ),
                ),
        ),
        const SizedBox(height: 14),
      ],
    );
  }

  /// 現在の表示モード（メモ一覧 / ゴミ箱）をタイトルで明示する。
  /// タップでも一覧モードを切り替えられる
  Widget _buildHeader(BuildContext context, AppLocalizations l10n,
      MemoProvider provider, int count) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 0),
      child: Row(
        children: [
          InkWell(
            onTap: () => provider.setShowTrash(!provider.showTrash),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  provider.showTrash
                      ? Icons.delete_outline
                      : Icons.note_outlined,
                  size: 20,
                ),
                const SizedBox(width: 8),
                Text(
                  '${provider.showTrash ? l10n.trash : l10n.memoList} ($count)',
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.bold,
                        decoration: TextDecoration.underline,
                        decorationStyle: TextDecorationStyle.dotted,
                      ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildToolbar(
      BuildContext context, AppLocalizations l10n, MemoProvider provider) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      child: Row(
        children: [
          Expanded(
            child: DropdownButtonHideUnderline(
              child: DropdownButton<SortOrder>(
                value: provider.sortOrder,
                onChanged: (v) {
                  if (v != null) provider.setSortOrder(v);
                },
                items: [
                  DropdownMenuItem(
                      value: SortOrder.updatedAtDesc, child: Text(l10n.sortUpdatedAt)),
                  DropdownMenuItem(
                      value: SortOrder.createdAtDesc, child: Text(l10n.sortCreatedAt)),
                  DropdownMenuItem(
                      value: SortOrder.titleAsc, child: Text(l10n.sortTitle)),
                ],
              ),
            ),
          ),
          // ゴミ箱表示中は「ゴミ箱を空にする」を左、「メモ一覧に切り替え」を右に配置する
          if (provider.showTrash && provider.trashList.isNotEmpty)
            IconButton(
              icon: const Icon(Icons.delete_forever),
              tooltip: l10n.emptyTrash,
              onPressed: () => _emptyTrash(context, provider),
            ),
          IconButton(
            icon: Icon(provider.showTrash ? Icons.folder : Icons.delete_outline),
            tooltip: provider.showTrash ? l10n.memoList : l10n.trash,
            onPressed: () => provider.setShowTrash(!provider.showTrash),
          ),
        ],
      ),
    );
  }

  Future<void> _openMemo(
      BuildContext context, MemoProvider provider, Memo memo) async {
    await provider.selectMemo(memo.id);
    if (context.mounted) Navigator.of(context).pop();
  }

  Future<void> _emptyTrash(BuildContext context, MemoProvider provider) async {
    final l10n = AppLocalizations.of(context);
    final confirmed = await showConfirmDialog(
      context,
      title: l10n.emptyTrashConfirmTitle,
      message: l10n.emptyTrashConfirmMessage,
      confirmLabel: l10n.delete,
    );
    if (confirmed) await provider.emptyTrash();
  }
}
