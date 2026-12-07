import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import '../l10n/app_localizations.dart';
import '../providers/editor_provider.dart';

/// 置換行（置換テキスト + 置換ボタン + 大文字小文字区別）
class ReplaceRow extends StatefulWidget {
  const ReplaceRow({
    super.key,
    required this.onReplaceOne,
    required this.onReplaceAll,
  });

  final VoidCallback onReplaceOne;
  final VoidCallback onReplaceAll;

  @override
  State<ReplaceRow> createState() => _ReplaceRowState();
}

class _ReplaceRowState extends State<ReplaceRow> {
  late final TextEditingController _replace;

  @override
  void initState() {
    super.initState();
    _replace = TextEditingController(text: context.read<EditorProvider>().replaceText);
  }

  @override
  void dispose() {
    _replace.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final editor = context.watch<EditorProvider>();
    return Row(
      children: [
        Expanded(
          child: TextField(
            controller: _replace,
            decoration: InputDecoration(
              isDense: true,
              hintText: l10n.replace,
              border: const OutlineInputBorder(),
            ),
            onChanged: editor.setReplaceText,
          ),
        ),
        TextButton(onPressed: widget.onReplaceOne, child: Text(l10n.replaceOne)),
        TextButton(onPressed: widget.onReplaceAll, child: Text(l10n.replaceAll)),
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Checkbox(
              value: editor.caseSensitive,
              onChanged: (v) => editor.setCaseSensitive(v ?? false),
            ),
            const Text('Aa'),
          ],
        ),
      ],
    );
  }
}
