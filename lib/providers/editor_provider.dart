import 'package:material_ui/material_ui.dart';
import '../utils/constants.dart';

class EditorProvider extends ChangeNotifier {
  /// 編集画面で使用中のフォントサイズ。
  /// 設定の既定値（[applyDefaultFontSize]）が変更されると設定値でリセットされ、
  /// それ以降は編集画面ごとの一時変更（A-/A+）として保持される
  double _fontSize = AppConstants.kDefaultFontSize;
  bool _isSearching = false;
  String _searchQuery = '';
  String _replaceText = '';
  bool _caseSensitive = false;
  String _currentText = '';
  List<TextRange> _highlightRanges = [];

  EditorProvider();

  double get fontSize => _fontSize;
  bool get isSearching => _isSearching;
  String get searchQuery => _searchQuery;
  String get replaceText => _replaceText;
  bool get caseSensitive => _caseSensitive;
  String get currentText => _currentText;
  List<TextRange> get highlightRanges => _highlightRanges;

  /// 設定の既定フォントサイズを反映する。
  /// 編集画面ごとの一時変更（A-/A+）は設定値が変更された時に破棄される
  void applyDefaultFontSize(double size) {
    final clamped =
        size.clamp(AppConstants.kMinFontSize, AppConstants.kMaxFontSize);
    if (_fontSize == clamped) return;
    _fontSize = clamped;
    notifyListeners();
  }

  void setCurrentText(String text) {
    _currentText = text;
  }

  void setHighlightRanges(List<TextRange> ranges) {
    _highlightRanges = ranges;
    notifyListeners();
  }

  void increaseFontSize() {
    _fontSize = (fontSize + 1).clamp(
        AppConstants.kMinFontSize, AppConstants.kMaxFontSize);
    notifyListeners();
  }

  void decreaseFontSize() {
    _fontSize = (fontSize - 1).clamp(
        AppConstants.kMinFontSize, AppConstants.kMaxFontSize);
    notifyListeners();
  }

  void setFontSize(double size) {
    _fontSize = size.clamp(
        AppConstants.kMinFontSize, AppConstants.kMaxFontSize);
    notifyListeners();
  }

  void setSearching(bool searching) {
    _isSearching = searching;
    if (!searching) {
      _searchQuery = '';
      _replaceText = '';
    }
    notifyListeners();
  }

  void setSearchQuery(String query) {
    _searchQuery = query;
    notifyListeners();
  }

  void setReplaceText(String text) {
    _replaceText = text;
    notifyListeners();
  }

  void setCaseSensitive(bool value) {
    _caseSensitive = value;
    notifyListeners();
  }
}
