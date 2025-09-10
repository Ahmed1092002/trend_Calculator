import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

class LanguageProvider with ChangeNotifier {
  static const String _languageKey = 'selected_language';

  String _currentLanguage = 'ar'; // Default to Arabic
  bool _isRTL = true; // Default to RTL for Arabic

  String get currentLanguage => _currentLanguage;
  bool get isRTL => _isRTL;
  bool get isArabic => _currentLanguage == 'ar';
  bool get isEnglish => _currentLanguage == 'en';

  LanguageProvider() {
    _loadLanguage();
  }

  Future<void> _loadLanguage() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      _currentLanguage = prefs.getString(_languageKey) ?? 'ar';
      _isRTL = _currentLanguage == 'ar';
      notifyListeners();
    } catch (e) {
      // Keep default values
    }
  }

  Future<void> setLanguage(String languageCode) async {
    if (languageCode == _currentLanguage) return;

    _currentLanguage = languageCode;
    _isRTL = languageCode == 'ar';

    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString(_languageKey, languageCode);
    } catch (e) {
      // Handle error silently
    }

    notifyListeners();
  }

  Future<void> toggleLanguage() async {
    await setLanguage(_currentLanguage == 'ar' ? 'en' : 'ar');
  }
}
