import 'package:material_ui/material_ui.dart';

/// 検索一致範囲を反転スタイルの TextSpan リストに変換する
List<TextSpan> buildHighlightSpans(
  String text,
  List<TextRange> ranges,
  TextStyle baseStyle,
  TextStyle highlightStyle,
) {
  if (ranges.isEmpty || text.isEmpty) {
    return [TextSpan(text: text.isEmpty ? ' ' : text, style: baseStyle)];
  }
  final spans = <TextSpan>[];
  int start = 0;
  for (final range in ranges) {
    final s = range.start.clamp(0, text.length);
    final e = range.end.clamp(0, text.length);
    if (s > start) {
      spans.add(TextSpan(text: text.substring(start, s), style: baseStyle));
    }
    spans.add(TextSpan(text: text.substring(s, e), style: highlightStyle));
    start = e;
  }
  if (start < text.length) {
    spans.add(TextSpan(text: text.substring(start), style: baseStyle));
  }
  return spans;
}
