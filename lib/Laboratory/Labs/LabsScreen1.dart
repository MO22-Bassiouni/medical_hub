import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../manager_dark/setings_cubit/setings_cubit.dart';
import '../../../manager_dark/setings_states/seting_states.dart';
import 'AvailableTestsScreen1.dart';

class LabsScreen1 extends StatelessWidget {
  LabsScreen1({
    super.key,
    required String hospitalName,
    required String address,
    required String areaName,
    required specialtyName,
  });

  final List<Map<String, String>> labsEn = const [
    {'name': 'Al Borg Labs', 'image': 'assets/Factories/AlBorgLabs.png'},
    {'name': 'Al Mokhtaber', 'image': 'assets/Factories/Al Mokhtaber.png'},
    {'name': 'Al Shams', 'image': 'assets/Factories/Al Shams.png'},
    {'name': 'Fast Care', 'image': 'assets/Factories/Fast Care.png'},
    {'name': 'Cairo Lab', 'image': 'assets/Factories/CairoLab.png'},
    {'name': 'Royal Lab', 'image': 'assets/Factories/RoyalLab.png'},
    {'name': 'Hassab Labs', 'image': 'assets/Factories/HassabLabs.png'},
    {'name': 'Ansary Labs', 'image': 'assets/Factories/AnsaryLabs.png'},
    {'name': 'El-Shoroyk Lab', 'image': 'assets/Factories/El-ShoroykLab.png'},
  ];

  final List<Map<String, String>> labsAr = const [
    {'name': 'معامل البرج', 'image': 'assets/Factories/AlBorgLabs.png'},
    {'name': 'المختبر', 'image': 'assets/Factories/Al Mokhtaber.png'},
    {'name': 'الشمس', 'image': 'assets/Factories/Al Shams.png'},
    {'name': 'فاست كير', 'image': 'assets/Factories/Fast Care.png'},
    {'name': 'كايرو لاب', 'image': 'assets/Factories/CairoLab.png'},
    {'name': 'رويال لاب', 'image': 'assets/Factories/RoyalLab.png'},
    {'name': 'معامل حساب', 'image': 'assets/Factories/HassabLabs.png'},
    {'name': 'معامل الأنصاري', 'image': 'assets/Factories/AnsaryLabs.png'},
    {'name': 'معمل الشروق', 'image': 'assets/Factories/El-ShoroykLab.png'},
  ];

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<SetingsCubit, setingstates>(
      builder: (context, state) {
        final cubit = context.read<SetingsCubit>();
        bool isDark = cubit.isDark;
        bool isArabic = cubit.isArabic;

        Color bgColor = isDark ? const Color(0xFF121212) : Colors.white;
        Color gridCardColor = isDark ? const Color(0xFF1E1E1E) : Colors.white;
        Color textColor = isDark ? Colors.white : Colors.black;

        Color headerColor = isDark
            ? const Color(0xFF121212)
            : const Color(0xFF0D1B3E);

        final labs = isArabic ? labsAr : labsEn;

        return Scaffold(
          backgroundColor: bgColor,
          appBar: AppBar(
            backgroundColor: headerColor,
            elevation: 0,
            leading: IconButton(
              icon: const Icon(Icons.arrow_back, color: Colors.white),
              onPressed: () => Navigator.pop(context),
            ),
          ),
          body: Column(
            children: [
              Container(
                padding: const EdgeInsets.only(bottom: 20),
                width: double.infinity,
                color: headerColor,
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const SizedBox(width: 10),
                        Column(
                          children: [
                            Text(
                              isArabic ? 'البحث في' : 'Searching in',
                              style: const TextStyle(
                                color: Color(0xFF7BA6C9),
                                fontSize: 14,
                                fontWeight: FontWeight.w400,
                              ),
                            ),
                            Row(
                              children: [
                                Text(
                                  isArabic ? 'القاهرة، الشروق' : 'Cairo , El-Shorouk',
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontWeight: FontWeight.bold,
                                    fontSize: 16,
                                  ),
                                ),
                                const Icon(
                                  Icons.keyboard_arrow_down,
                                  color: Colors.white,
                                ),
                              ],
                            ),
                          ],
                        ),
                      ],
                    ),
                    const SizedBox(height: 25),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      child: Container(
                        padding: const EdgeInsets.symmetric(vertical: 12),
                        decoration: BoxDecoration(
                          color: isDark
                              ? const Color(0xFF1E1E1E)
                              : const Color(0xFFCDE2F3),
                          borderRadius: BorderRadius.circular(10),
                          border: isDark
                              ? Border.all(color: Colors.white10)
                              : null,
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              Icons.money_off_csred_outlined,
                              color: isDark
                                  ? Colors.white70
                                  : const Color(0xFF0D1B3E),
                            ),
                            const SizedBox(width: 10),
                            Text(
                              isArabic ? 'خصومات تصل إلى 70%' : 'Discounts up to 70%',
                              style: TextStyle(
                                color: isDark ? Colors.white : Colors.black,
                                fontWeight: FontWeight.bold,
                                fontSize: 15,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              Expanded(
                child: GridView.builder(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 15,
                    vertical: 30,
                  ),
                  itemCount: labs.length,
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 3,
                    crossAxisSpacing: 15,
                    mainAxisSpacing: 25,
                    childAspectRatio: 0.75,
                  ),
                  itemBuilder: (context, index) {
                    return GestureDetector(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => AvailableTestsScreen1(
                              labName: labs[index]['name']!,
                              labImage: labs[index]['image']!,
                            ),
                          ),
                        );
                      },
                      child: Column(
                        children: [
                          Expanded(
                            child: Container(
                              decoration: BoxDecoration(
                                color: gridCardColor,
                                borderRadius: BorderRadius.circular(8),
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.black.withOpacity(
                                      isDark ? 0.5 : 0.1,
                                    ),
                                    blurRadius: 4,
                                    offset: const Offset(0, 2),
                                  ),
                                ],
                              ),
                              child: ClipRRect(
                                borderRadius: BorderRadius.circular(8),
                                child: Image.asset(
                                  labs[index]['image']!,
                                  fit: BoxFit.contain,
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            labs[index]['name']!,
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontSize: 11,
                              fontWeight: FontWeight.bold,
                              color: textColor,
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
