import 'package:drift/drift.dart';
import '../models/memo.dart';
import 'app_database.dart';

class MemoDao {
  final AppDatabase _db;

  MemoDao(this._db);

  Memo _toMemo(MemoRecord r) => Memo(
        id: r.id,
        title: r.title,
        subtitle: r.subtitle,
        description: r.description,
        content: r.content,
        createdAt: r.createdAt,
        updatedAt: r.updatedAt,
        isDeleted: r.isDeleted,
        deletedAt: r.deletedAt,
      );

  Future<List<Memo>> getAll({bool includeDeleted = false}) async {
    final query = _db.select(_db.memoRecords);
    if (!includeDeleted) {
      query.where((m) => m.isDeleted.equals(false));
    }
    query.orderBy([(m) => OrderingTerm.desc(m.updatedAt)]);
    final rows = await query.get();
    return rows.map(_toMemo).toList();
  }

  Future<Memo?> getById(String id) async {
    final row = await (_db.select(_db.memoRecords)
          ..where((m) => m.id.equals(id)))
        .getSingleOrNull();
    return row == null ? null : _toMemo(row);
  }

  Future<Memo> create(Memo memo) async {
    await _db.into(_db.memoRecords).insert(
          MemoRecordsCompanion.insert(
            id: memo.id,
            title: memo.title,
            subtitle: Value(memo.subtitle),
            description: Value(memo.description),
            content: Value(memo.content),
            createdAt: memo.createdAt,
            updatedAt: memo.updatedAt,
            isDeleted: Value(memo.isDeleted),
            deletedAt: Value(memo.deletedAt),
          ),
        );
    return memo;
  }

  Future<void> update(Memo memo) async {
    await (_db.update(_db.memoRecords)
          ..where((m) => m.id.equals(memo.id)))
        .write(MemoRecordsCompanion(
      title: Value(memo.title),
      subtitle: Value(memo.subtitle),
      description: Value(memo.description),
      content: Value(memo.content),
      updatedAt: Value(memo.updatedAt),
      isDeleted: Value(memo.isDeleted),
      deletedAt: Value(memo.deletedAt),
    ));
  }

  Future<void> softDelete(String id) async {
    await (_db.update(_db.memoRecords)
          ..where((m) => m.id.equals(id)))
        .write(MemoRecordsCompanion(
      isDeleted: const Value(true),
      deletedAt: Value(DateTime.now()),
    ));
  }

  Future<void> restore(String id) async {
    await (_db.update(_db.memoRecords)
          ..where((m) => m.id.equals(id)))
        .write(const MemoRecordsCompanion(
      isDeleted: Value(false),
      deletedAt: Value(null),
    ));
  }

  Future<void> hardDelete(String id) async {
    await (_db.delete(_db.memoRecords)..where((m) => m.id.equals(id))).go();
  }

  Future<void> emptyTrash() async {
    await (_db.delete(_db.memoRecords)
          ..where((m) => m.isDeleted.equals(true)))
        .go();
  }

  Future<List<Memo>> search(String query) async {
    final lower = query.toLowerCase();
    final rows = await (_db.select(_db.memoRecords)
          ..where((m) =>
              m.isDeleted.equals(false) &
              (m.title.lower().like('%$lower%') |
                  m.content.lower().like('%$lower%'))))
        .get();
    return rows.map(_toMemo).toList();
  }
}
