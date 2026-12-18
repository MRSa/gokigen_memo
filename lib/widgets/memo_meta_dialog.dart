import 'package:material_ui/material_ui.dart';
import '../l10n/app_localizations.dart';
import '../models/memo.dart';

class _MemoMetaResult {
  const _MemoMetaResult({
    required this.title,
    required this.subtitle,
    required this.description,
  });

  final String title;
  final String? subtitle;
  final String? description;
}

/// メモメタデータ編集ダイアログ
/// 題名: Enterでサブタイトルへ移動
/// サブタイトル: Enterで更新確定（IME変換中は無視）
/// 説明: Enterで改行
Future<void> showMemoMetaDialog(
  BuildContext context,
  Memo memo,
  void Function(String title, String? subtitle, String? description)
      onChanged,
) async {
  final result = await showDialog<_MemoMetaResult>(
    context: context,
    builder: (ctx) => _MemoMetaDialog(memo: memo),
  );

  if (result != null) {
    onChanged(result.title, result.subtitle, result.description);
  }
}

class _MemoMetaDialog extends StatefulWidget {
  const _MemoMetaDialog({required this.memo});

  final Memo memo;

  @override
  State<_MemoMetaDialog> createState() => _MemoMetaDialogState();
}

class _MemoMetaDialogState extends State<_MemoMetaDialog> {
  late final TextEditingController _titleCtrl;
  late final TextEditingController _subtitleCtrl;
  late final TextEditingController _descCtrl;

  late final FocusNode _titleFocus;
  late final FocusNode _subtitleFocus;
  late final FocusNode _descFocus;

  @override
  void initState() {
    super.initState();
    _titleCtrl = TextEditingController(text: widget.memo.title);
    _subtitleCtrl = TextEditingController(text: widget.memo.subtitle ?? '');
    _descCtrl = TextEditingController(text: widget.memo.description ?? '');

    _titleFocus = FocusNode();
    _subtitleFocus = FocusNode();
    _descFocus = FocusNode();
  }

  @override
  void dispose() {
    _titleCtrl.dispose();
    _subtitleCtrl.dispose();
    _descCtrl.dispose();

    _titleFocus.dispose();
    _subtitleFocus.dispose();
    _descFocus.dispose();
    super.dispose();
  }

  bool _isComposing(TextEditingController controller) {
    final composing = controller.value.composing;
    return composing.isValid && !composing.isCollapsed;
  }

  void _handleTitleSubmitted() {
    if (_isComposing(_titleCtrl)) return;
    _subtitleFocus.requestFocus();
  }

  void _handleSubtitleSubmitted() {
    if (_isComposing(_subtitleCtrl)) return;
    _submit();
  }

  void _submit() {
    final subtitle = _subtitleCtrl.text;
    final description = _descCtrl.text;
    Navigator.pop(
      context,
      _MemoMetaResult(
        title: _titleCtrl.text,
        subtitle: subtitle.isEmpty ? null : subtitle,
        description: description.isEmpty ? null : description,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    return AlertDialog(
      title: Text(l10n.editTitle),
      content: SizedBox(
        width: 400,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: _titleCtrl,
              focusNode: _titleFocus,
              autofocus: true,
              decoration: InputDecoration(labelText: l10n.title),
              textInputAction: TextInputAction.next,
              onSubmitted: (_) => _handleTitleSubmitted(),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _subtitleCtrl,
              focusNode: _subtitleFocus,
              decoration: InputDecoration(labelText: l10n.subtitle),
              textInputAction: TextInputAction.done,
              onSubmitted: (_) => _handleSubtitleSubmitted(),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _descCtrl,
              focusNode: _descFocus,
              decoration: InputDecoration(labelText: l10n.description),
              keyboardType: TextInputType.multiline,
              textInputAction: TextInputAction.newline,
              maxLines: 3,
            ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: Text(l10n.cancel),
        ),
        FilledButton(
          onPressed: _submit,
          child: Text(l10n.update),
        ),
      ],
    );
  }
}
