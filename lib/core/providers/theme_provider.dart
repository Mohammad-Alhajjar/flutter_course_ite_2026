import 'package:flutter/material.dart';
import '../constants/app_keys.dart';
import '../../main.dart';

class ThemeProvider extends ChangeNotifier {
  
  bool isDarkTheme = false; // ture Theme is Dark and fasle Theme is Light

  void loadTheme() {
    isDarkTheme = storage.getBool(AppKeys.isDarkThemeKey) ?? false;
    notifyListeners();
  }

  void toggleTheme() {
    isDarkTheme = !isDarkTheme;
    storage.setBool(AppKeys.isDarkThemeKey, isDarkTheme);
    notifyListeners();
  }
}
