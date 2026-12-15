import 'package:material_ui/material_ui.dart' hide SearchBar;
import 'package:provider/provider.dart';
import '../models/memo.dart';
import '../providers/editor_provider.dart';
import '../providers/memo_provider.dart';
import '../providers/settings_provider.dart';
import '../services/auto_save_service.dart';
import '../services/editor_search.dart';
import '../services/undo_redo_service.dart';
import '../utils/constants.dart';
import '../widgets/char_count_indicator.dart';
import '../widgets/limit_warning.dart';
import '../widgets/ruled_text_field.dart';
import '../widgets/search_bar.dart';

/// メモ編集画面
class EditorScreen extends StatefulWidget {
  const EditorScreen({super.key, required this.memo});

  final Memo memo;

  @override
  State<EditorScreen> createState() => _EditorScreenState();
}

class _EditorScreenState extends State<EditorScreen> {
  late final TextEditingController _controller;
  late final AutoSaveService _autoSave;
  late final EditorSearch _search;
  late final UndoRedoService _undoRedo;
  bool _limitExceeded = false;
  double _appliedFontSize = 0;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController(text: widget.memo.content);
    _autoSave = context.read<AutoSaveService>();
    _search = EditorSearch(_controller);
    _undoRedo = UndoRedoService()..attach(_controller);
    _controller.addListener(_onTextChanged);
    _syncDefaultFontSize();
  }

  /// 設定の既定フォントサイズを編集プロバイダに反映する。
  /// 設定画面での変更は再起動をまたいで保持されるが、編集画面の
  /// 一時変更（A-/A+）は設定値が変わった時にリセットされる
  void _syncDefaultFontSize() {
    final size = context.read<SettingsProvider>().settings.defaultFontSize;
    if (size == _appliedFontSize) return;
    _appliedFontSize = size;
    context.read<EditorProvider>().applyDefaultFontSize(size);
  }

  void _onTextChanged() {
    final text = _controller.text;
    _undoRedo.record(text);
    _autoSave.scheduleSave(
        () => context.read<MemoProvider>().updateCurrentContent(text));
    if (text.length > AppConstants.kMaxContentLength && !_limitExceeded) {
      _limitExceeded = true;
      if (mounted) showLimitWarning(context);
    }
  }

  @override
  void didUpdateWidget(EditorScreen old) {
    super.didUpdateWidget(old);
    if (old.memo.id != widget.memo.id) {
      _controller.text = widget.memo.content;
      _limitExceeded = false;
    }
  }

  @override
  void dispose() {
    _controller.removeListener(_onTextChanged);
    _autoSave.cancelSave();
    _undoRedo.detach();
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final settings = context.watch<SettingsProvider>().settings;
    final editor = context.watch<EditorProvider>();
    // 設定のフォントサイズが変更されていれば編集プロバイダに反映する
    _syncDefaultFontSize();
    return Column(
      children: [
        if (editor.isSearching)
          SearchBar(
            onSearchNext: () { _search.updateHighlights(editor); _search.searchNext(editor); },
            onSearchPrevious: () { _search.updateHighlights(editor); _search.searchPrevious(editor); },
            onReplaceOne: () => _search.replaceOne(editor),
            onReplaceAll: () => _search.replaceAll(editor),
            onClose: () { editor.setSearching(false); editor.setHighlightRanges([]); },
            onQueryChanged: (v) => _search.updateHighlights(editor),
          ),
        Expanded(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: RuledTextField(
              controller: _controller,
              fontSize: editor.fontSize,
              settings: settings,
              highlightRanges: editor.highlightRanges,
            ),
          ),
        ),
        CharCountIndicator(length: _controller.text.length),
      ],
    );
  }
}