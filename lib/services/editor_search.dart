import 'package:material_ui/material_ui.dart';
import '../providers/editor_provider.dart';
import 'search_service.dart';

/// エディタの検索・置換アクションを制御するヘルパー
class EditorSearch {
  EditorSearch(this.controller);

  final TextEditingController controller;
  final SearchService service = SearchService();

  /// 検索の起点となるオフセットを返す。
  /// 選択範囲がある場合はその終端、 otherwise 現在のカーソル位置。
  int _from() {
    final sel = controller.selection;
    if (sel.isValid && !sel.isCollapsed) return sel.end;
    return sel.baseOffset.clamp(0, controller.text.length);
  }

  void _select(int index, int length) {
    controller.selection =
        TextSelection(baseOffset: index, extentOffset: index + length);
  }

  void searchNext(EditorProvider editor) {
    final index = service.findNext(
      controller.text,
      editor.searchQuery,
      _from(),
      caseSensitive: editor.caseSensitive,
    );
    if (index != -1) _select(index, editor.searchQuery.length);
  }

  void searchPrevious(EditorProvider editor) {
    final index = service.findPrevious(
      controller.text,
      editor.searchQuery,
      _from(),
      caseSensitive: editor.caseSensitive,
    );
    if (index != -1) _select(index, editor.searchQuery.length);
  }

  void replaceOne(EditorProvider editor) {
    final index = service.findNext(
      controller.text,
      editor.searchQuery,
      _from(),
      caseSensitive: editor.caseSensitive,
    );
    if (index == -1) return;
    final text = controller.text;
    final q = editor.searchQuery;
    final newText =
        text.substring(0, index) + editor.replaceText + text.substring(index + q.length);
    controller.value = TextEditingValue(
      text: newText,
      selection: TextSelection.collapsed(offset: index + editor.replaceText.length),
    );
  }

  void replaceAll(EditorProvider editor) {
    final newText = service.replaceAll(
      controller.text,
      editor.searchQuery,
      editor.replaceText,
      caseSensitive: editor.caseSensitive,
    );
    controller.value = TextEditingValue(
      text: newText,
      selection: TextSelection.collapsed(offset: newText.length),
    );
  }

  int count(EditorProvider editor) => service.countMatches(
        controller.text,
        editor.searchQuery,
        caseSensitive: editor.caseSensitive,
      );

  /// 検索クエリの全一致範囲を計算して EditorProvider に設定する
  void updateHighlights(EditorProvider editor) {
    final ranges = service.findAllRanges(
      controller.text,
      editor.searchQuery,
      caseSensitive: editor.caseSensitive,
    );
    editor.setHighlightRanges(ranges);
  }
}