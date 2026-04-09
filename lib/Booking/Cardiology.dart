import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mwdical_hub/app_colors/app_colors.dart';
import '../manager_dark/setings_cubit/setings_cubit.dart';
import '../manager_dark/setings_states/seting_states.dart';
import 'Doctors_information.dart';

class Cardiology extends StatefulWidget {
  final String specialtyName;
  const Cardiology({super.key, required this.specialtyName});

  @override
  State<Cardiology> createState() => _CardiologyState();
}

class _CardiologyState extends State<Cardiology> {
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

          Color bgColor = isDark ? const Color(0xFF121212) : Colors.white;
          Color textColor = isDark ? Colors.white : Colors.black;
          Color iconColor = isDark ? Colors.white : Colors.black;
          
          final doctors = isArabic ? doctorsAr : doctorsEn;

          return Scaffold(
            backgroundColor: bgColor,
            appBar: AppBar(
              backgroundColor: bgColor,
              elevation: 0,
              leading: IconButton(
                icon:  Icon(Icons.arrow_back, color: iconColor,),
                onPressed: () => Navigator.pop(context),
              ),
              title:  Text(
                isArabic ? "أمراض القلب" : "Cardiology",
                style: TextStyle(
                  color: textColor,
                  fontWeight: FontWeight.w500,
                ),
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
                        style: const TextStyle(
                            fontSize: 28, fontWeight: FontWeight.bold),
                      ),
                      RichText(
                        text:  TextSpan(
                          style: const TextStyle(fontSize: 16),
                          children: [
                            TextSpan(
                              text: isArabic ? 'الأطباء المتاحون في ' : 'Available doctors in ',
                              style: TextStyle(color: textColor),
                            ),
                            TextSpan(
                              text: isArabic ? "قسم القلب" : "Cardiology",
                              style: const TextStyle(
                                color: Color(0xFF4A7FA7),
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
                            color: isSelected ? const Color(0xFFE3F2FD) : appcolors.boxicons(context),
                            borderRadius: BorderRadius.circular(15),
                            border: isSelected
                                ? Border.all(
                                color: const Color(0xFF4A789C), width: 2)
                                : null,
                            boxShadow: [
                              BoxShadow(
                                color: Colors.grey.withOpacity(0.15),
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
                                    backgroundColor: Colors.grey[200],
                                    backgroundImage: AssetImage(
                                        doctors[index]['image']!),
                                  ),
                                  const SizedBox(width: 15),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment
                                          .start,
                                      children: [
                                        Text(
                                          doctors[index]['name']!,
                                          style: TextStyle(
                                            fontWeight: FontWeight.bold,
                                            fontSize: 18,
                                            color: isSelected ? Colors.black : textColor,
                                          ),
                                        ),
                                        Text(
                                          doctors[index]['title']!,
                                          style: const TextStyle(
                                              color: Colors.grey),
                                        ),
                                        const SizedBox(height: 5),
                                        Row(
                                          children: [
                                            const Icon(
                                              Icons.star,
                                              color: Color(0xFF4A789C),
                                              size: 16,
                                            ),
                                            const SizedBox(width: 4),
                                            Text(
                                              doctors[index]['rating']!,
                                              style: TextStyle(color: isSelected ? Colors.black : textColor),
                                            ),
                                            const Spacer(),
                                            Text(
                                              isArabic ? 'كشف العيادة: ' : 'Clinic Visit: ',
                                              style: TextStyle(color: isSelected ? Colors.black : textColor),
                                            ),
                                            Text(
                                              doctors[index]['price']!,
                                              style: const TextStyle(
                                                color: Color(0xFF4A789C),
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
                                mainAxisAlignment: MainAxisAlignment
                                    .spaceBetween,
                                children: [
                                  Column(
                                    crossAxisAlignment: CrossAxisAlignment
                                        .start,
                                    children: [
                                      Text(
                                        doctors[index]['time1']!,
                                        style: TextStyle(fontSize: 12, color: isSelected ? Colors.black : textColor),
                                      ),
                                      Text(
                                        doctors[index]['time2']!,
                                        style: TextStyle(fontSize: 12, color: isSelected ? Colors.black : textColor),
                                      ),
                                    ],
                                  ),
                                  if (isSelected)
                                    const Icon(
                                      Icons.check_circle,
                                      color: Color(0xFF4A789C),
                                    ),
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
                              : Colors.grey.shade400,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(15),
                          ),
                        ),
                        onPressed: selectedIndex != null
                            ? () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) =>
                                  Doctorsinformation(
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
        }
    );
  }
}
