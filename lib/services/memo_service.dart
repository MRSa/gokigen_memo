import '../data/memo_repository.dart';
import '../models/memo.dart';
import '../utils/constants.dart';

class MemoService {
  final MemoRepository _repo;

  MemoService(this._repo);

  Future<Memo> createMemo({String title = ''}) => _repo.createMemo(title: title);

  Future<void> updateContent(String id, String content) async {
    if (content.length > AppConstants.kMaxContentLength) {
      throw ContentLimitExceededException(content.length);
    }
    final memo = await _repo.getById(id);
    if (memo == null) throw StateError('Memo not found: $id');
    await _repo.updateMemo(memo.copyWith(content: content));
  }

  Future<void> updateMeta(
    String id, {
    String? title,
    String? subtitle,
    String? description,
  }) async {
    final memo = await _repo.getById(id);
    if (memo == null) throw StateError('Memo not found: $id');
    await _repo.updateMemo(memo.copyWith(
      title: title ?? memo.title,
      subtitle: subtitle ?? memo.subtitle,
      description: description ?? memo.description,
    ));
  }

  Future<Memo?> getById(String id) => _repo.getById(id);

  Future<void> renameMemo(String id, String title) async {
    final memo = await _repo.getById(id);
    if (memo == null) throw StateError('Memo not found: $id');
    await _repo.updateMemo(memo.copyWith(title: title));
  }

  Future<void> deleteMemo(String id) => _repo.deleteMemo(id);

  Future<void> restoreMemo(String id) => _repo.restoreMemo(id);

  Future<void> hardDeleteMemo(String id) => _repo.hardDeleteMemo(id);

  Future<Memo?> getLastEditedMemo() => _repo.getLastEditedMemo();

  Future<void> importMemo(Memo memo) => _repo.importMemo(memo);

  Future<void> emptyTrash() => _repo.emptyTrash();

  /// メモ一覧の並び順を永続化する（shared_preferences）
  Future<void> saveSortOrder(String name) => _repo.saveSortOrder(name);

  Future<List<Memo>> getMemoList({SortOrder order = SortOrder.updatedAtDesc}) =>
      _repo.getMemoList(order: order);

  Future<List<Memo>> getTrashList({
    SortOrder order = SortOrder.updatedAtDesc,
  }) async {
    final memos = await _repo.getTrashList();
    return _sort(memos, order);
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

class ContentLimitExceededException implements Exception {
  final int length;
  ContentLimitExceededException(this.length);

  @override
  String toString() =>
      'Content length $length exceeds limit ${AppConstants.kMaxContentLength}';
}
