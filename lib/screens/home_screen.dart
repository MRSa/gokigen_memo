import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import '../l10n/app_localizations.dart';
import '../providers/memo_provider.dart';
import '../utils/shortcuts.dart';
import 'home_app_bar_actions.dart';
import 'home_body.dart';
import 'home_title_bar.dart';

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
      final memo = await provider.getLastEditedMemo();
      if (!mounted) return;
      final created = memo == null
          ? await provider.createMemo(
              title: AppLocalizations.of(context).untitled)
          : null;
      provider.selectMemo((created ?? memo!).id);
    }
    if (mounted) setState(() => _initialized = true);
  }

  @override
  Widget build(BuildContext context) {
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
        child: Scaffold(
          appBar: AppBar(
            title: HomeTitleBar(memo: memo),
            actions: [HomeAppBarActions(memo: memo)],
          ),
          body: HomeBody(memo: memo),
        ),
      ),
    );
  }
}
