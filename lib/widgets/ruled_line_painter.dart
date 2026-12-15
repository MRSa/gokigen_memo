import 'package:material_ui/material_ui.dart';
import 'ruled_line_metrics.dart';

/// 罫線（横線）を描画する CustomPainter
class RuledLinePainter extends CustomPainter {
  RuledLinePainter({
    required this.metrics,
    required this.color,
    required this.thickness,
    required this.showLines,
  }) : super(repaint: metrics);

  final RuledLineMetrics metrics;
  final Color color;
  final double thickness;
  final bool showLines;

  @override
  void paint(Canvas canvas, Size size) {
    if (!showLines) return;
    final paint = Paint()
      ..color = color
      ..strokeWidth = thickness;

    for (final y in metrics.visibleLinePositions(size.height)) {
      canvas.drawLine(Offset(0, y), Offset(size.width, y), paint);
    }
  }

  @override
  bool shouldRepaint(RuledLinePainter old) =>
      old.color != color ||
      old.thickness != thickness ||
      old.showLines != showLines ||
      old.metrics != metrics;
}
