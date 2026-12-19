import 'package:material_ui/material_ui.dart';
import '../l10n/app_localizations.dart';
import '../models/memo.dart';

typedef _MetaResult = (String title, String? subtitle, String? description);

Future<void> showMemoMetaDialog(
  BuildContext context,
  Memo memo,
  void Function(String title, String? subtitle, String? description) onChanged,
) async {
  final r = await showDialog<_MetaResult>(
    context: context,
    builder: (_) => _MemoMetaDialog(memo: memo),
  );
  if (r != null) onChanged(r.$1, r.$2, r.$3);
}

class _MemoMetaDialog extends StatefulWidget {
  const _MemoMetaDialog({required this.memo});
  final Memo memo;

  @override
  State<_MemoMetaDialog> createState() => _MemoMetaDialogState();
}

class _MemoMetaDialogState extends State<_MemoMetaDialog> {
  late final _title = TextEditingController(text: widget.memo.title);
  late final _sub = TextEditingController(text: widget.memo.subtitle ?? '');
  late final _desc = TextEditingController(text: widget.memo.description ?? '');
  final _subFocus = FocusNode();

  @override
  void dispose() {
    for (final c in [_title, _sub, _desc]) {
      c.dispose();
    }
    _subFocus.dispose();
    super.dispose();
  }

  bool _composing(TextEditingController c) =>
      c.value.composing.isValid && !c.value.composing.isCollapsed;

  void _submit() {
    final s = _sub.text;
    final d = _desc.text;
    Navigator.pop(context, (_title.text, s.isEmpty ? null : s, d.isEmpty ? null : d));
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
              controller: _title,
              autofocus: true,
              decoration: InputDecoration(labelText: l10n.title),
              textInputAction: TextInputAction.next,
              onSubmitted: (_) {
                if (!_composing(_title)) _subFocus.requestFocus();
              },
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _sub,
              focusNode: _subFocus,
              decoration: InputDecoration(labelText: l10n.subtitle),
              textInputAction: TextInputAction.done,
              onSubmitted: (_) {
                if (!_composing(_sub)) _submit();
              },
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _desc,
              decoration: InputDecoration(labelText: l10n.description),
              keyboardType: TextInputType.multiline,
              textInputAction: TextInputAction.newline,
              maxLines: 3,
            ),
          ],
        ),
      ),
      actions: [
        TextButton(onPressed: () => Navigator.pop(context), child: Text(l10n.cancel)),
        FilledButton(onPressed: _submit, child: Text(l10n.update)),
      ],
    );
  }
}
