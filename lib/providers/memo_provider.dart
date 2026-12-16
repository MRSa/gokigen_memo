import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../data/memo_repository.dart';
import '../models/memo.dart';
import '../services/memo_service.dart';
import '../utils/constants.dart';

class MemoProvider extends ChangeNotifier {
  final MemoService _service;
  List<Memo> _memoList = [];
  List<Memo> _trashList = [];
  Memo? _currentMemo;
  SortOrder _sortOrder = SortOrder.updatedAtDesc;
  bool _showTrash = false;

  MemoProvider(this._service);

  List<Memo> get memoList => _memoList;
  List<Memo> get trashList => _trashList;
  Memo? get currentMemo => _currentMemo;
  SortOrder get sortOrder => _sortOrder;
  bool get showTrash => _showTrash;

  /// 起動時に保存済みの並び順を復元し、メモ一覧を読み込む
  Future<void> loadMemoList() async {
    await _restoreSortOrder();
    _memoList = await _service.getMemoList(order: _sortOrder);
    _trashList = await _service.getTrashList(order: _sortOrder);
    notifyListeners();
  }

  Future<void> _restoreSortOrder() async {
    final prefs = await SharedPreferences.getInstance();
    _sortOrder = SortOrderCodec.fromName(prefs.getString('memo_sort_order'));
  }

  void setShowTrash(bool show) {
    _showTrash = show;
    notifyListeners();
  }

  Future<void> setSortOrder(SortOrder order) async {
    _sortOrder = order;
    // 並び順を永続化し、再起動後も同じ並び順で起動するようにする
    await _service.saveSortOrder(order.codecName);
    await loadMemoList();
  }

  Future<Memo> createMemo({String title = ''}) async {
    final memo = await _service.createMemo(title: title);
    _currentMemo = memo;
    await loadMemoList();
    return memo;
  }

  Future<void> selectMemo(String id) async {
    _currentMemo = await _service.getById(id);
    notifyListeners();
  }

  Future<void> updateCurrentContent(String content) async {
    final memo = _currentMemo;
    if (memo == null) return;
    try {
      await _service.updateContent(memo.id, content);
    } on ContentLimitExceededException {
      // 上限超過は UI 側で警告表示するため、ここでは保存をスキップする
      return;
    }
    _currentMemo = memo.copyWith(content: content);
    await loadMemoList();
  }

  Future<void> updateCurrentMeta(String title, String? subtitle, String? description) async {
    final memo = _currentMemo;
    if (memo == null) return;
    await _service.updateMeta(memo.id, title: title, subtitle: subtitle, description: description);
    _currentMemo = memo.copyWith(title: title, subtitle: subtitle, description: description);
    await loadMemoList();
  }

  Future<void> renameMemo(String id, String title) async {
    await _service.renameMemo(id, title);
    await loadMemoList();
  }

  Future<void> deleteMemo(String id) async {
    await _service.deleteMemo(id);
    if (_currentMemo?.id == id) {
      // 現在表示中のメモをゴミ箱に移動した場合、次の最新メモを表示
      final memos = await _service.getMemoList(order: _sortOrder);
      _currentMemo = memos.isNotEmpty
          ? memos.first
          : await _service.createMemo(title: AppConstants.kDefaultTitle);
    }
    await loadMemoList();
  }

  Future<void> restoreMemo(String id) async {
    await _service.restoreMemo(id);
    if (_currentMemo?.id == id) {
      // 復元したメモが現在表示中なら、ゴミ箱一覧から外れて
      // 通常一覧の先頭になるため、現在のメモを再読み込みする
      _currentMemo = await _service.getById(id);
    }
    await loadMemoList();
  }

  Future<void> hardDeleteMemo(String id) async {
    await _service.hardDeleteMemo(id);
    if (_currentMemo?.id == id) {
      // 現在表示中のメモを完全に削除した場合、次の最新メモを表示
      final memos = await _service.getMemoList(order: _sortOrder);
      _currentMemo = memos.isNotEmpty
          ? memos.first
          : await _service.createMemo(title: AppConstants.kDefaultTitle);
    }
    await loadMemoList();
  }

  /// ゴミ箱内のメモをすべて完全に削除
  Future<void> emptyTrash() async {
    await _service.emptyTrash();
    if (_currentMemo != null) {
      // 表示中のメモがゴミ箱から消えるため、通常メモを表示に切り替える
      final memos = await _service.getMemoList(order: _sortOrder);
      _currentMemo = memos.isNotEmpty
          ? memos.first
          : await _service.createMemo(title: AppConstants.kDefaultTitle);
    }
    // 空になったゴミ箱表示から通常のメモ一覧へ切り替える
    _showTrash = false;
    await loadMemoList();
  }

  Future<Memo?> getLastEditedMemo() => _service.getLastEditedMemo();

  /// 外部からメモをインポート
  Future<void> importMemo(Memo memo) async {
    await _service.importMemo(memo);
    await loadMemoList();
  }
}
