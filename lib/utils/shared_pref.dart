// services/shared_preferences_service.dart

import 'package:shared_preferences/shared_preferences.dart';

class SharedPreferencesService {
  late SharedPreferences _prefs;

  Future<void> init() async {
    _prefs = await SharedPreferences.getInstance();
  }

  // Getters
  bool get isDarkMode => _prefs.getBool('isDarkMode') ?? false;
  String get language => _prefs.getString('language') ?? 'English';
  bool get enableNotifications => _prefs.getBool('enableNotifications') ?? true;
  bool get enableAudioAutoPlay => _prefs.getBool('enableAudioAutoPlay') ?? true;

  // Setters
  Future<void> setDarkMode(bool value) async {
    await _prefs.setBool('isDarkMode', value);
  }

  Future<void> setLanguage(String value) async {
    await _prefs.setString('language', value);
  }

  Future<void> setNotifications(bool value) async {
    await _prefs.setBool('enableNotifications', value);
  }

  Future<void> setAudioAutoPlay(bool value) async {
    await _prefs.setBool('enableAudioAutoPlay', value);
  }
}