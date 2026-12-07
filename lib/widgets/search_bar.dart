import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import '../l10n/app_localizations.dart';
import '../providers/editor_provider.dart';
import 'replace_row.dart';

/// 検索・置換バー
class SearchBar extends StatefulWidget {
  const SearchBar({
    super.key,
    required this.onSearchNext,
    required this.onSearchPrevious,
    required this.onReplaceOne,
    required this.onReplaceAll,
    required this.onClose,
    this.onQueryChanged,
  });

  final VoidCallback onSearchNext;
  final VoidCallback onSearchPrevious;
  final VoidCallback onReplaceOne;
  final VoidCallback onReplaceAll;
  final VoidCallback onClose;
  final ValueChanged<String>? onQueryChanged;

  @override
  State<SearchBar> createState() => _SearchBarState();
}

class _SearchBarState extends State<SearchBar> {
  late final TextEditingController _query;

  @override
  void initState() {
    super.initState();
    _query = TextEditingController(text: context.read<EditorProvider>().searchQuery);
  }

  @override
  void dispose() {
    _query.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final editor = context.watch<EditorProvider>();
    return Container(
      color: Theme.of(context).colorScheme.surfaceContainerHighest,
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      child: Column(
        children: [
          Row(
            children: [
              Expanded(
                child: TextField(
                  controller: _query,
                  autofocus: true,
                  decoration: InputDecoration(
                    isDense: true,
                    hintText: l10n.search,
                    border: const OutlineInputBorder(),
                  ),
                  onChanged: (v) {
                    editor.setSearchQuery(v);
                    widget.onQueryChanged?.call(v);
                  },
                  onSubmitted: (_) => widget.onSearchNext(),
                ),
              ),
              IconButton(
                icon: const Icon(Icons.arrow_upward, size: 20),
                tooltip: l10n.previous,
                onPressed: widget.onSearchPrevious,
              ),
              IconButton(
                icon: const Icon(Icons.arrow_downward, size: 20),
                tooltip: l10n.next,
                onPressed: widget.onSearchNext,
              ),
              IconButton(
                icon: const Icon(Icons.close, size: 20),
                tooltip: l10n.close,
                onPressed: widget.onClose,
              ),
            ],
          ),
          ReplaceRow(
            onReplaceOne: widget.onReplaceOne,
            onReplaceAll: widget.onReplaceAll,
          ),
        ],
      ),
    );
  }
}
