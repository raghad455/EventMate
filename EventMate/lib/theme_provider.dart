import 'package:flutter/material.dart';
import 'package:get_storage/get_storage.dart';


class ThemeProvider with ChangeNotifier {
  final box = GetStorage();

  bool _isDarkMode = false;
  String _appFont = "PlaypenSansArabic-VariableFont_wght"; // اسم الخط بدون امتداد .ttf
  String _appLanguage = "Arabic";

  ThemeProvider() {
    _loadSettings();
  }

  // getters
  bool get isDarkMode => _isDarkMode;
  String get appFont => _appFont;
  String get appLanguage => _appLanguage;

  // ThemeData بناء الثيم للتطبيق
  ThemeData get themeData {
    final baseTheme = _isDarkMode ? ThemeData.dark() : ThemeData.light();
    return baseTheme.copyWith(
      textTheme: baseTheme.textTheme.apply(fontFamily: _appFont),
    );
  }

  // تغيير الثيم
  void toggleTheme(bool value) {
    _isDarkMode = value;
    box.write("isDarkMode", value);
    notifyListeners();
  }

  // تغيير الخط
  void changeFont(String font) {
    _appFont = font;
    box.write("appFont", font);
    notifyListeners();
  }

  // تغيير اللغة
  void changeLanguage(String lang) {
    _appLanguage = lang;
    box.write("appLanguage", lang);
    notifyListeners();
  }

  // تحميل الإعدادات من التخزين المحلي
  void _loadSettings() {
    _isDarkMode = box.read("isDarkMode") ?? false;
    _appFont = box.read("appFont") ?? "PlaypenSansArabic-VariableFont_wght";
    _appLanguage = box.read("appLanguage") ?? "Arabic";
  }
}
