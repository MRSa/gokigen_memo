import 'package:material_ui/material_ui.dart';
import '../models/app_settings.dart';
import 'ruled_line_painter.dart';

/// 罫線付きテキストフィールド（ノート風）
/// 罫線は CustomPaint で描画し、TextField のスクロールに追従する
class RuledTextField extends StatelessWidget {
  const RuledTextField({
    super.key,
    required this.controller,
    required this.fontSize,
    required this.settings,
    this.highlightRanges = const [],
    this.onChanged,
  });

  final TextEditingController controller;
  final double fontSize;
  final AppSettings settings;
  final List<TextRange> highlightRanges;
  final ValueChanged<String>? onChanged;

  double get _lineHeight => fontSize * 1.5;

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      painter: RuledLinePainter(
        lineHeight: _lineHeight,
        color: _parseColor(settings.ruledLineColor),
        thickness: settings.ruledLineThickness.toDouble(),
        showLines: settings.showRuledLines,
      ),
      child: TextField(
        controller: controller,
        maxLines: null,
        minLines: 1,
        onChanged: onChanged,
        style: TextStyle(fontSize: fontSize, height: 1.5),
        decoration: InputDecoration(
          border: InputBorder.none,
          filled: false,
          contentPadding: EdgeInsets.only(
            top: _lineHeight - fontSize * 1.2,
          ),
        ),
      ),
    );
  }

  Color _parseColor(String hex) {
    final clean = hex.replaceFirst('#', '');
    final value = int.tryParse(clean, radix: 16) ?? 0xB3D4E6;
    return Color(0xFF000000 | value);
  }
}