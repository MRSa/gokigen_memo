import 'package:flutter/foundation.dart';
import '../data/settings_repository.dart';
import '../models/app_settings.dart';

class SettingsProvider extends ChangeNotifier {
  final SettingsRepository _repo;
  AppSettings _settings = const AppSettings();

  SettingsProvider(this._repo);

  AppSettings get settings => _settings;

  Future<void> load() async {
    _settings = await _repo.getSettings();
    notifyListeners();
  }

  Future<void> update(AppSettings newSettings) async {
    _settings = newSettings;
    notifyListeners();
    await _repo.saveSettings(_settings);
  }
}
