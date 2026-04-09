import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../manager_dark/setings_cubit/setings_cubit.dart';
import '../../../manager_dark/setings_states/seting_states.dart';
import '../doctor_info_screen/doctor_info_screen.dart';

class doctors_screen extends StatefulWidget {
  final String specialtyName;
  const doctors_screen({super.key, required this.specialtyName});

  @override
  State<doctors_screen> createState() => _doctors_screenState();
}

class _doctors_screenState extends State<doctors_screen> {
  int? selectedIndex;

  final List<Map<String, String>> doctorsEn = [
    {
      'name': 'DR. Mohamed Ali',
      'title': 'Consultant Cardiologist',
      'rating': '4.8 (320 reviews)',
      'price': '350 EGP',
      'time1': 'Tomorrow 5:00 PM',
      'time2': 'Tomorrow 6:20 PM',
      'image': 'assets/Booking/DR_Mohamed Ali.png',
    },
    {
      'name': 'DR. Osama Ali',
      'title': 'Cardiology Specialist',
      'rating': '4.6 (260 reviews)',
      'price': '400 EGP',
      'time1': 'Thu 2:00-4:00 PM',
      'time2': 'Sat 11:30 AM',
      'image': 'assets/Booking/DR_Osama Ali.png',
    },
    {
      'name': 'DR. Emad',
      'title': 'Cardiology Specialist',
      'rating': '4.6 (260 reviews)',
      'price': '400 EGP',
      'time1': 'Thu 2:00-4:00 PM',
      'time2': 'Sat 11:30 AM',
      'image': 'assets/Booking/DR_Emad.png',
    },
    {
      'name': 'DR. Sarah Mohamed',
      'title': 'Consultant Cardiologist',
      'rating': '4.8 (320 reviews)',
      'price': '350 EGP',
      'time1': 'Tomorrow 5:00 PM',
      'time2': 'Tomorrow 6:20 PM',
      'image': 'assets/Booking/DR._SarahMohammed.png',
    },
  ];

