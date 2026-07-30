import 'package:flutter/material.dart';
import 'package:foojo_app/features/data/app_services/app_sharedpreferences.dart';

class ThemeProvider extends ChangeNotifier {
  ThemeMode _themeMode = AppSharedPrefs.isDarkTheme() ? .dark : .light;

  ThemeMode get themeMode => _themeMode;

  void toggleTheme() async {
    _themeMode = _themeMode == ThemeMode.dark
        ? ThemeMode.light
        : ThemeMode.dark;

    await AppSharedPrefs.setIsDarkTheme(_themeMode == .dark);
    notifyListeners();
  }
}
