import 'package:shared_preferences/shared_preferences.dart';
import 'package:uuid/uuid.dart';
import '../models/memo.dart';
import '../utils/constants.dart';
import 'memo_dao.dart';

enum SortOrder { updatedAtDesc, createdAtDesc, titleAsc }

/// SortOrder の名前文字列 ⇔ enum 変換（永続化用）
extension SortOrderCodec on SortOrder {
  String get codecName => name;

  static SortOrder fromName(String? name) => SortOrder.values.firstWhere(
        (o) => o.name == name,
        orElse: () => SortOrder.updatedAtDesc,
      );
}

class MemoRepository {
  final MemoDao _dao;
  static const _uuid = Uuid();

  MemoRepository(this._dao);

  Future<Memo> createMemo({String title = ''}) async {
    final now = DateTime.now();
    return _dao.create(Memo(
      id: _uuid.v4(),
      title: title.isEmpty ? AppConstants.kDefaultTitle : title,
      content: '',
      createdAt: now,
      updatedAt: now,
    ));
  }

  Future<void> updateMemo(Memo memo) async {
    if (memo.content.length > AppConstants.kMaxContentLength) {
      throw Exception(
          'Content exceeds ${AppConstants.kMaxContentLength} characters');
    }
    await _dao.update(memo.copyWith(updatedAt: DateTime.now()));
  }

  Future<Memo?> getById(String id) => _dao.getById(id);

  Future<void> deleteMemo(String id) => _dao.softDelete(id);

  Future<void> restoreMemo(String id) => _dao.restore(id);

  Future<void> hardDeleteMemo(String id) => _dao.hardDelete(id);

  Future<Memo?> getLastEditedMemo() async {
    final memos = await _dao.getAll();
    return memos.isEmpty ? null : memos.first;
  }

  Future<void> importMemo(Memo memo) => _dao.create(memo);

  Future<void> emptyTrash() => _dao.emptyTrash();

  /// メモ一覧の並び順を shared_preferences に保存する
  Future<void> saveSortOrder(String name) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('memo_sort_order', name);
  }

  Future<List<Memo>> getMemoList({
    SortOrder order = SortOrder.updatedAtDesc,
  }) async {
    final memos = await _dao.getAll();
    return _sort(memos, order);
  }

  Future<List<Memo>> getTrashList() async {
    final memos = await _dao.getAll(includeDeleted: true);
    return memos.where((m) => m.isDeleted).toList();
  }

  List<Memo> _sort(List<Memo> memos, SortOrder order) {
    switch (order) {
      case SortOrder.updatedAtDesc:
        memos.sort((a, b) => b.updatedAt.compareTo(a.updatedAt));
      case SortOrder.createdAtDesc:
        memos.sort((a, b) => b.createdAt.compareTo(a.createdAt));
      case SortOrder.titleAsc:
        memos.sort((a, b) => a.title.compareTo(b.title));
    }
    return memos;
  }
}
