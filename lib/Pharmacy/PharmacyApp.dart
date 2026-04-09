import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../manager_dark/setings_cubit/setings_cubit.dart';
import '../../../manager_dark/setings_states/seting_states.dart';
import 'InfectionControlScreen.dart';

class PharmacyApp extends StatelessWidget {
  final String address;
  final String hospitalName;

  const PharmacyApp({
    super.key,
    required this.address,
    required this.hospitalName,
  });

  @override
  Widget build(BuildContext context) {
    return const PharmacyScreen();
  }
}

class PharmacyScreen extends StatelessWidget {
  const PharmacyScreen({super.key});

  final List<Map<String, String>> categoriesEn = const [
    {
      'title': 'Infection control',
      'image': 'assets/logo/Infection control.png',
    },
    {
      'title': 'Medicine without\na prescription',
      'image': 'assets/logo/Medicine without a prescription.png',
    },
    {
      'title': 'Descriptive\nmedications',
      'image': 'assets/logo/Descriptive medications.png',
    },
    {
      'title': 'Caring for the\nmother and child',
      'image': 'assets/logo/Caring for the mother and child.png',
    },
    {'title': "Women's care", 'image': 'assets/logo/Women care.png'},
    {'title': "Men's care", 'image': 'assets/logo/Men care.png'},
    {'title': 'Elderly care', 'image': 'assets/logo/Elderly care png.png'},
    {'title': 'Medical supplies', 'image': 'assets/logo/Medical supplies.png'},
    {
      'title': 'Face and body\ncare',
      'image': 'assets/logo/Face and body care.png',
    },
  ];

  final List<Map<String, String>> categoriesAr = const [
    {
      'title': 'مكافحة العدوى',
      'image': 'assets/logo/Infection control.png',
    },
    {
      'title': 'أدوية بدون\nروشتة',
      'image': 'assets/logo/Medicine without a prescription.png',
    },
    {
      'title': 'أدوية\nوصفية',
      'image': 'assets/logo/Descriptive medications.png',
    },
    {
      'title': 'رعاية\nالأم والطفل',
      'image': 'assets/logo/Caring for the mother and child.png',
    },
    {'title': "رعاية المرأة", 'image': 'assets/logo/Women care.png'},
    {'title': "رعاية الرجل", 'image': 'assets/logo/Men care.png'},
    {'title': 'رعاية المسنين', 'image': 'assets/logo/Elderly care png.png'},
    {'title': 'مستلزمات طبية', 'image': 'assets/logo/Medical supplies.png'},
    {
      'title': 'رعاية الوجه\nوالجسم',
      'image': 'assets/logo/Face and body care.png',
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
        Color subTextColor = const Color(0xFF5D8AA8);
        Color prescriptionCardColor = isDark
            ? const Color(0xFF1B3A5F)
            : const Color(0xFFBDD4E7);
        Color dividerColor = isDark ? Colors.white12 : Colors.grey.shade300;

        final categories = isArabic ? categoriesAr : categoriesEn;

        return Scaffold(
          backgroundColor: bgColor,
          appBar: AppBar(
            backgroundColor: bgColor,
            elevation: 0,
            leading: IconButton(
              icon: Icon(Icons.arrow_back, color: textColor),
              onPressed: () {
                Navigator.pop(context);
              },
            ),
          ),
          body: SingleChildScrollView(
            child: Column(
              children: [
                Text(
                  isArabic ? 'التوصيل إلى' : 'Delivery to',
                  style: TextStyle(color: subTextColor),
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.location_on_outlined,
                      color: subTextColor,
                      size: 20,
                    ),
                    Text(
                      isArabic ? ' القاهرة، الشروق' : ' Cairo , El-Shorouk',
                      style: TextStyle(
                        fontWeight: FontWeight.w500,
                        color: textColor,
                      ),
                    ),
                  ],
                ),
                Divider(height: 30, color: dividerColor),

                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Container(
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: prescriptionCardColor,
                      borderRadius: BorderRadius.circular(13),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          isArabic ? 'أضف صورة الروشتة' : 'Add the prescription image',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            color: isDark ? Colors.white : subTextColor,
                          ),
                        ),
                        Icon(
                          Icons.camera_alt_outlined,
                          color: isDark ? Colors.white : subTextColor,
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 60),
                GridView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  itemCount: categories.length,
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 3,
                    crossAxisSpacing: 10,
                    mainAxisSpacing: 30,
                    childAspectRatio: 0.75,
                  ),
                  itemBuilder: (context, index) {
                    return InkWell(
                      onTap: () {
                        if (index == 0) {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) =>
                                  const InfectionControlScreen(),
                            ),
                          );
                        }
                      },
                      child: Column(
                        children: [
                          Expanded(
                            child: Container(
                              width: double.infinity,
                              decoration: BoxDecoration(
                                color: isDark
                                    ? const Color(0xFF1E1E1E)
                                    : Colors.transparent,
                                border: Border.all(
                                  color: isDark
                                      ? Colors.white12
                                      : const Color(0xFF1A3D63),
                                  width: 0.1,
                                ),
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: ClipRRect(
                                borderRadius: BorderRadius.circular(8),
                                child: Image.asset(
                                  categories[index]['image']!,
                                  fit: BoxFit.cover,
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(height: 8),
                          SizedBox(
                            height: 35,
                            child: Text(
                              categories[index]['title']!,
                              textAlign: TextAlign.center,
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                fontSize: 11,
                                fontWeight: FontWeight.w500,
                                color: isDark ? Colors.white70 : subTextColor,
                              ),
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                ),
                const SizedBox(height: 20),
              ],
            ),
          ),
        );
      },
    );
  }
}
