import 'package:material_ui/material_ui.dart';

/// 罫線と文字のレイアウト共通値を管理するクラス 
class RuledLineMetrics extends ChangeNotifier 
{
   RuledLineMetrics({
    required double fontSize, 
    String? fontFamily, 
    double textHeightMultiplier = 1.5, 
    double lineOffsetRatio = -0.2, 
    double topPadding = 0.0, 
    TextScaler textScaler = TextScaler.noScaling,
  }) : _fontSize = fontSize,
  _fontFamily = fontFamily,
  _textHeightMultiplier = textHeightMultiplier, 
  _lineOffsetRatio = lineOffsetRatio, 
  _topPadding = topPadding, 
  _textScaler = textScaler {
  _recalculateLineHeight(); 
  }

  double _fontSize;
  String? _fontFamily;
  double _textHeightMultiplier;
  double _lineOffsetRatio;
  double _topPadding;
  TextScaler _textScaler; 
  double _scrollOffset = 0;
  late double _lineHeight;
  double get fontSize => _fontSize;
  String? get fontFamily => _fontFamily;
  double get textHeightMultiplier => _textHeightMultiplier;
  double get lineOffsetRatio => _lineOffsetRatio;
  double get topPadding => _topPadding;
  TextScaler get textScaler => _textScaler;
  double get scrollOffset => _scrollOffset;

  /// 文字側の実際の1行高さ（罫線ピッチの基準）
  double get lineHeight => _lineHeight;

      /// スケーリング後のフォントサイズを基準にした罫線オフセット
      double get lineOffset => _textScaler.scale(_fontSize) * _lineOffsetRatio;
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
          textScaler: _textScaler, 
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
        TextScaler? textScaler,
      }) {
        final nextMultiplier = textHeightMultiplier ?? _textHeightMultiplier;
        final nextOffsetRatio = lineOffsetRatio ?? _lineOffsetRatio;
        final nextTopPadding = topPadding ?? _topPadding;
        final nextTextScaler = textScaler ?? _textScaler;
        final changed = _fontSize != fontSize || _fontFamily != fontFamily || _textHeightMultiplier != nextMultiplier || _lineOffsetRatio != nextOffsetRatio || _topPadding != nextTopPadding || _textScaler != nextTextScaler;

        if (!changed) return;
        
        _fontSize = fontSize;
        _fontFamily = fontFamily;
        _textHeightMultiplier = nextMultiplier;
        _lineOffsetRatio = nextOffsetRatio;
        _topPadding = nextTopPadding;
        _textScaler = nextTextScaler;
        _recalculateLineHeight(); notifyListeners();
      }
      
  void setScrollOffset(double offset)
  { 
    if (_scrollOffset == offset) return;
        
    _scrollOffset = offset;
    notifyListeners();
  }
      
  /// 可視領域に描画すべき罫線の Y 座標を返す
  List<double> visibleLinePositions(double viewportHeight)
  {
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
