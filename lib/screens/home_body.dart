import 'package:material_ui/material_ui.dart';
import '../models/memo.dart';
import '../widgets/memo_list_panel.dart';
import 'editor_screen.dart';

/// メイン画面の本文レイアウト
/// 横長 (幅 >= 600): 左端に横折り畳みメモ一覧パネル
/// 縦長 (幅 < 600): メモ一覧パネルは非表示（AppBar の一覧ボタンで表示）
class HomeBody extends StatelessWidget {
  const HomeBody({super.key, required this.memo});

  final Memo memo;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        if (constraints.maxWidth >= 600) {
          return Row(
            children: [
              MemoListPanel(),
              Expanded(child: EditorScreen(memo: memo)),
            ],
          );
        }
        return EditorScreen(memo: memo);
      },
    );
  }
}