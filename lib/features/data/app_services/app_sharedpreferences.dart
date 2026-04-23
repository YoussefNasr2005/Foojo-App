import 'package:shared_preferences/shared_preferences.dart';

class AppSharedPrefs {
  static late SharedPreferences prefs;

  static late bool _isDarkTheme;
  static late bool _isFirstTime;

  static Future<void> init() async {
    prefs = await SharedPreferences.getInstance();

    _isDarkTheme = prefs.getBool('isDarkTheme') ?? false;
    _isFirstTime = prefs.getBool('isFirstTime') ?? true;
  }

  static bool isDarkTheme() => _isDarkTheme;
  static bool isFirstTime() => _isFirstTime;

  static Future<void> setIsDarkTheme(bool value) async {
    _isDarkTheme = value;
    await prefs.setBool('isDarkTheme', value);
  }

  static Future<void> setFirstTimeFalse() async {
    _isFirstTime = false;
    await prefs.setBool('isFirstTime', false);
  }
}
