import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../Sign_up/Sign_up.dart';
import '../app_colors/app_colors.dart';
import '../manager_dark/setings_cubit/setings_cubit.dart';
import '../manager_dark/setings_states/seting_states.dart';

class onbording_3 extends StatelessWidget {
  const onbording_3({super.key});

  Future<void> _finishOnboarding(BuildContext context) async {
    final shared = await SharedPreferences.getInstance();
    await shared.setBool('showOnboarding', false);

    if (context.mounted) {
      Navigator.pushAndRemoveUntil(
        context,
        MaterialPageRoute(builder: (context) => Signup()),
        (route) => false,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<SetingsCubit, setingstates>(
      builder: (context, state) {
        final cubit = context.read<SetingsCubit>();
        bool isArabic = cubit.isArabic;

        return Scaffold(
          appBar: AppBar(
            backgroundColor: appcolors.boxicons(context),
            actions: [
              TextButton(
                onPressed: () async {
                  await _finishOnboarding(context);
                },
                child: Text(
                  isArabic ? 'إنهاء' : 'Finish',
                  style: TextStyle(
                    color: appcolors.boxicons(context),
                    fontSize: 18,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
              const SizedBox(width: 23),
            ],
          ),
          backgroundColor: appcolors.boxicons(context),
          body: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    Image.asset(
                      "assets/esplash_escren/esplash4.png",
                      height: 473,
                      width: 325,
                      fit: BoxFit.contain,
                    ),
                    Positioned(
                      top: 126,
                      left: 40,
                      child: Image.asset(
                        "assets/esplash_escren/esplash1.png",
                        height: 115,
                        width: 111,
                      ),
                    ),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 21),
                child: Text(
                  isArabic ? "بسهولة وأمان من خلال ميديهب" : "Easily and safely through medihub",
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 24,
                    color: appcolors.boxicons(context),
                  ),
                ),
              ),
              const SizedBox(height: 18),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 38),
                child: Text(
                  isArabic
                      ? "تجربة رعاية صحية سريعة وآمنة ومتصلة"
                      : "Fast, secure, and connected healthcare experience",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.w400,
                    letterSpacing: 0.2,
                    color: appcolors.boxicons(context),
                  ),
                ),
              ),
              const Spacer(),
              SafeArea(
                child: Material(
                  color: Colors.transparent,
                  child: InkWell(
                    customBorder: const CircleBorder(),
                    splashColor: Colors.blue.withOpacity(0.2),
                    onTap: () async {
                      await _finishOnboarding(context);
                    },
                    child: Center(
                      child: Image.asset(
                        "assets/icons_esplash/icon_esplash_3.png",
                        width: 100,
                        height: 100,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
