import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../manager_dark/setings_cubit/setings_cubit.dart';
import '../../../manager_dark/setings_states/seting_states.dart';
import 'ChooseTimeScreen1.dart';

class ChooseDayScreen1 extends StatefulWidget {
  const ChooseDayScreen1({super.key});
  @override
  State<ChooseDayScreen1> createState() => _ChooseDayScreenState();
}

class _ChooseDayScreenState extends State<ChooseDayScreen1> {
  int _selectedIndex = 0;
  final List<String> _datesEn = [
    'Wednesday, November 26, 2025',
    'Thursday, November 27, 2025',
    'Friday, November 28, 2025',
    'Saturday, November 29, 2025',
    'Sunday, November 30, 2025',
  ];

  final List<String> _datesAr = [
    'الأربعاء، 26 نوفمبر، 2025',
    'الخميس، 27 نوفمبر، 2025',
    'الجمعة، 28 نوفمبر، 2025',
    'السبت، 29 نوفمبر، 2025',
    'الأحد، 30 نوفمبر، 2025',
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

        Color bannerColor = isDark
            ? const Color(0xFF1E1E1E)
            : const Color(0xFFBDD4E7);
        Color selectedBorderColor = isDark
            ? const Color(0xFF7BA6C9)
            : const Color(0xFF5A789C);
        Color unselectedButtonBg = isDark ? Colors.white10 : Colors.white;
        Color buttonBgColor = isDark
            ? const Color(0xFF4A7FA7)
            : const Color(0xFF0D1B3E);

        final dates = isArabic ? _datesAr : _datesEn;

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
              isArabic ? 'اختر اليوم' : 'Choose day',
              style: TextStyle(
                color: textColor,
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          body: Column(
            children: [
              Expanded(
                child: ListView.separated(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 20,
                    vertical: 25,
                  ),
                  itemCount: dates.length,
                  separatorBuilder: (context, index) =>
                      const SizedBox(height: 20),
                  itemBuilder: (context, index) {
                    final bool isSelected = index == _selectedIndex;
                    return GestureDetector(
                      onTap: () {
                        setState(() {
                          _selectedIndex = index;
                        });
                      },
                      child: Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(20),
                        decoration: BoxDecoration(
                          color: bannerColor,
                          borderRadius: BorderRadius.circular(15),
                          border: Border.all(
                            color: isSelected
                                ? selectedBorderColor
                                : Colors.transparent,
                            width: 2,
                          ),
                          boxShadow: isDark
                              ? []
                              : [
                                  BoxShadow(
                                    color: Colors.black.withOpacity(0.03),
                                    blurRadius: 10,
                                    offset: const Offset(0, 4),
                                  ),
                                ],
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              dates[index],
                              style: TextStyle(
                                color: isDark ? Colors.white : Colors.black,
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(height: 15),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 25,
                                vertical: 12,
                              ),
                              decoration: BoxDecoration(
                                color: isSelected
                                    ? selectedBorderColor
                                    : unselectedButtonBg,
                                borderRadius: BorderRadius.circular(10),
                              ),
                              child: Text(
                                isArabic ? 'اختر' : 'Choose',
                                style: TextStyle(
                                  color: isSelected ? Colors.white : textColor,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 15,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),
              SafeArea(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(20, 0, 20, 30),
                  child: ElevatedButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => ChooseTimeScreen1(
                            selectedDay: dates[_selectedIndex],
                          ),
                        ),
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: buttonBgColor,
                      minimumSize: const Size(double.infinity, 65),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(18),
                      ),
                      elevation: 0,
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
