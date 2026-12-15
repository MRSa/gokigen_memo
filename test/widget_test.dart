import 'package:flutter_test/flutter_test.dart';
import 'package:gokigen_memo/models/memo.dart';
import 'package:gokigen_memo/models/app_settings.dart';
import 'package:gokigen_memo/utils/constants.dart';
import 'package:gokigen_memo/utils/date_formatter.dart';

void main() {
  group('Memo model', () {
    test('copyWith updates fields', () {
      final now = DateTime(2026, 1, 1);
      final memo = Memo(
        id: '1',
        title: 'Title',
        content: 'Content',
        createdAt: now,
        updatedAt: now,
      );
      final updated = memo.copyWith(title: 'New Title');
      expect(updated.title, 'New Title');
      expect(updated.id, '1');
      expect(updated.content, 'Content');
    });

    test('toJson/fromJson roundtrip', () {
      final now = DateTime(2026, 1, 1, 12, 30);
      final memo = Memo(
        id: 'abc',
        title: 'Test',
        subtitle: 'Sub',
        description: 'Desc',
        content: 'Body',
        createdAt: now,
        updatedAt: now,
      );
      final json = memo.toJson();
      final restored = Memo.fromJson(json);
      expect(restored.id, 'abc');
      expect(restored.title, 'Test');
      expect(restored.subtitle, 'Sub');
      expect(restored.description, 'Desc');
      expect(restored.content, 'Body');
      expect(restored.createdAt, now);
      expect(restored.isDeleted, false);
    });
  });

  group('AppSettings model', () {
    test('defaults', () {
      const s = AppSettings();
      expect(s.showRuledLines, true);
      expect(s.ruledLineColor, '#B3D4E6');
      expect(s.ruledLineThickness, 1);
      expect(s.defaultFontSize, 16.0);
      expect(s.themeMode, 'system');
      expect(s.sortOrder, 'updatedAtDesc');
    });

    test('toJson/fromJson roundtrip', () {
      const s = AppSettings(showRuledLines: false, defaultFontSize: 20.0);
      final restored = AppSettings.fromJson(s.toJson());
      expect(restored.showRuledLines, false);
      expect(restored.defaultFontSize, 20.0);
    });
  });

  group('Constants', () {
    test('max content length', () {
      expect(AppConstants.kMaxContentLength, 256000);
    });
  });

  group('DateFormatter', () {
    test('formatFull', () {
      final dt = DateTime(2026, 1, 15, 14, 30);
      expect(DateFormatter.formatFull(dt), '2026-01-15 14:30');
    });

    test('formatDateOnly', () {
      final dt = DateTime(2026, 1, 15);
      expect(DateFormatter.formatDateOnly(dt), '2026-01-15');
    });
  });
}
