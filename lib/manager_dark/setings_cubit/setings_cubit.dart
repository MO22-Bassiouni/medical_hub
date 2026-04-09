import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../setings_states/seting_states.dart';
import '../ThemeMethods/ThemeMethods.dart';

class SetingsCubit extends Cubit<setingstates> {

  SetingsCubit() : super(Initialsetingstates()) {
    getTheme();
    getLanguage();
  }

  bool isDark = false;
  bool isArabic = false;

  String? get userName => FirebaseAuth.instance.currentUser?.displayName;

  Future<void> getTheme() async {
    isDark = await ThemeMethods.isDarkMode();
    _emitState();
  }

  Future<void> getLanguage() async {
    final prefs = await SharedPreferences.getInstance();
    isArabic = prefs.getBool('isArabic') ?? false;
    _emitState();
  }

  void changeThene({required bool newvalue}) {
    isDark = newvalue;
    ThemeMethods.saveThene(isDark: newvalue);
    _emitState();
  }

  void toggleLanguage() async {
    isArabic = !isArabic;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('isArabic', isArabic);
    _emitState();
  }

  void _emitState() {
    if (isDark) {
      emit(DarkThemesetingstates());
    } else {
      emit(LightThemesetingstates());
    }
  }
}