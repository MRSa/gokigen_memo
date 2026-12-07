import 'package:intl/intl.dart';

/// 日付フォーマットユーティリティ
class DateFormatter {
  DateFormatter._();

  static final DateFormat _fullFormat = DateFormat('yyyy-MM-dd HH:mm');
  static final DateFormat _dateOnlyFormat = DateFormat('yyyy-MM-dd');

  /// 完全な日付時刻 (例: 2026-01-15 14:30)
  static String formatFull(DateTime dateTime) =>
      _fullFormat.format(dateTime);

  /// 日付のみ (例: 2026-01-15)
  static String formatDateOnly(DateTime dateTime) =>
      _dateOnlyFormat.format(dateTime);
}
