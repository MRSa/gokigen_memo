import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import '../l10n/app_localizations.dart';
import '../models/memo.dart';
import '../providers/memo_provider.dart';
import '../widgets/import_export_dialog.dart';
import 'memo_list_screen.dart';
import 'settings_screen.dart';

/// AppBar のアクションボタン群
class HomeAppBarActions extends StatelessWidget {
  const HomeAppBarActions({super.key, required this.memo});

  final Memo memo;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        IconButton(
          icon: const Icon(Icons.add),
          tooltip: l10n.newMemo,
          onPressed: () => context
              .read<MemoProvider>()
              .createMemo(title: l10n.untitled),
        ),
        // 検索機能は現在無効化（ロジックは残してある）
        // IconButton(
        //   icon: const Icon(Icons.search),
        //   tooltip: l10n.search,
        //   onPressed: () => context
        //       .read<EditorProvider>()
        //       .setSearching(!context.read<EditorProvider>().isSearching),
        // ),
        IconButton(
          icon: const Icon(Icons.list),
          tooltip: l10n.memoList,
          onPressed: () => _showMemoList(context),
        ),
        IconButton(
          icon: const Icon(Icons.import_export),
          tooltip: l10n.importExport,
          onPressed: () => showImportExportDialog(context),
        ),
        IconButton(
          icon: const Icon(Icons.settings),
          tooltip: l10n.settings,
          onPressed: () => Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const SettingsScreen()),
          ),
        ),
      ],
    );
  }

  void _showMemoList(BuildContext context) {
    showDialog(
      context: context,
      builder: (ctx) => const Dialog(
        insetPadding: EdgeInsets.zero,
        alignment: Alignment.topCenter,
        child: SizedBox(height: 500, child: MemoListScreen()),
      ),
    );
  }
}
