import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';
import 'package:mwdical_hub/home_escren/home_escren.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../onbording_esplash/onbording_1.dart';

class esplash1 extends StatelessWidget {
  const esplash1({super.key, required bool isFirstTime});

  Future<void> _navigate(BuildContext context) async {
    final shared = await SharedPreferences.getInstance();
    final bool showOnboarding = shared.getBool('showOnboarding') ?? true;

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (context) =>
            showOnboarding ? const onbording_1() : home_escren(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Center(
              child: ZoomIn(
                duration: const Duration(seconds: 3),
                child: Image.asset("assets/esplash_escren/esplash1.png"),
                onFinish: (direction) {
                  _navigate(context);
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
