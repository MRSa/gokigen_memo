import 'package:material_ui/material_ui.dart';
import '../l10n/app_localizations.dart';
import '../models/memo.dart';
import '../utils/date_formatter.dart';

/// メモ一覧カード
class MemoCard extends StatelessWidget {
  const MemoCard({
    super.key,
    required this.memo,
    required this.onTap,
    required this.onLongPress,
    this.onMoveToTrash,
  });

  final Memo memo;
  final VoidCallback onTap;
  final VoidCallback onLongPress;
  /// 「ゴミ箱に移動」アイコンのコールバック。null の場合はアイコンを表示しない
  final VoidCallback? onMoveToTrash;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        onLongPress: onLongPress,
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(
                      memo.title,
                      style: Theme.of(context).textTheme.titleMedium,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  if (memo.isDeleted)
                    const Icon(Icons.delete_outline, size: 18),
                  if (onMoveToTrash != null)
                    IconButton(
                      icon: const Icon(Icons.delete_outline, size: 18),
                      tooltip: l10n.deleteToTrash,
                      visualDensity: VisualDensity.compact,
                      onPressed: onMoveToTrash,
                    ),
                ],
              ),
              if (memo.subtitle != null && memo.subtitle!.isNotEmpty)
                Padding(
                  padding: const EdgeInsets.only(top: 2),
                  child: Text(
                    memo.subtitle!,
                    style: Theme.of(context).textTheme.bodySmall,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              const SizedBox(height: 6),
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  Text(
                    '${l10n.created}: ${DateFormatter.formatFull(memo.createdAt)}',
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                  const SizedBox(width: 16),
                  Text(
                    '${l10n.updated}: ${DateFormatter.formatFull(memo.updatedAt)}',
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
