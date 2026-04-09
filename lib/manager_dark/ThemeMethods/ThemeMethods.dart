import 'package:flutter/cupertino.dart';
import 'package:shared_preferences/shared_preferences.dart';

abstract class ThemeMethods {
  static bool getDeviceTheme() {
    return WidgetsBinding.instance.platformDispatcher.platformBrightness ==
        Brightness.dark;
  }

  static const String cacheThenekey = 'cacheThemekey';
  static Future<void> saveThene({required bool isDark}) async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    prefs.setBool(cacheThenekey, isDark);
  }

  static Future<bool> isDarkMode() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    return prefs.getBool(cacheThenekey) ?? getDeviceTheme();
  }
}
