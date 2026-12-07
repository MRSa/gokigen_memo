import 'package:flutter_test/flutter_test.dart';
import 'package:gokigen_memo/services/search_service.dart';

void main() {
  final service = SearchService();
  // 'hello' (lowercase) at 13, 'Hello' at 0, 'HELLO' at 28
  const text = 'Hello World, hello Flutter, HELLO again';

  group('findNext', () {
    test('finds match after cursor', () {
      expect(service.findNext(text, 'hello', 0), 0);
      expect(service.findNext(text, 'hello', 1), 13);
    });

    test('wraps around to start', () {
      expect(service.findNext(text, 'hello', text.length), 0);
    });

    test('returns -1 when not found', () {
      expect(service.findNext(text, 'zzz', 0), -1);
    });

    test('case sensitive', () {
      expect(service.findNext(text, 'HELLO', 0, caseSensitive: true), 28);
      expect(service.findNext(text, 'hello', 0, caseSensitive: true), 13);
      expect(service.findNext(text, 'Hello', 0, caseSensitive: true), 0);
    });
  });

  group('findPrevious', () {
    test('finds match at or before cursor', () {
      expect(service.findPrevious(text, 'hello', text.length), 28);
      expect(service.findPrevious(text, 'hello', 13), 13);
      expect(service.findPrevious(text, 'hello', 0), 0);
    });

    test('returns -1 when not found', () {
      expect(service.findPrevious(text, 'zzz', text.length), -1);
    });
  });

  group('replaceAll', () {
    test('replaces all occurrences case-insensitively', () {
      expect(
        service.replaceAll(text, 'hello', 'HI'),
        'HI World, HI Flutter, HI again',
      );
    });

    test('respects case sensitivity', () {
      expect(
        service.replaceAll(text, 'hello', 'HI', caseSensitive: true),
        'Hello World, HI Flutter, HELLO again',
      );
    });
  });

  group('countMatches', () {
    test('counts all matches', () {
      expect(service.countMatches(text, 'hello'), 3);
      expect(service.countMatches(text, 'hello', caseSensitive: true), 1);
      expect(service.countMatches(text, 'HELLO', caseSensitive: true), 1);
    });
  });
}
