import 'package:material_ui/material_ui.dart';
import '../utils/constants.dart';

class EditorProvider extends ChangeNotifier {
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

  void setCurrentText(String text) {
    _currentText = text;
  }

  void setHighlightRanges(List<TextRange> ranges) {
    _highlightRanges = ranges;
    notifyListeners();
  }

  void increaseFontSize() {
    if (_fontSize < AppConstants.kMaxFontSize) {
      _fontSize = (_fontSize + 1).clamp(
          AppConstants.kMinFontSize, AppConstants.kMaxFontSize);
      notifyListeners();
    }
  }

  void decreaseFontSize() {
    if (_fontSize > AppConstants.kMinFontSize) {
      _fontSize = (_fontSize - 1).clamp(
          AppConstants.kMinFontSize, AppConstants.kMaxFontSize);
      notifyListeners();
    }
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
