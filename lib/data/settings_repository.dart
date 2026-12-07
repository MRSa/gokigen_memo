import 'dart:convert';
import 'package:drift/drift.dart';
import '../models/app_settings.dart';
import 'app_database.dart';

class SettingsRepository {
  final AppDatabase _db;
  static const _key = 'app_settings';

  SettingsRepository(this._db);

  Future<AppSettings> getSettings() async {
    final row = await (_db.select(_db.appConfig)
          ..where((s) => s.key.equals(_key)))
        .getSingleOrNull();
    if (row == null) return const AppSettings();
    return AppSettings.fromJson(jsonDecode(row.value));
  }

  Future<void> saveSettings(AppSettings settings) async {
    final json = jsonEncode(settings.toJson());
    await _db.into(_db.appConfig).insert(
          AppConfigCompanion.insert(key: _key, value: json),
          mode: InsertMode.insertOrReplace,
        );
  }
}
