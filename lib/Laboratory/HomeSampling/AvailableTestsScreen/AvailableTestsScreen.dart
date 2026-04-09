import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../manager_dark/setings_cubit/setings_cubit.dart';
import '../../../manager_dark/setings_states/seting_states.dart';
import '../MyApp extends/MyApp extends.dart';

class AvailableTestsScreen extends StatelessWidget {
  final String labName;
  final String labImage;

  const AvailableTestsScreen({
    super.key,
    required this.labName,
    required this.labImage,
  });

  final List<String> testsEn = const [
    "Complete Blood Count (CBC)",
    "Blood Glucose Test",
    "Liver Function Tests (LFTs)",
    "Kidney Function Tests (KFTs)",
    "Lipid Profile",
    "Electrolytes Test",
    "Coagulation Profile (PT, PTT, INR)",
    "CRP (C-Reactive Protein)",
    "ESR (Erythrocyte Sedimentation Rate)",
    "ANA Test",
    "Cholesterol Test",
    "Glucose Test",
  ];

  final List<String> testsAr = const [
    "صورة دم كاملة (CBC)",
    "تحليل سكر الدم",
    "وظائف كبد (LFTs)",
    "وظائف كلى (KFTs)",
    "تحليل دهون كامل",
    "تحليل معادن الدم",
    "تحليل سيولة الدم (PT, PTT, INR)",
    "تحليل البروتين التفاعلي (CRP)",
    "سرعة الترسيب (ESR)",
    "تحليل الأجسام المضادة (ANA)",
    "تحليل الكوليسترول",
    "تحليل الجلوكوز",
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
        Color subTextColor = isDark ? Colors.white70 : Colors.black87;
        Color dividerColor = isDark ? Colors.white10 : Colors.blue.withOpacity(0.1);

        final tests = isArabic ? testsAr : testsEn;

        return Scaffold(
          backgroundColor: bgColor,
          appBar: AppBar(
            backgroundColor: bgColor,
            elevation: 0,
            leading: IconButton(
              icon: Icon(Icons.arrow_back, color: textColor),
              onPressed: () => Navigator.pop(context),
            ),
          ),
          body: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Column(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: isDark ? const Color(0xFF1E1E1E) : Colors.transparent,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(10),
                        child: Image.asset(
                          labImage,
                          height: 100,
                          width: 100,
                          fit: BoxFit.contain,
                          errorBuilder: (c, e, s) =>
                              Icon(Icons.business, size: 50, color: textColor),
                        ),
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      labName,
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 14,
                        color: textColor,
                      ),
                    ),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
                child: Text(
                  isArabic ? 'التحاليل المتاحة' : 'Available tests',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: textColor,
                  ),
                ),
              ),
              Expanded(
                child: ListView.separated(
                  itemCount: tests.length,
                  separatorBuilder: (context, index) =>
                      Divider(color: dividerColor, height: 1),
                  itemBuilder: (context, index) {
                    return ListTile(
                      contentPadding: const EdgeInsets.symmetric(horizontal: 20),
                      leading: Icon(
                        Icons.error_outline,
                        color: isDark ? const Color(0xFF7BA6C9) : const Color(0xFF0D1B3E),
                        size: 22,
                      ),
                      title: Text(
                        tests[index],
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                          color: subTextColor,
                        ),
                      ),
                      trailing: Stack(
                        alignment: Alignment.center,
                        children: [
                          Icon(
                            Icons.shield,
                            color: isDark ? const Color(0xFF4A7FA7) : Colors.blue.shade600,
                            size: 28,
                          ),
                          const Icon(Icons.add, color: Colors.white, size: 18),
                        ],
                      ),
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const TestDetailsScreen(),
                          ),
                        );
                      },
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
