import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:flutter_localizations/flutter_localizations.dart';

import 'esplash_ascren/wsplash_ascren.dart';
import 'Sign_up/Login/login.dart';
import 'home_escren/home_escren.dart';
import 'manager_dark/setings_cubit/setings_cubit.dart';
import 'manager_dark/setings_states/seting_states.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();

  runApp(
    BlocProvider(
      create: (context) => SetingsCubit(),
      child: const MyAppWrapper(),
    ),
  );
}

class MyAppWrapper extends StatelessWidget {
  const MyAppWrapper({super.key});

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<SharedPreferences>(
      future: SharedPreferences.getInstance(),
      builder: (context, snapshot) {
        if (!snapshot.hasData) {
          return const MaterialApp(
            debugShowCheckedModeBanner: false,
            home: Scaffold(body: Center(child: CircularProgressIndicator())),
          );
        }

        final prefs = snapshot.data!;
        final bool isFirstTime = prefs.getBool('isFirstTime') ?? true;
        final User? user = FirebaseAuth.instance.currentUser;

        Widget startScreen;
        if (isFirstTime) {
          startScreen = const esplash1(isFirstTime: true);
        } else {
          if (user != null) {
            startScreen = const home_escren();
          } else {
            startScreen = const Login();
          }
        }

        return MyApp(startScreen: startScreen);
      },
    );
  }
}

class MyApp extends StatelessWidget {
  final Widget startScreen;

  const MyApp({super.key, required this.startScreen});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<SetingsCubit, setingstates>(
      builder: (context, state) {
        final cubit = context.read<SetingsCubit>();

        return MaterialApp(
          debugShowCheckedModeBanner: false,
          title: 'Medical Hub',
          
          // دعم اللغة العربية
          locale: cubit.isArabic ? const Locale('ar') : const Locale('en'),
          supportedLocales: const [
            Locale('en'),
            Locale('ar'),
          ],
          localizationsDelegates: const [
            GlobalMaterialLocalizations.delegate,
            GlobalWidgetsLocalizations.delegate,
            GlobalCupertinoLocalizations.delegate,
          ],

          themeMode: cubit.isDark ? ThemeMode.dark : ThemeMode.light,

          theme: ThemeData(
            brightness: Brightness.light,
            scaffoldBackgroundColor: const Color(0xFFF6FAFD),
            fontFamily: cubit.isArabic ? 'Cairo' : null, // يمكنك إضافة خط عربي هنا
          ),

          darkTheme: ThemeData(
            brightness: Brightness.dark,
            scaffoldBackgroundColor: const Color(0xFF121212),
            fontFamily: cubit.isArabic ? 'Cairo' : null,
          ),

          home: startScreen,
        );
      },
    );
  }
}
