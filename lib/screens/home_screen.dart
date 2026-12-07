import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import '../l10n/app_localizations.dart';
import '../models/memo.dart';
import '../providers/memo_provider.dart';
import '../utils/shortcuts.dart';
import '../widgets/memo_meta_dialog.dart';
import 'home_app_bar_actions.dart';
import 'home_body.dart';

/// メイン画面（起動時に直前のメモを表示）
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  bool _initialized = false;

  @override
  void initState() {
    super.initState();
    _initMemo();
  }

  Future<void> _initMemo() async {
    final provider = context.read<MemoProvider>();
    if (provider.currentMemo == null) {
      Memo? memo = await provider.getLastEditedMemo();
      memo ??= await provider.createMemo();
      provider.selectMemo(memo.id);
    }
    if (mounted) setState(() => _initialized = true);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final memo = context.watch<MemoProvider>().currentMemo;
    if (!_initialized || memo == null) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }
    return Shortcuts(
      shortcuts: kShortcuts,
      child: Actions(
        actions: <Type, Action<Intent>>{
          NewMemoIntent: NewMemoAction(),
          SearchIntent: SearchAction(),
          ReplaceIntent: ReplaceAction(),
          SaveIntent: SaveAction(),
          DeleteMemoIntent: DeleteMemoAction(),
          FontIncreaseIntent: FontIncreaseAction(),
          FontDecreaseIntent: FontDecreaseAction(),
        },
        child: Builder(
          builder: (context) => Scaffold(
            appBar: AppBar(
              title: Row(
                children: [
                  Expanded(
                    child: InkWell(
                      onTap: () => showMemoMetaDialog(
                        context,
                        memo,
                        (title, subtitle, description) => context
                            .read<MemoProvider>()
                            .updateCurrentMeta(title, subtitle, description),
                      ),
                      child: Text(
                        memo.title,
                        style: TextStyle(
                          decoration: TextDecoration.underline,
                          decorationStyle: TextDecorationStyle.dotted,
                        ),
                      ),
                    ),
                  ),
                  IconButton(
                    icon: const Icon(Icons.edit, size: 18),
                    tooltip: l10n.renameTitle,
                    onPressed: () => showMemoMetaDialog(
                      context,
                      memo,
                      (title, subtitle, description) => context
                          .read<MemoProvider>()
                          .updateCurrentMeta(title, subtitle, description),
                    ),
                  ),
                ],
              ),
              actions: [HomeAppBarActions(memo: memo)],
            ),
            body: HomeBody(memo: memo),
          ),
        ),
      ),
    );
  }
}