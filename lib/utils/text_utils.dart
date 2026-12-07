import 'package:material_ui/material_ui.dart';

/// 検索結果をハイライトした TextSpan を生成する。
///
/// [text] 内の [query] に一致する箇所を [highlightStyle] で強調表示する。
TextSpan buildHighlightSpans(
  String text,
  String query, {
  bool caseSensitive = false,
  TextStyle? baseStyle,
  TextStyle? highlightStyle,
}) {
  if (query.isEmpty) return TextSpan(text: text, style: baseStyle);
  final regex = RegExp(RegExp.escape(query), caseSensitive: caseSensitive);
  final matches = regex.allMatches(text).toList();
  final spans = <TextSpan>[];
  var last = 0;
  for (final m in matches) {
    if (m.start > last) {
      spans.add(TextSpan(text: text.substring(last, m.start), style: baseStyle));
    }
    spans.add(TextSpan(
      text: text.substring(m.start, m.end),
      style: highlightStyle,
    ));
    last = m.end;
  }
  if (last < text.length) {
    spans.add(TextSpan(text: text.substring(last), style: baseStyle));
  }
  return TextSpan(children: spans, style: baseStyle);
}
