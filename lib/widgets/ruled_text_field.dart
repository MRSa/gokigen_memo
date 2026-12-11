import 'package:material_ui/material_ui.dart';
import '../models/app_settings.dart';
import 'ruled_line_metrics.dart';
import 'ruled_line_painter.dart';

/// 罫線付きテキストフィールド（ノート風）
class RuledTextField extends StatefulWidget {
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

  @override
  State<RuledTextField> createState() => _RuledTextFieldState();
}

class _RuledTextFieldState extends State<RuledTextField> {
  final ScrollController _scrollController = ScrollController();
  late final RuledLineMetrics _metrics;
  final FocusNode _focusNode = FocusNode();

  @override
  void initState() {
    super.initState();
    _metrics = RuledLineMetrics(fontSize: widget.fontSize);
    _scrollController.addListener(_onScroll);
  }

  @override
  void didUpdateWidget(RuledTextField old) {
    super.didUpdateWidget(old);
    if (old.fontSize != widget.fontSize) {
      _metrics.updateConfig(fontSize: widget.fontSize);
    }
  }

  void _onScroll() {
    _metrics.setScrollOffset(_scrollController.offset);
  }

  @override
  void dispose() {
    _scrollController.removeListener(_onScroll);
    _scrollController.dispose();
    _focusNode.dispose();
    _metrics.dispose();
    super.dispose();
  }

  Color _parseColor(String hex) {
    final clean = hex.replaceFirst('#', '');
    final value = int.tryParse(clean, radix: 16) ?? 0xB3D4E6;
    return Color(0xFF000000 | value);
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _metrics,
      builder: (context, _) {
        return CustomPaint(
          painter: RuledLinePainter(
            metrics: _metrics,
            color: _parseColor(widget.settings.ruledLineColor),
            thickness: widget.settings.ruledLineThickness.toDouble(),
            showLines: widget.settings.showRuledLines,
          ),
          child: Scrollbar(
            controller: _scrollController,
            child: TextField(
              controller: widget.controller,
              focusNode: _focusNode,
              maxLines: null,
              minLines: 1,
              onChanged: widget.onChanged,
              scrollController: _scrollController,
              style: _metrics.textStyle,
              strutStyle: _metrics.strutStyle,
              decoration: InputDecoration(
                border: InputBorder.none,
                filled: false,
                isDense: true,
                contentPadding: EdgeInsets.only(top: _metrics.topPadding),
              ),
            ),
          ),
        );
      },
    );
  }
}
