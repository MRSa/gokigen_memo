import 'package:material_ui/material_ui.dart';

/// 罫線と文字のレイアウト共通値を管理するクラス
///
/// 実際の描画条件（TextStyle / StrutStyle）から測定した1行の高さを
/// 罫線ピッチの基準にすることで、複数行での累積ズレを防ぐ。
class RuledLineMetrics extends ChangeNotifier {
  RuledLineMetrics({
    required this._fontSize,
    this._fontFamily,
    this._textHeightMultiplier = 1.5,
    this._lineOffsetRatio = -0.2,
    this._topPadding = 0.0,
  }) {
    _recalculateLineHeight();
  }

  double _fontSize;
  String? _fontFamily;
  double _textHeightMultiplier;
  double _lineOffsetRatio;
  double _topPadding;
  double _scrollOffset = 0;
  late double _lineHeight;

  double get fontSize => _fontSize;
  String? get fontFamily => _fontFamily;
  double get textHeightMultiplier => _textHeightMultiplier;
  double get lineOffsetRatio => _lineOffsetRatio;
  double get topPadding => _topPadding;
  double get scrollOffset => _scrollOffset;

  /// 文字側の実際の1行高さ（罫線ピッチの基準）
  double get lineHeight => _lineHeight;

  /// ディセンダーライン付近に合わせるための罫線オフセット
  double get lineOffset => _fontSize * _lineOffsetRatio;

  TextStyle get textStyle => TextStyle(
        fontSize: _fontSize,
        fontFamily: _fontFamily,
        height: _textHeightMultiplier,
      );

  StrutStyle get strutStyle => StrutStyle(
        fontSize: _fontSize,
        fontFamily: _fontFamily,
        height: _textHeightMultiplier,
        forceStrutHeight: true,
      );

  void _recalculateLineHeight() {
    final painter = TextPainter(
      text: TextSpan(text: 'Agあ', style: textStyle),
      strutStyle: strutStyle,
      textDirection: TextDirection.ltr,
      maxLines: 1,
    )..layout(minWidth: 0, maxWidth: double.infinity);

    _lineHeight = painter.preferredLineHeight;
  }

  void updateConfig({
    required double fontSize,
    String? fontFamily,
    double? textHeightMultiplier,
    double? lineOffsetRatio,
    double? topPadding,
  }) {
    final nextMultiplier = textHeightMultiplier ?? _textHeightMultiplier;
    final nextOffsetRatio = lineOffsetRatio ?? _lineOffsetRatio;
    final nextTopPadding = topPadding ?? _topPadding;

    final changed = _fontSize != fontSize ||
        _fontFamily != fontFamily ||
        _textHeightMultiplier != nextMultiplier ||
        _lineOffsetRatio != nextOffsetRatio ||
        _topPadding != nextTopPadding;

    if (!changed) return;

    _fontSize = fontSize;
    _fontFamily = fontFamily;
    _textHeightMultiplier = nextMultiplier;
    _lineOffsetRatio = nextOffsetRatio;
    _topPadding = nextTopPadding;
    _recalculateLineHeight();
    notifyListeners();
  }

  void setScrollOffset(double offset) {
    if (_scrollOffset == offset) return;
    _scrollOffset = offset;
    notifyListeners();
  }

  /// 可視領域に描画すべき罫線の Y 座標を返す
  ///
  /// 1行目の下端付近（y = topPadding + lineHeight + lineOffset）を
  /// 最初の罫線とし、以降 lineHeight 間隔で描画する。
  List<double> visibleLinePositions(double viewportHeight) {
    final positions = <double>[];
    if (viewportHeight <= 0 || _lineHeight <= 0) return positions;

    final firstLineBottom = _topPadding + _lineHeight + lineOffset;
    final rawIndex = ((_scrollOffset - firstLineBottom) / _lineHeight).floor();
    final startIndex = rawIndex < 0 ? 0 : rawIndex;

    for (int i = startIndex; ; i++) {
      final yDoc = firstLineBottom + (i * _lineHeight);
      final yViewport = yDoc - _scrollOffset;
      if (yViewport > viewportHeight) break;
      if (yViewport >= 0) {
        positions.add(yViewport);
      }
    }
    return positions;
  }
}
