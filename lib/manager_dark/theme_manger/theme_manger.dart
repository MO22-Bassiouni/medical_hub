import 'package:flutter/material.dart';
ThemeData darkTheme = ThemeData.dark().copyWith();
ThemeData LightMode = ThemeData.light().copyWith();
ThemeData getAppTheme({required bool isDarkMode,}){
return isDarkMode ? darkTheme : LightMode;
}