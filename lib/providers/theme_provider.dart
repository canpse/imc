import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ThemeProvider extends ChangeNotifier {
  ThemeMode _themeMode = ThemeMode.light;

  ThemeMode get themeMode => _themeMode;
  static const String themePrefsKey = "themeMode";

  ThemeProvider({bool initialIsDark = false})
    : _themeMode = initialIsDark ? ThemeMode.dark : ThemeMode.light;

  void toggleTheme(bool isDark) async {
    _themeMode = isDark ? ThemeMode.dark : ThemeMode.light;
    notifyListeners();

    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setBool(themePrefsKey, isDark);
    } catch (e) {
      print("Erro ao salvar o tema: $e");
    }
  }

}
