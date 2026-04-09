import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../manager_dark/setings_cubit/setings_cubit.dart';
import '../manager_dark/setings_states/seting_states.dart';
import 'Booking_confirmation.dart';

class Chooseyourpreferredtime extends StatefulWidget {
  const Chooseyourpreferredtime({super.key});

  @override
  State<Chooseyourpreferredtime> createState() =>
      _ChooseyourpreferredtimeState();
}

class _ChooseyourpreferredtimeState extends State<Chooseyourpreferredtime> {
  int? selectedTimeIndex;

  final List<String> timeSlotsEn = [
    "from 3:00 PM to 5:00 PM",
    "from 6:00 PM to 8:00 PM",
    "from 8:00 PM to 10:00 PM",
  ];

  final List<String> timeSlotsAr = [
    "من 3:00 م إلى 5:00 م",
    "من 6:00 م إلى 8:00 م",
    "من 8:00 م إلى 10:00 م",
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
        Color iconColor = isDark ? Colors.white : Colors.black;

        final timeSlots = isArabic ? timeSlotsAr : timeSlotsEn;

        return Scaffold(
          backgroundColor: bgColor,
          appBar: AppBar(
            backgroundColor: bgColor,
            elevation: 0,
            leading: IconButton(
              icon: Icon(Icons.arrow_back, color: iconColor),
              onPressed: () => Navigator.pop(context),
            ),
            title: Text(
              isArabic ? "اختر الوقت المفضل" : "Choose your preferred time",
              style: TextStyle(
                color: textColor,
                fontSize: 16,
                fontWeight: FontWeight.w600,
              ),
            ),
            centerTitle: true,
          ),
          body: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              children: [
                Container(
                  height: 85,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 15,
                    vertical: 15,
                  ),
                  decoration: BoxDecoration(
                    color: isDark
                        ? const Color(0xFF2C3E50)
                        : const Color(0xFFC0D6E4),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        isArabic ? "الأربعاء، 26 نوفمبر، 2025" : "Wednesday, November 26, 2025",
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: isDark ? Colors.white : Colors.black,
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 15,
                          vertical: 6,
                        ),
                        decoration: BoxDecoration(
                          color: const Color(0xFF4A7FA7),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Text(
                          isArabic ? "مختار" : "Selected",
                          style: const TextStyle(color: Colors.white, fontSize: 12),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 40),

                Expanded(
                  child: ListView.builder(
                    itemCount: timeSlots.length,
                    itemBuilder: (context, index) {
                      return _buildTimeSlot(
                        index,
                        timeSlots[index],
                        isDark,
                        textColor,
                        cardColor,
                        isArabic,
                      );
                    },
                  ),
                ),

                // Booking Button
                SafeArea(
                  child: Padding(
                    padding: const EdgeInsets.only(top: 10),
                    child: SizedBox(
                      width: double.infinity,
                      height: 55,
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: selectedTimeIndex != null
                              ? const Color(0xFF0D1B2E)
                              : Colors.grey.shade400,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(15),
                          ),
                        ),
                        onPressed: selectedTimeIndex != null
                            ? () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) =>
                                        const BookingConfirmation(),
                                  ),
                                );
                              }
                            : null,
                        child: Text(
                          isArabic ? "حجز" : "Booking",
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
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

  Widget _buildTimeSlot(
    int index,
    String time,
    bool isDark,
    Color textColor,
    Color cardColor,
    bool isArabic,
  ) {
    bool isSelected = selectedTimeIndex == index;

    return GestureDetector(
      onTap: () {
        setState(() {
          selectedTimeIndex = index;
        });
      },
      child: Container(
        height: 85,
        margin: const EdgeInsets.only(bottom: 20),
        padding: const EdgeInsets.all(15),
        decoration: BoxDecoration(
          color: isSelected ? const Color(0xFF4A7FA7) : cardColor,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(
            color: isSelected ? const Color(0xFF0D1B2E) : Colors.transparent,
            width: 1,
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(isDark ? 0.3 : 0.05),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Row(
          children: [
            Icon(
              Icons.access_time_filled,
              color: isSelected ? Colors.white : const Color(0xFF4A7FA7),
            ),
            const SizedBox(width: 15),
            Expanded(
              child: Text(
                time,
                style: TextStyle(
                  fontWeight: FontWeight.w500,
                  color: isSelected ? Colors.white : textColor,
                ),
              ),
            ),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 6),
              decoration: BoxDecoration(
                color: isSelected
                    ? Colors.white.withOpacity(0.3)
                    : const Color(0xFF4A7FA7),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Text(
                isSelected ? (isArabic ? "مختار" : "Selected") : (isArabic ? "اختر" : "Choose"),
                style: const TextStyle(color: Colors.white, fontSize: 12),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
