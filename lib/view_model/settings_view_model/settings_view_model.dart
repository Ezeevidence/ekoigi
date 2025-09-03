// view_model/settings_view_model.dart
import 'package:flutter/material.dart';
import '../../utils/locator.dart';
import '../../utils/shared_pref.dart';


class SettingsViewModel extends ChangeNotifier {
  bool _isDarkMode = false;
  String _selectedLanguage = 'English';
  bool _enableNotifications = true;
  bool _enableAudioAutoPlay = true;

  // Getters
  bool get isDarkMode => _isDarkMode;
  String get selectedLanguage => _selectedLanguage;
  bool get enableNotifications => _enableNotifications;
  bool get enableAudioAutoPlay => _enableAudioAutoPlay;

  // Setters
  void toggleDarkMode(bool value) {
    _isDarkMode = value;
    notifyListeners();
  }

  void setLanguage(String language) {
    _selectedLanguage = language;
    notifyListeners();
  }

  void toggleNotifications(bool value) {
    _enableNotifications = value;
    notifyListeners();
  }

  void toggleAudioAutoPlay(bool value) {
    _enableAudioAutoPlay = value;
    notifyListeners();
  }
}