  final List<Map<String, String>> doctorsAr = [
    {
      'name': 'د. محمد علي',
      'title': 'استشاري أمراض القلب',
      'rating': '4.8 (320 تقييم)',
      'price': '350 ج.م',
      'time1': 'غداً 5:00 م',
      'time2': 'غداً 6:20 م',
      'image': 'assets/Booking/DR_Mohamed Ali.png',
    },
    {
      'name': 'د. أسامة علي',
      'title': 'أخصائي أمراض القلب',
      'rating': '4.6 (260 تقييم)',
      'price': '400 ج.م',
      'time1': 'الخميس 2:00-4:00 م',
      'time2': 'السبت 11:30 ص',
      'image': 'assets/Booking/DR_Osama Ali.png',
    },
    {
      'name': 'د. عماد',
      'title': 'أخصائي أمراض القلب',
      'rating': '4.6 (260 تقييم)',
      'price': '400 ج.م',
      'time1': 'الخميس 2:00-4:00 م',
      'time2': 'السبت 11:30 ص',
      'image': 'assets/Booking/DR_Emad.png',
    },
    {
      'name': 'د. سارة محمد',
      'title': 'استشارية أمراض القلب',
      'rating': '4.8 (320 تقييم)',
      'price': '350 ج.م',
      'time1': 'غداً 5:00 م',
      'time2': 'غداً 6:20 م',
      'image': 'assets/Booking/DR._SarahMohammed.png',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<SetingsCubit, setingstates>(
      builder: (context, state) {
        final cubit = context.read<SetingsCubit>();
        bool isDark = cubit.isDark;
        bool isArabic = cubit.isArabic;

        // إعدادات الألوان
        Color bgColor = isDark ? const Color(0xFF121212) : Colors.white;
        Color textColor = isDark ? Colors.white : Colors.black;
        Color cardColor = isDark ? const Color(0xFF1E1E1E) : Colors.white;
        Color selectedColor = isDark
            ? const Color(0xFF1A237E).withOpacity(0.3)
            : const Color(0xFFE3F2FD);
        Color primaryBlue = const Color(0xFF4A7FA7);

        final doctors = isArabic ? doctorsAr : doctorsEn;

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
              widget.specialtyName,
              style: TextStyle(color: textColor, fontWeight: FontWeight.w500),
            ),
          ),
          body: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      isArabic ? 'الأطباء' : 'Doctors',
                      style: TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                        color: textColor,
                      ),
                    ),
                    RichText(
                      text: TextSpan(
                        style: const TextStyle(fontSize: 16),
                        children: [
                          TextSpan(
                            text: isArabic ? 'الأطباء المتاحون في ' : 'Available doctors in ',
                            style: TextStyle(
                              color: isDark ? Colors.white70 : Colors.black,
                            ),
                          ),
                          TextSpan(
                            text: widget.specialtyName,
                            style: TextStyle(
                              color: primaryBlue,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 10),
              Expanded(
                child: ListView.builder(
                  itemCount: doctors.length,
                  itemBuilder: (context, index) {
                    bool isSelected = selectedIndex == index;

                    return GestureDetector(
                      onTap: () {
                        setState(() {
                          selectedIndex = index;
                        });
                      },
                      child: Container(
                        margin: const EdgeInsets.symmetric(
                          horizontal: 20,
                          vertical: 10,
                        ),
                        padding: const EdgeInsets.all(15),
                        decoration: BoxDecoration(
                          color: isSelected ? selectedColor : cardColor,
                          borderRadius: BorderRadius.circular(15),
                          border: isSelected
                              ? Border.all(color: primaryBlue, width: 2)
                              : (isDark
                                    ? Border.all(color: Colors.white10)
                                    : null),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(
                                isDark ? 0.3 : 0.05,
                              ),
                              blurRadius: 10,
                              spreadRadius: 2,
                            ),
                          ],
                        ),
                        child: Column(
                          children: [
                            Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                CircleAvatar(
                                  radius: 30,
                                  backgroundColor: isDark
                                      ? Colors.grey[800]
                                      : Colors.grey[200],
                                  backgroundImage: AssetImage(
                                    doctors[index]['image']!,
                                  ),
                                ),
                                const SizedBox(width: 15),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        doctors[index]['name']!,
                                        style: TextStyle(
                                          fontWeight: FontWeight.bold,
                                          fontSize: 18,
                                          color: textColor,
                                        ),
                                      ),
                                      Text(
                                        doctors[index]['title']!,
                                        style: TextStyle(
                                          color: isDark
                                              ? Colors.grey[400]
                                              : Colors.grey,
                                        ),
                                      ),
                                      const SizedBox(height: 5),
                                      Row(
                                        children: [
                                          Icon(
                                            Icons.star,
                                            color: primaryBlue,
                                            size: 16,
                                          ),
                                          const SizedBox(width: 4),
                                          Text(
                                            doctors[index]['rating']!,
                                            style: TextStyle(
                                              color: isDark
                                                  ? Colors.white70
                                                  : Colors.black87,
                                            ),
                                          ),
                                          const Spacer(),
                                          Text(
                                            isArabic ? 'كشف العيادة: ' : 'Clinic Visit: ',
                                            style: TextStyle(
                                              fontSize: 12,
                                              color: isDark
                                                  ? Colors.white60
                                                  : Colors.black54,
                                            ),
                                          ),
                                          Text(
                                            doctors[index]['price']!,
                                            style: TextStyle(
                                              color: primaryBlue,
                                              fontWeight: FontWeight.bold,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 10),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      doctors[index]['time1']!,
                                      style: TextStyle(
                                        fontSize: 12,
                                        color: isDark
                                            ? Colors.white54
                                            : Colors.black87,
                                      ),
                                    ),
                                    Text(
                                      doctors[index]['time2']!,
                                      style: TextStyle(
                                        fontSize: 12,
                                        color: isDark
                                            ? Colors.white54
                                            : Colors.black87,
                                      ),
                                    ),
                                  ],
                                ),
                                if (isSelected)
                                  Icon(Icons.check_circle, color: primaryBlue),
                              ],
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
                        backgroundColor: selectedIndex != null
                            ? const Color(0xFF0D1B2E)
                            : (isDark
                                  ? Colors.grey[800]
                                  : Colors.grey.shade400),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(15),
                        ),
                      ),
                      onPressed: selectedIndex != null
                          ? () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => doctor_info_screen(
                                    doctorData: doctors[selectedIndex!],
                                  ),
                                ),
                              );
                            }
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
}
