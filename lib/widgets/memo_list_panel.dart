import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import '../l10n/app_localizations.dart';
import '../models/memo.dart';
import '../providers/memo_provider.dart';
import '../utils/date_formatter.dart';

/// 入力済メモ一覧パネル（横折り畳み、トグルは画面上部）
class MemoListPanel extends StatefulWidget {
  const MemoListPanel({super.key});

  @override
  State<MemoListPanel> createState() => _MemoListPanelState();
}

class _MemoListPanelState extends State<MemoListPanel> {
  bool _expanded = false;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final provider = context.watch<MemoProvider>();
    final memos = provider.memoList;
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        if (_expanded)
          SizedBox(
            width: 240,
            child: ListView.builder(
              padding: const EdgeInsets.only(bottom: 20),
              itemCount: memos.length,
              itemBuilder: (ctx, i) => _MemoTile(
                memo: memos[i],
                isCurrent: provider.currentMemo?.id == memos[i].id,
                onTap: () => provider.selectMemo(memos[i].id),
              ),
            ),
          ),
        if (_expanded) const VerticalDivider(width: 1),
        _buildToggle(context, l10n, memos.length),
      ],
    );
  }

  Widget _buildToggle(
      BuildContext context, AppLocalizations l10n, int count) {
    return InkWell(
      onTap: () => setState(() => _expanded = !_expanded),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 8),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(_expanded ? Icons.chevron_left : Icons.chevron_right, size: 18),
            const SizedBox(height: 2),
            RotatedBox(
              quarterTurns: 3,
              child: Text(
                '${l10n.memoList} ($count)',
                style: Theme.of(context).textTheme.bodySmall,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _MemoTile extends StatelessWidget {
  const _MemoTile({
    required this.memo,
    required this.isCurrent,
    required this.onTap,
  });

  final Memo memo;
  final bool isCurrent;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return ListTile(
      dense: true,
      selected: isCurrent,
      selectedTileColor: theme.colorScheme.secondaryContainer,
      title: Text(
        memo.title,
        style: isCurrent
            ? theme.textTheme.titleSmall
                ?.copyWith(fontWeight: FontWeight.bold)
            : theme.textTheme.bodyMedium,
        overflow: TextOverflow.ellipsis,
      ),
      subtitle: Text(
        DateFormatter.formatFull(memo.updatedAt),
        style: theme.textTheme.bodySmall,
      ),
      trailing: isCurrent
          ? Icon(Icons.visibility, size: 16, color: theme.colorScheme.primary)
          : null,
      onTap: onTap,
    );
  }
}