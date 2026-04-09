import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mwdical_hub/app_colors/app_colors.dart';
import '../manager_dark/setings_cubit/setings_cubit.dart';
import '../manager_dark/setings_states/seting_states.dart';
import 'onbording_3.dart';

class onbording_2 extends StatelessWidget {
  const onbording_2({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<SetingsCubit, setingstates>(
      builder: (context, state) {
        final cubit = context.read<SetingsCubit>();
        bool isArabic = cubit.isArabic;

        return Scaffold(
          backgroundColor: appcolors.boxicons(context),
          appBar: AppBar(
            backgroundColor: appcolors.boxicons(context),
            actions: [
              TextButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const onbording_3()),
                  );
                },
                child: Text(
                  isArabic ? 'تخطي' : 'Skip',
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
          body: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Image.asset(
                  "assets/esplash_escren/esplash3.png",
                  height: 473,
                  width: 325,
                  fit: BoxFit.contain,
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 21),
                child: Text(
                  isArabic ? "رعايتك تبدأ من هنا." : "Your care starts here.",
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
                      ? "حل شامل للرعاية الصحية يتيح للمرضى وصولاً سريعاً للأطباء والمساعدة الطارئة وخدمات الأدوية في تطبيق واحد آمن"
                      : "A complete healthcare solution that gives patients fast access to doctors, emergency assistance, and medication services in one secure app",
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
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const onbording_3(),
                        ),
                      );
                    },
                    child: Center(
                      child: Image.asset(
                        "assets/icons_esplash/icons_esplash_2.png",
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
