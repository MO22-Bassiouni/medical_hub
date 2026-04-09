import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../manager_dark/setings_cubit/setings_cubit.dart';
import '../../../manager_dark/setings_states/seting_states.dart';
import '../BookingFormScreen/BookingFormScreen.dart';

class doctor_info_screen extends StatefulWidget {
  final Map<String, String> doctorData;
  const doctor_info_screen({super.key, required this.doctorData});

  @override
  State<doctor_info_screen> createState() => _DoctorInfoScreenState();
}

class _DoctorInfoScreenState extends State<doctor_info_screen> {
  int? selectedDayIndex;

  final List<Map<String, dynamic>> availableDaysEn = [
    {'day': 'Wed, Nov 26, 2025', 'isAvailable': true},
    {'day': 'Thu, Nov 27, 2025', 'isAvailable': true},
    {'day': 'Fri, Nov 28, 2025', 'isAvailable': false},
    {'day': 'Sat, Nov 29, 2025', 'isAvailable': true},
  ];

  final List<Map<String, dynamic>> availableDaysAr = [
    {'day': 'الأربعاء، 26 نوفمبر، 2025', 'isAvailable': true},
    {'day': 'الخميس، 27 نوفمبر، 2025', 'isAvailable': true},
    {'day': 'الجمعة، 28 نوفمبر، 2025', 'isAvailable': false},
    {'day': 'السبت، 29 نوفمبر، 2025', 'isAvailable': true},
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
        Color cardBg = isDark ? const Color(0xFF1E1E1E) : Colors.white;
        Color primaryBlue = const Color(0xFF4A7FA7);
        Color unselectedDayColor = isDark
            ? const Color(0xFF2C2C2C)
            : const Color(0xFFC0D6E4);

        final availableDays = isArabic ? availableDaysAr : availableDaysEn;

        return Scaffold(
          backgroundColor: bgColor,
          appBar: AppBar(
            backgroundColor: bgColor,
            elevation: 0,
            centerTitle: true,
            leading: IconButton(
              icon: Icon(Icons.arrow_back, color: textColor),
              onPressed: () => Navigator.pop(context),
            ),
            title: Text(
              isArabic ? "معلومات الطبيب" : "Doctor's information",
              style: TextStyle(
                color: textColor,
                fontWeight: FontWeight.w600,
                fontSize: 18,
              ),
            ),
          ),
          body: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

              Container(
                margin: const EdgeInsets.all(20),
                padding: const EdgeInsets.all(15),
                decoration: BoxDecoration(
                  color: cardBg,
                  borderRadius: BorderRadius.circular(15),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(isDark ? 0.3 : 0.1),
                      blurRadius: 10,
                      spreadRadius: 2,
                    ),
                  ],
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    CircleAvatar(
                      radius: 35,
                      backgroundColor: isDark
                          ? Colors.grey[800]
                          : Colors.grey[200],
                      backgroundImage: AssetImage(widget.doctorData['image']!),
                    ),
                    const SizedBox(width: 15),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            widget.doctorData['name']!,
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 18,
                              color: textColor,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            widget.doctorData['title']!,
                            style: TextStyle(
                              fontSize: 12,
                              color: isDark ? Colors.grey[400] : Colors.black87,
                            ),
                          ),
                          const SizedBox(height: 6),
                          const Row(
                            children: [
                              Icon(Icons.star, color: Colors.amber, size: 16),
                              Icon(Icons.star, color: Colors.amber, size: 16),
                              Icon(Icons.star, color: Colors.amber, size: 16),
                              Icon(Icons.star, color: Colors.amber, size: 16),
                              Icon(
                                Icons.star_half,
                                color: Colors.amber,
                                size: 16,
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),


              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Column(
                  children: [
                    _buildInfoRow(
                      Icons.account_balance_wallet_outlined,
                      isArabic ? 'كشف العيادة: ' : 'Clinic visit: ',
                      widget.doctorData['price']!,
                      isDark,
                    ),
                    const SizedBox(height: 15),
                    _buildInfoRow(
                      Icons.access_time,
                      isArabic ? 'مدة الانتظار: ' : 'Waiting time : ',
                      isArabic ? '17 دقيقة' : '17 min',
                      isDark,
                    ),
                    const SizedBox(height: 15),
                    _buildInfoRow(
                      Icons.location_on_outlined,
                      isArabic ? 'الشروق، حي جاردينيا، عمارة 142' : 'El-Shorouk, Gardina neighborhood, Building 142',
                      '',
                      isDark,
                      isLocation: true,
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 25),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Text(
                  isArabic ? 'اختر اليوم' : 'Choose day',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                    color: textColor,
                  ),
                ),
              ),
              const SizedBox(height: 10),


              Expanded(
                child: ListView.builder(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  itemCount: availableDays.length,
                  itemBuilder: (context, index) {
                    final dayData = availableDays[index];
                    final isAvailable = dayData['isAvailable'];
                    final isSelected = selectedDayIndex == index;

                    return GestureDetector(
                      onTap: isAvailable
                          ? () => setState(() => selectedDayIndex = index)
                          : null,
                      child: Container(
                        margin: const EdgeInsets.only(bottom: 12),
                        padding: const EdgeInsets.symmetric(
                          horizontal: 15,
                          vertical: 12,
                        ),
                        decoration: BoxDecoration(
                          color: !isAvailable
                              ? (isDark
                                    ? Colors.grey[800]!.withOpacity(0.5)
                                    : Colors.grey[300])
                              : (isSelected ? primaryBlue : unselectedDayColor),
                          borderRadius: BorderRadius.circular(10),
                          border: isSelected
                              ? Border.all(
                                  color: isDark
                                      ? Colors.white
                                      : const Color(0xFF0D1B2E),
                                  width: 1.5,
                                )
                              : null,
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              dayData['day'],
                              style: TextStyle(
                                fontWeight: FontWeight.w600,
                                color: isSelected
                                    ? Colors.white
                                    : (isAvailable
                                          ? (isDark
                                                ? Colors.white70
                                                : Colors.black87)
                                          : (isDark
                                                ? Colors.grey[600]
                                                : Colors.grey[600])),
                              ),
                            ),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 16,
                                vertical: 6,
                              ),
                              decoration: BoxDecoration(
                                color: isSelected
                                    ? Colors.white.withOpacity(0.3)
                                    : (isAvailable
                                          ? primaryBlue
                                          : Colors.grey[400]),
                                borderRadius: BorderRadius.circular(20),
                              ),
                              child: Text(
                                isSelected 
                                    ? (isArabic ? 'مختار' : 'Selected') 
                                    : (isArabic ? 'اختر' : 'Choose'),
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 13,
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
                  padding: const EdgeInsets.all(20),
                  child: SizedBox(
                    width: double.infinity,
                    height: 55,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: selectedDayIndex != null
                            ? const Color(0xFF0D1B2E)
                            : (isDark
                                  ? Colors.grey[800]
                                  : Colors.grey.shade400),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(15),
                        ),
                      ),
                      onPressed: selectedDayIndex != null
                          ? () => Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => const BookingFormScreen(),
                              ),
                            )
                          : null,
                      child: Text(
                        isArabic ? 'حجز' : 'Booking',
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
        );
      },
    );
  }

  Widget _buildInfoRow(
    IconData icon,
    String title,
    String value,
    bool isDark, {
    bool isLocation = false,
  }) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, color: const Color(0xFF4A7FA7), size: 22),
        const SizedBox(width: 10),
        Expanded(
          child: RichText(
            text: TextSpan(
              style: TextStyle(
                fontSize: 14,
                color: isDark ? Colors.white70 : Colors.black87,
              ),
              children: [
                TextSpan(text: title),
                if (!isLocation)
                  TextSpan(
                    text: value,
                    style: const TextStyle(
                      color: Color(0xFF4A7FA7),
                      fontWeight: FontWeight.bold,
                    ),
                  ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
