import 'package:material_ui/material_ui.dart';

/// 罫線（横線）を描画する CustomPainter
class RuledLinePainter extends CustomPainter {
  RuledLinePainter({
    required this.lineHeight,
    required this.color,
    required this.thickness,
    required this.showLines,
  });

  final double lineHeight;
  final Color color;
  final double thickness;
  final bool showLines;

  @override
  void paint(Canvas canvas, Size size) {
    if (!showLines) return;
    final paint = Paint()
      ..color = color
      ..strokeWidth = thickness;
    for (double y = lineHeight; y < size.height; y += lineHeight) {
      canvas.drawLine(Offset(0, y), Offset(size.width, y), paint);
    }
  }

  @override
  bool shouldRepaint(RuledLinePainter old) =>
      old.lineHeight != lineHeight ||
      old.color != color ||
      old.thickness != thickness ||
      old.showLines != showLines;
}
