import 'package:flutter/foundation.dart';

/// 罫線と文字のレイアウト共通値を管理するクラス
class RuledLineMetrics extends ChangeNotifier {
  RuledLineMetrics({required this._fontSize});

  double _fontSize;
  double _scrollOffset = 0;

  /// フォントサイズ (pt)
  double get fontSize => _fontSize;

  /// テキスト行送りの倍率（TextStyle.height / StrutStyle.height）
  double get textHeightMultiplier => 1.5;

  /// 行の高さ。罫線間隔とテキストの行ボックス高さに共通で使う
  double get lineHeight => _fontSize * textHeightMultiplier;

  /// 1行目の下端（最初の罫線）に合わせるため、上端パディングは 0 にする
  double get topPadding => 0;

  /// 現在のスクロール量 (px)
  double get scrollOffset => _scrollOffset;

  void setFontSize(double size) {
    if (_fontSize == size) return;
    _fontSize = size;
    notifyListeners();
  }

  void setScrollOffset(double offset) {
    if (_scrollOffset == offset) return;
    _scrollOffset = offset;
    notifyListeners();
  }

  /// 可視領域に描画すべき罫線の Y 座標を返す
  ///
  /// 1行目の下端（y = lineHeight）を最初の罫線とし、以降 lineHeight 間隔で描画する。
  List<double> visibleLinePositions(double viewportHeight) {
    final positions = <double>[];
    if (viewportHeight <= 0) return positions;

    // 1本目の罫線は y = lineHeight に位置する
    final firstIndex = ((_scrollOffset / lineHeight).floor()).clamp(0, 1 << 30);
    final startIndex = firstIndex == 0 ? 1 : firstIndex;

    for (int i = startIndex; ; i++) {
      final yDoc = i * lineHeight;
      final yViewport = yDoc - _scrollOffset;
      if (yViewport > viewportHeight) break;
      positions.add(yViewport);
    }
    return positions;
  }
}
