import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../manager_dark/setings_cubit/setings_cubit.dart';
import '../../../manager_dark/setings_states/seting_states.dart';
import '../ChooseTimeScreen/ChooseTimeScreen.dart';

class ChooseDayScreen extends StatefulWidget {
  const ChooseDayScreen({super.key});
  @override
  State<ChooseDayScreen> createState() => _ChooseDayScreenState();
}

class _ChooseDayScreenState extends State<ChooseDayScreen> {
  int selectedIndex = 0;
  final List<String> daysEn = [
    "Wednesday, November 26, 2025",
    "Thursday, November 27, 2025",
    "Friday, November 28, 2025",
    "Saturday, November 29, 2025",
    "Sunday, November 30, 2025",
  ];

  final List<String> daysAr = [
    "الأربعاء، 26 نوفمبر، 2025",
    "الخميس، 27 نوفمبر، 2025",
    "الجمعة، 28 نوفمبر، 2025",
    "السبت، 29 نوفمبر، 2025",
    "الأحد، 30 نوفمبر، 2025",
  ];

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<SetingsCubit, setingstates>(
      builder: (context, state) {
        final cubit = context.read<SetingsCubit>();
        bool isDark = cubit.isDark;
        bool isArabic = cubit.isArabic;

        Color bgColor = isDark ? const Color(0xFF121212) : Colors.white;
        Color textColor = isDark ? Colors.white : Colors.black;
        Color cardColor = isDark
            ? const Color(0xFF1B3A5F)
            : const Color(0xFFBDD4E7);

        const Color bookingBtnColor = Color(0xFF0A1931);

        final days = isArabic ? daysAr : daysEn;

        return Scaffold(
          backgroundColor: bgColor,
          appBar: AppBar(
            backgroundColor: bgColor,
            elevation: 0,
            leading: IconButton(
              icon: Icon(Icons.arrow_back, color: textColor),
              onPressed: () => Navigator.pop(context),
            ),
            title: Text(
              isArabic ? 'اختر اليوم المناسب' : 'Choose the right day',
              style: TextStyle(color: textColor, fontWeight: FontWeight.bold),
            ),
          ),
          body: Column(
            children: [
              Expanded(
                child: ListView.builder(
                  itemCount: days.length,
                  itemBuilder: (context, index) {
                    bool isSelected = selectedIndex == index;
                    return Container(
                      margin: const EdgeInsets.symmetric(
                        horizontal: 20,
                        vertical: 10,
                      ),
                      padding: const EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        color: cardColor,
                        borderRadius: BorderRadius.circular(15),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            days[index],
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 16,
                              color: isDark ? Colors.white : Colors.black,
                            ),
                          ),
                          const SizedBox(height: 12),
                          ElevatedButton(
                            onPressed: () =>
                                setState(() => selectedIndex = index),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: isSelected
                                  ? const Color(0xFF5D8AA8)
                                  : (isDark ? Colors.white10 : Colors.white),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(10),
                              ),
                              elevation: isSelected ? 2 : 0,
                            ),
                            child: Text(
                              isArabic ? 'اختر' : 'Choose',
                              style: TextStyle(
                                color: isSelected
                                    ? Colors.white
                                    : (isDark ? Colors.white70 : Colors.black),
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ),
              SafeArea(
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: ElevatedButton(
                    onPressed: () => Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) =>
                            ChooseTimeScreen(selectedDay: days[selectedIndex]),
                      ),
                    ),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: bookingBtnColor,
                      minimumSize: const Size(double.infinity, 60),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(15),
                      ),
                    ),
                    child: Text(
                      isArabic ? 'حجز' : 'Booking',
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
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
