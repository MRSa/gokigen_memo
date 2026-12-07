import 'dart:async';
import 'package:material_ui/material_ui.dart';

/// エディタの Undo/Redo 履歴管理
class UndoRedoService extends ChangeNotifier {
  static const int _maxSize = 200;
  static const Duration _debounce = Duration(milliseconds: 800);
  final List<String> _history = [];
  int _index = -1;
  TextEditingController? _controller;
  Timer? _timer;

  bool get canUndo => _index > 0;
  bool get canRedo => _index < _history.length - 1;

  /// エディタのコントローラーを登録
  void attach(TextEditingController controller) {
    _controller = controller;
    _history.add(controller.text);
    _index = 0;
  }

  void detach() {
    _timer?.cancel();
    _controller = null;
    _history.clear();
    _index = -1;
  }

  /// テキスト変更を履歴に記録（debounce で連続入力をまとめる）
  void record(String text) {
    if (_index < 0) return;
    if (_history[_index] == text) return;
    _timer?.cancel();
    _timer = Timer(_debounce, () {
      if (_index < 0) return;
      _history.removeRange(_index + 1, _history.length);
      _history.add(text);
      if (_history.length > _maxSize) _history.removeAt(0);
      _index = _history.length - 1;
      notifyListeners();
    });
  }

  void undo() {
    _timer?.cancel();
    _timer = null;
    if (_index <= 0) return;
    _index--;
    _apply(_history[_index]);
  }

  void redo() {
    _timer?.cancel();
    _timer = null;
    if (_index >= _history.length - 1) return;
    _index++;
    _apply(_history[_index]);
  }

  void _apply(String text) {
    final controller = _controller;
    if (controller == null) return;
    controller.value = TextEditingValue(
      text: text,
      selection: TextSelection.collapsed(offset: text.length),
    );
    notifyListeners();
  }
}