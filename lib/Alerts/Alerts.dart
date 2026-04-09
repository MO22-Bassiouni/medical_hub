import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../manager_dark/setings_cubit/setings_cubit.dart';
import '../manager_dark/setings_states/seting_states.dart';

class Alerts extends StatefulWidget {
  const Alerts({super.key});

  @override
  State<Alerts> createState() => _AlertsState();
}

class _AlertsState extends State<Alerts> {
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
              isArabic ? "التنبيهات" : "Alerts",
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
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    isArabic ? "لا توجد إشعارات" : "There are no notifications",
                    style: TextStyle(
                      color: innerTextColor,
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        isArabic ? "حتى الآن" : "yet",
                        style: TextStyle(
                          color: innerTextColor,
                          fontSize: 18,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(width: 8),
                      Image.asset(
                        "assets/icon_natfigan/Vector (5).png",
                        width: 22,
                        height: 22,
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
