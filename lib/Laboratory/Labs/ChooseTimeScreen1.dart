import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../manager_dark/setings_cubit/setings_cubit.dart';
import '../../../manager_dark/setings_states/seting_states.dart';
import 'BookingConfirmationScreen.dart';

class ChooseTimeScreen1 extends StatefulWidget {
  final String selectedDay;
  const ChooseTimeScreen1({super.key, required this.selectedDay});
  @override
  State<ChooseTimeScreen1> createState() => _ChooseTimeScreenState();
}

class _ChooseTimeScreenState extends State<ChooseTimeScreen1> {
  int _selectedTimeIndex = 1;
  final List<String> _timesEn = [
    'from 9:00 AM to 1:00 PM',
    'from 2:00 AM to 4:00 PM',
    'from 6:00 AM to 11:00 PM',
  ];

  final List<String> _timesAr = [
    'من 9:00 ص إلى 1:00 م',
    'من 2:00 م إلى 4:00 م',
    'من 6:00 م إلى 11:00 م',
  ];

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<SetingsCubit, setingstates>(
      builder: (context, state) {
        final cubit = context.read<SetingsCubit>();
        bool isDark = cubit.isDark;
        bool isArabic = cubit.isArabic;

        Color bgColor = isDark ? const Color(0xFF121212) : Colors.white;
        Color cardColor = isDark ? const Color(0xFF1E1E1E) : Colors.white;
        Color textColor = isDark ? Colors.white : Colors.black;

        Color headerBg = isDark
            ? const Color(0xFF1E1E1E)
            : const Color(0xFFBDD4E7);
        Color accentColor = isDark
            ? const Color(0xFF7BA6C9)
            : const Color(0xFF5A789C);
        Color buttonBg = isDark
            ? const Color(0xFF4A7FA7)
            : const Color(0xFF0D1B3E);
        Color unselectedBadge = isDark
            ? Colors.white12
            : const Color(0xFFBDD4E7);

        final times = isArabic ? _timesAr : _timesEn;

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
              isArabic ? 'اختر وقتك المفضل' : 'Choose your preferred time',
              style: TextStyle(
                color: textColor,
                fontSize: 17,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          body: Column(
            children: [
              Padding(
                padding: const EdgeInsets.all(20),
                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: headerBg,
                    borderRadius: BorderRadius.circular(15),
                    border: isDark ? Border.all(color: Colors.white10) : null,
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        widget.selectedDay,
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 13,
                          color: isDark ? Colors.white : Colors.black,
                        ),
                      ),
                      Icon(Icons.check_circle, color: accentColor),
                    ],
                  ),
                ),
              ),

              Expanded(
                child: ListView.separated(
                  itemCount: times.length,
                  separatorBuilder: (context, index) =>
                      const SizedBox(height: 15),
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  itemBuilder: (context, index) {
                    final bool isSelected = index == _selectedTimeIndex;
                    return GestureDetector(
                      onTap: () => setState(() => _selectedTimeIndex = index),
                      child: Container(
                        padding: const EdgeInsets.all(20),
                        decoration: BoxDecoration(
                          color: cardColor,
                          borderRadius: BorderRadius.circular(15),
                          border: Border.all(
                            color: isSelected
                                ? accentColor
                                : (isDark
                                      ? Colors.white10
                                      : Colors.transparent),
                            width: 1.5,
                          ),
                          boxShadow: isDark
                              ? []
                              : [
                                  BoxShadow(
                                    color: Colors.black.withOpacity(0.05),
                                    blurRadius: 10,
                                  ),
                                ],
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Icon(Icons.access_time_rounded, color: accentColor),
                            Expanded(
                              child: Padding(
                                padding: const EdgeInsets.symmetric(horizontal: 10),
                                child: Text(
                                  times[index],
                                  style: TextStyle(
                                    fontWeight: FontWeight.w600,
                                    color: textColor,
                                  ),
                                ),
                              ),
                            ),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 15,
                                vertical: 8,
                              ),
                              decoration: BoxDecoration(
                                color: isSelected
                                    ? accentColor
                                    : unselectedBadge,
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: Text(
                                isArabic ? 'اختر' : 'Choose',
                                style: TextStyle(
                                  color: isSelected ? Colors.white : textColor,
                                  fontSize: 12,
                                  fontWeight: FontWeight.bold,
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

              Padding(
                padding: const EdgeInsets.fromLTRB(20, 0, 20, 30),
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => BookingConfirmationScreen1(
                          finalDay: widget.selectedDay,
                          finalTime: times[_selectedTimeIndex],
                        ),
                      ),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: buttonBg,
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
            ],
          ),
        );
      },
    );
  }
}
