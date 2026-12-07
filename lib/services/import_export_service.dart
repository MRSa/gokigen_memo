import 'dart:convert';
import 'package:uuid/uuid.dart';
import '../models/memo.dart';
import '../utils/constants.dart';

/// メモのインポート/エクスポートサービス
class ImportExportService {
  static const _uuid = Uuid();

  /// メモを JSON 文字列に変換
  String exportJson(Memo memo) {
    final data = {
      'version': 1,
      'title': memo.title,
      'subtitle': memo.subtitle,
      'description': memo.description,
      'content': memo.content,
      'createdAt': memo.createdAt.toIso8601String(),
      'updatedAt': memo.updatedAt.toIso8601String(),
    };
    return jsonEncode(data);
  }

  /// メモを純粋テキストに変換
  String exportText(Memo memo) => memo.content;

  /// JSON 文字列からメモを復元
  Memo importJson(String json) {
    final map = jsonDecode(json) as Map<String, dynamic>;
    return Memo(
      id: _uuid.v4(),
      title: map['title'] as String? ?? AppConstants.kDefaultTitle,
      subtitle: map['subtitle'] as String?,
      description: map['description'] as String?,
      content: map['content'] as String? ?? '',
      createdAt: _parseDate(map['createdAt']),
      updatedAt: _parseDate(map['updatedAt']),
    );
  }

  /// テキストからメモを作成
  Memo importText(String text) {
    final now = DateTime.now();
    return Memo(
      id: _uuid.v4(),
      title: AppConstants.kDefaultTitle,
      content: text,
      createdAt: now,
      updatedAt: now,
    );
  }

  DateTime _parseDate(String? value) {
    if (value == null) return DateTime.now();
    try {
      return DateTime.parse(value);
    } catch (_) {
      return DateTime.now();
    }
  }
}
