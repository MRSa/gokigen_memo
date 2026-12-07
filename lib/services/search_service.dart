import 'package:material_ui/material_ui.dart';

/// 検索・置換ロジック
class SearchService {
  /// カーソル位置（fromIndex）から前方（下方向）に検索。
  /// 見つからなければ先頭からラップアラウンド。見つからなければ -1。
  int findNext(
    String text,
    String query,
    int fromIndex, {
    bool caseSensitive = false,
  }) {
    if (query.isEmpty) return -1;
    final haystack = caseSensitive ? text : text.toLowerCase();
    final needle = caseSensitive ? query : query.toLowerCase();
    final from = fromIndex.clamp(0, haystack.length);
    var index = haystack.indexOf(needle, from);
    if (index == -1) index = haystack.indexOf(needle);
    return index;
  }

  /// カーソル位置（fromIndex）から後方（上方向）に検索。
  /// 見つからなければ末尾からラップアラウンド。見つからなければ -1。
  int findPrevious(
    String text,
    String query,
    int fromIndex, {
    bool caseSensitive = false,
  }) {
    if (query.isEmpty) return -1;
    final haystack = caseSensitive ? text : text.toLowerCase();
    final needle = caseSensitive ? query : query.toLowerCase();
    final from = fromIndex.clamp(0, haystack.length);
    var index = haystack.lastIndexOf(needle, from);
    if (index == -1) index = haystack.lastIndexOf(needle);
    return index;
  }

  /// 全置換（大文字小文字区別オプション付き）
  String replaceAll(
    String text,
    String query,
    String replacement, {
    bool caseSensitive = false,
  }) {
    if (query.isEmpty) return text;
    if (caseSensitive) return text.replaceAll(query, replacement);
    final regex = RegExp(RegExp.escape(query), caseSensitive: false);
    return text.replaceAll(regex, replacement);
  }

  /// 一致数のカウント
  int countMatches(String text, String query, {bool caseSensitive = false}) {
    if (query.isEmpty) return 0;
    final regex = RegExp(RegExp.escape(query), caseSensitive: caseSensitive);
    return regex.allMatches(text).length;
  }

  /// 全一致範囲のリストを返す
  List<TextRange> findAllRanges(String text, String query, {bool caseSensitive = false}) {
    if (query.isEmpty) return [];
    final regex = RegExp(RegExp.escape(query), caseSensitive: caseSensitive);
    return regex.allMatches(text).map((m) => TextRange(start: m.start, end: m.end)).toList();
  }
}
