import 'package:flutter/material.dart';

class LanguageService extends ChangeNotifier {
  String _languageCode = 'vi'; // Mặc định là tiếng Việt

  String get languageCode => _languageCode;

  void changeLanguage(String newLanguageCode) {
    if (_languageCode != newLanguageCode) {
      _languageCode = newLanguageCode;
      notifyListeners();
    }
  }

  bool get isVietnamese => _languageCode == 'vi';
  bool get isEnglish => _languageCode == 'en';
}
