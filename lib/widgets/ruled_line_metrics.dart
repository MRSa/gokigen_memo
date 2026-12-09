import 'package:flutter/foundation.dart';

/// 罫線と文字のレイアウト共通値を管理するクラス
///
/// フォントサイズ、行の高さ（行間）、上端パディング、スクロール量を
/// 単一の情報源として管理する。テキスト（TextField）と罫線
/// （RuledLinePainter）はこの値を共有することで表示ずれを防ぐ。
class RuledLineMetrics extends ChangeNotifier {
  RuledLineMetrics({required this._fontSize});

  double _fontSize;
  double _scrollOffset = 0;

  /// フォントサイズ (pt)
  double get fontSize => _fontSize;

  /// 行の高さ（行間）。罫線間隔とテキストの行送りに共通で使う
  double get lineHeight => _fontSize * 1.5;

  /// テキストのベースライン位置（最初の行の下端 = 最初の罫線の位置）
  double get baseline => _fontSize * 1.2;

  /// TextField の上端パディング。ベースラインを最初の罫線に合わせる
  double get topPadding => lineHeight - baseline;

  /// テキスト行送りの倍率（TextStyle.height）。罫線間隔の根拠
  double get textHeightMultiplier => 1.5;

  /// 現在のスクロール量 (px)。罫線描画の起点に使う
  double get scrollOffset => _scrollOffset;

  /// フォントサイズを更新する
  void setFontSize(double size) {
    if (_fontSize == size) return;
    _fontSize = size;
    notifyListeners();
  }

  /// スクロール量を記録する（ScrollController から呼ぶ）
  void setScrollOffset(double offset) {
    if (_scrollOffset == offset) return;
    _scrollOffset = offset;
    notifyListeners();
  }

  /// 可視領域に描画すべき罫線の Y 座標を返す
  ///
  /// [viewportHeight]: 可視領域の高さ。
  /// 罫線はベースライン（1行目下端）から lineHeight 間隔で描画する。
  List<double> visibleLinePositions(double viewportHeight) {
    final positions = <double>[];
    if (viewportHeight <= 0) return positions;
    // スクロール位置の行番号から、可視領域内の最初の罫線を求める
    final firstLine = (_scrollOffset / lineHeight).floor();
    final start = firstLine * lineHeight;
    for (double y = start; y <= _scrollOffset + viewportHeight; y += lineHeight) {
      positions.add(y - _scrollOffset);
    }
    return positions;
  }
}
