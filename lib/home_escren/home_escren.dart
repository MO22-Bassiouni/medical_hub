import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../Alerts/Alerts.dart';
import '../Ask/Ask.dart';
import '../Booking/Choose_the_city.dart';
import '../Core/HOME_CORE/home_widget.dart';
import '../Emergency/Emergency_Choosethecity.dart';
import '../Home_care/Home_care.dart';
import '../Laboratory/Laboratory.dart';
import '../My Activity/My_Activity.dart';
import '../Pharmacy/Pharmacy_map.dart';
import '../manager_dark/setings_cubit/setings_cubit.dart';
import '../manager_dark/setings_states/seting_states.dart';
import '../profile/profile.dart';

class home_escren extends StatelessWidget {
  const home_escren({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<SetingsCubit, setingstates>(
      builder: (context, state) {
        final cubit = context.read<SetingsCubit>();
        bool isDark = cubit.isDark;
        bool isArabic = cubit.isArabic;

        Color bgColor = isDark
            ? const Color(0xFF121212)
            : const Color(0xFFF5F7F9);
        Color boxColor = isDark
            ? const Color(0xFF1E1E1E)
            : const Color(0xFFD6E2ED);
        Color textColor = isDark ? Colors.white : Colors.black;

        Color iconTextColor = isDark ? Colors.white : Colors.black;

        return Scaffold(
          backgroundColor: bgColor,
          body: SafeArea(
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: const EdgeInsets.only(
                      top: 82,
                      left: 16,
                      right: 16,
                    ),
                    child: Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        color: boxColor,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Image.asset(
                            'assets/esplash_escren/esplash1.png',
                            height: 184.97,
                            width: 184.97,
                          ),
                          const SizedBox(height: 19),
                          Text(
                            isArabic 
                                ? "مرحبًا بك في ميديكال هب - حجز سهل، متابعة دقيقة، ورعاية لصحتك وراحتك"
                                : "Welcome to Medical Hub – easy booking, follow-ups, and care for your health and comfort",
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontSize: 15.7,
                              fontWeight: FontWeight.bold,
                              color: textColor,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 41),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: Text(
                      isArabic ? "اقتراحات لك" : "Your suggestions",
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.w700,
                        color: textColor,
                      ),
                    ),
                  ),
                  const SizedBox(height: 40),
                  SafeArea(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      child: Column(
                        children: [
                          _buildRow([
                            {
                              "title": isArabic ? "مختبرات" : "Laboratory",
                              "image": "assets/Icons_Home/Laboratory.png",
                              "dest": const Laboratory(),
                            },
                            {
                              "title": isArabic ? "حجز" : "Booking",
                              "image": "assets/Icons_Home/Booking.png",
                              "dest": const Choosethecity(),
                            },
                            {
                              "title": isArabic ? "طوارئ" : "Emergency",
                              "image": "assets/Icons_Home/Emergency.png",
                              "dest": const Emergency_Choosethecity(),
                            },
                          ], iconTextColor),
                          const SizedBox(height: 33),
                          _buildRow([
                            {
                              "title": isArabic ? "صيدلية" : "Pharmacy",
                              "image": "assets/Icons_Home/Pharmacy.png",
                              "dest": const Pharmacy_map(),
                            },
                            {
                              "title": isArabic ? "رعاية منزلية" : "Home care",
                              "image": "assets/Icons_Home/Home care.png",
                              "dest": const HomeCareScreen(),
                            },
                            {
                              "title": isArabic ? "اسأل؟" : "Ask?",
                              "image": "assets/Icons_Home/Ask.png",
                              "dest": const AskDoctorScreen(),
                            },
                          ], iconTextColor),
                          const SizedBox(height: 33),
                          _buildRow([
                            {
                              "title": isArabic ? "نشاطي" : "My Activity",
                              "image": "assets/Icons_Home/My Activity.png",
                              "dest": const My_Activity(),
                            },
                            {
                              "title": isArabic ? "تنبيهات" : "Alerts",
                              "image": "assets/Icons_Home/Alerts.png",
                              "dest": const Alerts(),
                            },
                            {
                              "title": isArabic ? "حسابي" : "Profile",
                              "image": "assets/Icons_Home/Profile.png",
                              "dest": const ProfileScreen(),
                            },
                          ], iconTextColor),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildRow(List<Map<String, dynamic>> items, Color textColor) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: items.map((item) {
        return HomeItemWidget(
          title: item['title'],
          imagePath: item['image'],
          destination: item['dest'],
          textColor: textColor,
        );
      }).toList(),
    );
  }
}
