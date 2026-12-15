import 'package:material_ui/material_ui.dart';
import '../l10n/app_localizations.dart';
import '../models/memo.dart';

/// メモメタデータ編集ダイアログ
/// 題名・サブタイトル・説明を編集し、「更新」ボタンで確定する
Future<void> showMemoMetaDialog(
  BuildContext context,
  Memo memo,
  void Function(String title, String? subtitle, String? description)
      onChanged,
) async {
  final l10n = AppLocalizations.of(context);
  final titleCtrl = TextEditingController(text: memo.title);
  final subtitleCtrl = TextEditingController(text: memo.subtitle ?? '');
  final descCtrl = TextEditingController(text: memo.description ?? '');

  final result = await showDialog<bool>(
    context: context,
    builder: (ctx) => AlertDialog(
      title: Text(l10n.editTitle),
      content: SizedBox(
        width: 400,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: titleCtrl,
              decoration: InputDecoration(labelText: l10n.title),
              autofocus: true,
              // 題名・サブタイトル編集中の Enter は更新確定として扱う
              // （説明は maxLines: 3 のため Enter を改行として受け付ける）
              onSubmitted: (_) => Navigator.pop(ctx, true),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: subtitleCtrl,
              decoration: InputDecoration(labelText: l10n.subtitle),
              onSubmitted: (_) => Navigator.pop(ctx, true),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: descCtrl,
              decoration: InputDecoration(labelText: l10n.description),
              maxLines: 3,
            ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(ctx, false),
          child: Text(l10n.cancel),
        ),
        FilledButton(
          onPressed: () => Navigator.pop(ctx, true),
          child: Text(l10n.update),
        ),
      ],
    ),
  );

  if (result == true) {
    onChanged(
      titleCtrl.text,
      subtitleCtrl.text.isEmpty ? null : subtitleCtrl.text,
      descCtrl.text.isEmpty ? null : descCtrl.text,
    );
  }
  titleCtrl.dispose();
  subtitleCtrl.dispose();
  descCtrl.dispose();
}
