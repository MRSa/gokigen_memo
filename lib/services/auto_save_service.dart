import 'dart:async';
import '../utils/constants.dart';

/// 自動保存サービス（debounce）
class AutoSaveService {
  Timer? _timer;
  final int _debounceMs;

  AutoSaveService({int? debounceMs})
      : _debounceMs = debounceMs ?? AppConstants.kAutoSaveDebounceMs;

  /// 保存をスケジュール（debounce）
  void scheduleSave(void Function() onSave) {
    _timer?.cancel();
    _timer = Timer(Duration(milliseconds: _debounceMs), onSave);
  }

  /// 待機中の保存をキャンセル
  void cancelSave() {
    _timer?.cancel();
    _timer = null;
  }

  /// 待機中の保存を即座に実行
  Future<void> flush(void Function() onSave) {
    _timer?.cancel();
    _timer = null;
    onSave();
    return Future.value();
  }

  /// 保存コールバックを登録し、即座に保存を実行する
  void saveNow(void Function() onSave) {
    _timer?.cancel();
    _timer = null;
    onSave();
  }

  /// 破棄
  void dispose() {
    _timer?.cancel();
    _timer = null;
  }
}
