import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../manager_dark/setings_cubit/setings_cubit.dart';
import '../../../manager_dark/setings_states/seting_states.dart';
import '../BookingScreen/BookingScreen.dart';

class ChooseTimeScreen extends StatefulWidget {
  final String selectedDay;
  const ChooseTimeScreen({super.key, required this.selectedDay});
  @override
  State<ChooseTimeScreen> createState() => _ChooseTimeScreenState();
}

class _ChooseTimeScreenState extends State<ChooseTimeScreen> {
  int selectedTimeIndex = 0;
  final List<String> timesEn = [
    "from 11:00 AM to 1:00 PM",
    "from 2:00 PM to 4:00 PM",
    "from 6:00 PM to 9:00 PM",
  ];

  final List<String> timesAr = [
    "من 11:00 ص إلى 1:00 م",
    "من 2:00 م إلى 4:00 م",
    "من 6:00 م إلى 9:00 م",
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
        Color cardColor = isDark ? const Color(0xFF1E1E1E) : Colors.white;
        Color headerCardColor = isDark
            ? const Color(0xFF1B3A5F)
            : const Color(0xFFBDD4E7);

        const Color bookingBtnColor = Color(0xFF0A1931);

        final times = isArabic ? timesAr : timesEn;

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
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          body: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Column(
              children: [
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: headerCardColor,
                    borderRadius: BorderRadius.circular(15),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Text(
                          widget.selectedDay,
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            color: isDark ? Colors.white : Colors.black,
                          ),
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 15,
                          vertical: 8,
                        ),
                        decoration: BoxDecoration(
                          color: const Color(0xFF5D8AA8),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Text(
                          isArabic ? 'اختر' : 'Choose',
                          style: const TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 30),

                Expanded(
                  child: ListView.builder(
                    itemCount: times.length,
                    itemBuilder: (context, index) {
                      bool isSelected = selectedTimeIndex == index;
                      return Container(
                        margin: const EdgeInsets.only(bottom: 15),
                        padding: const EdgeInsets.all(15),
                        decoration: BoxDecoration(
                          color: cardColor,
                          borderRadius: BorderRadius.circular(15),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(
                                isDark ? 0.3 : 0.05,
                              ),
                              blurRadius: 10,
                            ),
                          ],
                          border: isDark
                              ? Border.all(color: Colors.white10)
                              : null,
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Row(
                              children: [
                                const Icon(
                                  Icons.access_time_filled,
                                  color: Color(0xFF5D8AA8),
                                ),
                                const SizedBox(width: 10),
                                Text(
                                  times[index],
                                  style: TextStyle(color: textColor),
                                ),
                              ],
                            ),
                            ElevatedButton(
                              onPressed: () =>
                                  setState(() => selectedTimeIndex = index),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: isSelected
                                    ? const Color(0xFF5D8AA8)
                                    : (isDark
                                          ? Colors.white12
                                          : const Color(
                                              0xFFBDD4E7,
                                            ).withOpacity(0.5)),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(10),
                                ),
                                elevation: 0,
                              ),
                              child: Text(
                                isArabic ? 'اختر' : 'Choose',
                                style: TextStyle(
                                  color: isSelected
                                      ? Colors.white
                                      : (isDark
                                            ? Colors.white60
                                            : Colors.black),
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
                    padding: const EdgeInsets.only(bottom: 20),
                    child: ElevatedButton(
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => BookingScreen(
                              selectedDay: widget.selectedDay,
                              selectedTime: times[selectedTimeIndex],
                            ),
                          ),
                        );
                      },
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
          ),
        );
      },
    );
  }
}
