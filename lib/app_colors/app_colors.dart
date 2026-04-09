import 'package:flutter/material.dart';

abstract class appcolors {
  static Color getThemeColor(
    BuildContext context, {
    required Color light,
    required Color dark,
  }) {
    return Theme.of(context).brightness == Brightness.dark ? dark : light;
  }

  static Color home_app(BuildContext context) => getThemeColor(
    context,
    light: const Color(0xFFF6FAFD),
    dark: const Color(0xFF121212),
  );

  static Color texst(BuildContext context) => getThemeColor(
    context,
    light: const Color(0xFF000000),
    dark: const Color(0xFFFFFFFF),
  );

  static Color boxicons(BuildContext context) => getThemeColor(
    context,
    light: const Color(0xFFB3CFE5),
    dark: const Color(0xFF1E1E1E),
  );

  static Color box_texst(BuildContext context) => getThemeColor(
    context,
    light: const Color(0xFF0A1931),
    dark: const Color(0xFFD6E2ED),
  );

  static Color box_texstsacnd(BuildContext context) => getThemeColor(
    context,
    light: const Color(0xFF4A7FA7),
    dark: const Color(0xFF6B9BC3),
  );

  static Color icons_home(BuildContext context) => getThemeColor(
    context,
    light: const Color(0xFF1A3D63),
    dark: const Color(0xFFB3CFE5),
  );

  static Color skep(BuildContext context) =>
      getThemeColor(context, light: const Color(0xFFA6A3A3), dark: Colors.grey);
}
