import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mwdical_hub/app_colors/app_colors.dart';
import '../manager_dark/setings_cubit/setings_cubit.dart';
import '../manager_dark/setings_states/seting_states.dart';
import 'onbording_2.dart';

class onbording_1 extends StatelessWidget {
  const onbording_1({super.key});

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
                    MaterialPageRoute(builder: (context) => const onbording_2()),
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
                  "assets/esplash_escren/esplash2.png",
                  height: 473,
                  width: 325,
                  fit: BoxFit.contain,
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(left: 21, right: 21),
                child: Text(
                  isArabic ? "رعاية ذكية لحياة أفضل" : "Smart care a better life",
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
                      ? "حل حديث للرعاية الصحية يسهل على المرضى حجز المواعيد وتلقي الرعاية بسرعة وأمان"
                      : "A modern healthcare solution that makes it easy for patients to book appointments and receive care quickly and securely",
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
                          builder: (context) => const onbording_2(),
                        ),
                      );
                    },
                    child: Center(
                      child: Image.asset(
                        "assets/icons_esplash/icon_esplash_1.png",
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
