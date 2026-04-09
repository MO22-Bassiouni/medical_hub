import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../manager_dark/setings_cubit/setings_cubit.dart';
import '../manager_dark/setings_states/seting_states.dart';
import 'Cardiology.dart';

class BritishHospitalElhorouk extends StatefulWidget {
  final String hospitalName;
  const BritishHospitalElhorouk({super.key, required this.hospitalName});

  @override
  State<BritishHospitalElhorouk> createState() =>
      _BritishHospitalElhoroukState();
}

class _BritishHospitalElhoroukState extends State<BritishHospitalElhorouk> {
  int? selectedClinic;

  final List<Map<String, dynamic>> clinicsEn = [
    {
      'title': 'Cardiology Clinic',
      'desc': 'Heart & blood vessels',
      'icon': Icons.favorite,
    },
    {
      'title': 'Dermatology Clinic',
      'desc': 'Skin, hair & nails',
      'icon': Icons.face,
    },
    {
      'title': 'Pediatrics Clinic',
      'desc': "Children's Health",
      'icon': Icons.child_care,
    },
    {
      'title': 'Gynecology & Obstetrics Clinic',
      'desc': "Women's & pregnancy",
      'icon': Icons.pregnant_woman,
    },
    {'title': 'ENT', 'desc': 'Ear, nose & throat', 'icon': Icons.hearing},
    {
      'title': 'Dentistry',
      'desc': 'Teeth & oral care',
      'icon': Icons.medical_services,
    },
    {
      'title': 'Orthopedics',
      'desc': 'Bones & Joints',
      'icon': Icons.accessibility,
    },
    {
      'title': 'Ophthalmology',
      'desc': 'Eye Care',
      'icon': Icons.remove_red_eye,
    },
  ];

  final List<Map<String, dynamic>> clinicsAr = [
    {
      'title': 'عيادة القلب',
      'desc': 'القلب والأوعية الدموية',
      'icon': Icons.favorite,
    },
    {
      'title': 'عيادة الجلدية',
      'desc': 'الجلد والشعر والأظافر',
      'icon': Icons.face,
    },
    {
      'title': 'عيادة الأطفال',
      'desc': "صحة الأطفال",
      'icon': Icons.child_care,
    },
    {
      'title': 'عيادة النساء والتوليد',
      'desc': "النساء والحمل",
      'icon': Icons.pregnant_woman,
    },
    {'title': 'أنف وأذن وحنجرة', 'desc': 'الأذن والأنف والحنجرة', 'icon': Icons.hearing},
    {
      'title': 'طب الأسنان',
      'desc': 'الأسنان ورعاية الفم',
      'icon': Icons.medical_services,
    },
    {
      'title': 'العظام',
      'desc': 'العظام والمفاصل',
      'icon': Icons.accessibility,
    },
    {
      'title': 'الرمد',
      'desc': 'رعاية العيون',
      'icon': Icons.remove_red_eye,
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

        final clinics = isArabic ? clinicsAr : clinicsEn;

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
              widget.hospitalName,
              style: TextStyle(
                color: textColor,
                fontSize: 20,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
          body: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 10,
                ),
                child: Column(
                  crossAxisAlignment: isArabic ? CrossAxisAlignment.start : CrossAxisAlignment.start,
                  children: [
                    Text(
                      isArabic ? 'العيادات' : 'Clinics',
                      style: const TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      isArabic ? 'اختر التخصص الذي تحتاجه' : 'Choose the specially you need',
                      style: TextStyle(color: textColor),
                    ),
                  ],
                ),
              ),
              Expanded(
                child: ListView.builder(
                  itemCount: clinics.length,
                  itemBuilder: (context, index) {
                    final isSelected = selectedClinic == index;

                    return GestureDetector(
                      onTap: () {
                        setState(() {
                          selectedClinic = index;
                        });
                      },
                      child: Container(
                        margin: const EdgeInsets.symmetric(
                          horizontal: 20,
                          vertical: 8,
                        ),
                        padding: const EdgeInsets.all(15),
                        decoration: BoxDecoration(
                          color: isSelected
                              ? const Color(0xFF4A789C)
                              : const Color(0xFFB9D1E6),
                          borderRadius: BorderRadius.circular(15),
                        ),
                        child: Row(
                          children: [
                            Icon(
                              clinics[index]['icon'],
                              size: 40,
                              color: isSelected
                                  ? Colors.white
                                  : const Color(0xFF4A789C),
                            ),
                            const SizedBox(width: 20),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    clinics[index]['title'],
                                    style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                      fontSize: 16,
                                      color: isSelected
                                          ? Colors.white
                                          : Colors.black,
                                    ),
                                  ),
                                  Text(
                                    clinics[index]['desc'],
                                    style: TextStyle(
                                      color: isSelected
                                          ? Colors.white70
                                          : Colors.black54,
                                    ),
                                  ),
                                ],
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
                  padding: const EdgeInsets.all(20.0),
                  child: SizedBox(
                    width: double.infinity,
                    height: 55,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: selectedClinic != null
                            ? const Color(0xFF0D1B2E)
                            : Colors.grey,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(15),
                        ),
                      ),
                      onPressed: selectedClinic == null
                          ? null
                          : () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => Cardiology(
                                    specialtyName:
                                        clinics[selectedClinic!]['title'],
                                  ),
                                ),
                              );
                            },
                      child: Text(
                        isArabic ? 'التالي' : 'Next',
                        style: const TextStyle(color: Colors.white, fontSize: 20),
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
