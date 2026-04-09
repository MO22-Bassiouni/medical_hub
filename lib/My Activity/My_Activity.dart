import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../manager_dark/setings_cubit/setings_cubit.dart';
import '../manager_dark/setings_states/seting_states.dart';

class My_Activity extends StatefulWidget {
  const My_Activity({super.key});

  @override
  State<My_Activity> createState() => _My_ActivityState();
}

class _My_ActivityState extends State<My_Activity> {
  @override
  Widget build(BuildContext context) {
    return BlocBuilder<SetingsCubit, setingstates>(
      builder: (context, state) {
        final cubit = context.read<SetingsCubit>();
        bool isDark = cubit.isDark;
        bool isArabic = cubit.isArabic;

        Color bgColor = isDark ? const Color(0xFF121212) : Colors.white;
        Color cardColor = isDark
            ? const Color(0xFF1E1E1E)
            : const Color(0xFF0A1931);
        Color textColor = isDark ? Colors.white : Colors.black;
        Color appBarIconColor = isDark ? Colors.white : Colors.black;
        Color innerTextColor = Colors.white;

        return Scaffold(
          backgroundColor: bgColor,
          appBar: AppBar(
            backgroundColor: bgColor,
            elevation: 0,
            leading: IconButton(
              icon: Icon(Icons.arrow_back, color: appBarIconColor),
              onPressed: () {
                Navigator.pop(context);
              },
            ),
            title: Text(
              isArabic ? "نشاطي" : "My Activity",
              style: TextStyle(color: textColor, fontWeight: FontWeight.bold),
            ),
            centerTitle: false,
          ),
          body: Center(
            child: Container(
              width: 299,
              height: 151,
              decoration: BoxDecoration(
                color: cardColor,
                borderRadius: BorderRadius.circular(16),
              ),
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    isArabic ? "ليس لديك أي أنشطة" : "You have no activities",
                    style: TextStyle(
                      color: innerTextColor,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Image.asset(
                        "assets/icon_natfigan/mynaui_activity-solid.png",
                        width: 24,
                        height: 24,
                        color: innerTextColor,
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
