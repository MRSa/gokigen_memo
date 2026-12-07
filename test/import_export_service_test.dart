import 'package:flutter_test/flutter_test.dart';
import 'package:gokigen_memo/models/memo.dart';
import 'package:gokigen_memo/services/import_export_service.dart';

void main() {
  final service = ImportExportService();

  Memo sampleMemo() => Memo(
        id: 'test-id',
        title: 'テストメモ',
        subtitle: 'サブタイトル',
        description: '説明テキスト',
        content: '本文内容',
        createdAt: DateTime(2025, 1, 1),
        updatedAt: DateTime(2025, 1, 2),
      );

  group('exportJson', () {
    test('exports all fields', () {
      final json = service.exportJson(sampleMemo());
      expect(json, contains('"title"'));
      expect(json, contains('テストメモ'));
      expect(json, contains('"content"'));
      expect(json, contains('本文内容'));
      expect(json, contains('"version"'));
    });
  });

  group('exportText', () {
    test('returns content only', () {
      expect(service.exportText(sampleMemo()), '本文内容');
    });
  });

  group('importJson', () {
    test('round-trips with exportJson', () {
      final original = sampleMemo();
      final json = service.exportJson(original);
      final imported = service.importJson(json);
      expect(imported.title, original.title);
      expect(imported.subtitle, original.subtitle);
      expect(imported.description, original.description);
      expect(imported.content, original.content);
      expect(imported.id, isNot(original.id));
    });

    test('handles missing optional fields', () {
      final json = '{"title":"T","content":"C"}';
      final memo = service.importJson(json);
      expect(memo.title, 'T');
      expect(memo.content, 'C');
      expect(memo.subtitle, isNull);
      expect(memo.description, isNull);
    });
  });

  group('importText', () {
    test('creates memo with content', () {
      final memo = service.importText('hello world');
      expect(memo.content, 'hello world');
      expect(memo.title, isNotEmpty);
    });
  });
}