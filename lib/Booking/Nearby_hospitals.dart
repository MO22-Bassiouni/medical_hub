import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart' show BlocBuilder, ReadContext;
import '../manager_dark/setings_cubit/setings_cubit.dart';
import '../manager_dark/setings_states/seting_states.dart';
import 'The British Hospital – El Shorouk.dart';

class NearbyHospitals extends StatefulWidget {
  final String areaName;

  const NearbyHospitals({
    super.key,
    required this.areaName,
    required specialtyName,
  });

  @override
  State<NearbyHospitals> createState() => _NearbyHospitalsState();
}

class _NearbyHospitalsState extends State<NearbyHospitals> {
  final List<Map<String, String>> hospitalsEn = [
    {'name': 'El Shorouk Specialized Hospital', 'rating': '4.5 (250 reviews)'},
    {
      'name': 'The British Hospital – El Shorouk',
      'rating': '4.3 (210 reviews)',
    },
    {'name': 'The Swiss Hospital – El Shorouk', 'rating': '4.5 (250 reviews)'},
    {'name': 'Noor El Shorouk Hospital', 'rating': '4.5 (250 reviews)'},
    {'name': 'General Hospital – Elshorouk', 'rating': '4.5 (250 reviews)'},
  ];

  final List<Map<String, String>> hospitalsAr = [
    {'name': 'مستشفى الشروق التخصصي', 'rating': '4.5 (250 تقييم)'},
    {
      'name': 'المستشفى البريطاني – الشروق',
      'rating': '4.3 (210 تقييم)',
    },
    {'name': 'المستشفى السويسري – الشروق', 'rating': '4.5 (250 تقييم)'},
    {'name': 'مستشفى نور الشروق', 'rating': '4.5 (250 تقييم)'},
    {'name': 'المستشفى العام – الشروق', 'rating': '4.5 (250 تقييم)'},
  ];

  String? selectedHospital;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final isArabic = context.read<SetingsCubit>().isArabic;
      setState(() {
        selectedHospital = isArabic ? hospitalsAr[0]['name'] : hospitalsEn[0]['name'];
      });
    });
  }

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

        final hospitals = isArabic ? hospitalsAr : hospitalsEn;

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
              isArabic ? 'المستشفيات القريبة' : 'Nearby hospitals',
              style: TextStyle(
                color: textColor,
                fontSize: 24,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
          body: Column(
            children: [
              const SizedBox(height: 10),
              Align(
                alignment: isArabic ? Alignment.centerRight : Alignment.centerLeft,
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Text(
                    isArabic ? 'اختر المستشفى الذي تحتاجه' : 'Choose the hospital you need',
                    style: TextStyle(color: textColor, fontSize: 14),
                  ),
                ),
              ),
              const SizedBox(height: 10),
              Expanded(
                child: ListView.builder(
                  itemCount: hospitals.length,
                  itemBuilder: (context, index) {
                    final hospital = hospitals[index];
                    final isSelected = hospital['name'] == selectedHospital;

                    return GestureDetector(
                      onTap: () {
                        setState(() {
                          selectedHospital = hospital['name'];
                        });
                      },
                      child: Container(
                        margin: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 8,
                        ),
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: isSelected
                              ? const Color(0xFF4A789C)
                              : const Color(0xFFB9D1E6),
                          borderRadius: BorderRadius.circular(15),
                          border: Border.all(
                            color: const Color(0xFF0D1B2E),
                            width: 1,
                          ),
                        ),
                        child: ListTile(
                          leading: Image.asset(
                            "assets/icon_natfigan/58a48187-23f0-4270-a77c-2f707f73eac3 1.png",
                            color: isSelected
                                ? Colors.white
                                : const Color(0xFF4A789C),
                          ),
                          title: Text(
                            hospital['name']!,
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              color: isSelected ? Colors.white : Colors.black,
                            ),
                          ),
                          subtitle: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                isArabic
                                    ? 'على بعد 1.2 كم\nمفتوح الآن + طوارئ 24/7'
                                    : '1.2km away\nOpen now + 24/7 Emergency',
                                style: TextStyle(
                                  color: isSelected
                                      ? Colors.white70
                                      : Colors.black87,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Row(
                                children: [
                                  Icon(
                                    Icons.star,
                                    color: isSelected
                                        ? Colors.white
                                        : const Color(0xFF1A3D63),
                                    size: 16,
                                  ),
                                  const SizedBox(width: 4),
                                  Text(
                                    hospital['rating']!,
                                    style: TextStyle(
                                      color: isSelected
                                          ? Colors.white
                                          : Colors.black,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),
              SafeArea(
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: SizedBox(
                    width: double.infinity,
                    height: 55,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF0D1B2E),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(20),
                        ),
                      ),
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => BritishHospitalElhorouk(
                              hospitalName: selectedHospital ?? (isArabic ? hospitalsAr[0]['name']! : hospitalsEn[0]['name']!),
                            ),
                          ),
                        );
                      },
                      child: Text(
                        isArabic ? 'التالي' : 'Next',
                        style: const TextStyle(color: Colors.white, fontSize: 18),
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