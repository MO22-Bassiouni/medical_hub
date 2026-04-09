import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import '../manager_dark/setings_cubit/setings_cubit.dart';
import '../manager_dark/setings_states/seting_states.dart';
import 'HomeSampling/MapsHomeSampling/mape_HomeSampling.dart';
import 'Labs/Labs_Choosethecity.dart';

class Laboratory extends StatelessWidget {
  const Laboratory({super.key});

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
        Color subTextColor = isDark ? Colors.white70 : Colors.grey;
        Color borderColor = isDark
            ? const Color(0xFF37474F)
            : const Color(0xFFB3CFE5);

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
            title: Text(
              isArabic ? 'المختبرات' : 'Laboratory',
              style: TextStyle(
                color: textColor,
                fontSize: 18,
                fontWeight: FontWeight.w600,
              ),
            ),
            centerTitle: false,
          ),
          body: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: Column(
              children: [
                const SizedBox(height: 54),

                buildOptionCard(
                  context,
                  isDark: isDark,
                  cardColor: cardColor,
                  textColor: textColor,
                  subTextColor: subTextColor,
                  borderColor: borderColor,
                  iconWidget: const Icon(
                    Icons.location_on,
                    color: Color(0xFF4A7FA7),
                    size: 50,
                  ),
                  title: isArabic ? 'المختبرات' : 'Labs',
                  subtitle: isArabic ? 'جمع العينات من المختبرات المتاحة' : 'sampling collection at labs marketplace',
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const Labs_Choosethecity(),
                      ),
                    );
                  },
                ),

                const SizedBox(height: 30),

                buildOptionCard(
                  context,
                  isDark: isDark,
                  cardColor: cardColor,
                  textColor: textColor,
                  subTextColor: subTextColor,
                  borderColor: borderColor,
                  iconWidget: SvgPicture.asset(
                    'assets/home_care/solar_home-bold.svg',
                    width: 50,
                    height: 50,
                    fit: BoxFit.contain,
                    colorFilter: const ColorFilter.mode(
                      Color(0xFF4A80AB),
                      BlendMode.srcIn,
                    ),
                  ),
                  title: isArabic ? 'سحب منزلي' : 'Home Sampling',
                  subtitle: isArabic ? 'جمع العينات من المنزل' : 'Sampling collection at home',
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const MapsHomeSampling(),
                      ),
                    );
                  },
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget buildOptionCard(
    BuildContext context, {
    required bool isDark,
    required Color cardColor,
    required Color textColor,
    required Color subTextColor,
    required Color borderColor,
    required Widget iconWidget,
    required String title,
    required String subtitle,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: Container(
        width: double.infinity,
        height: 100,
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: cardColor,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: borderColor, width: 1),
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
            Container(
              width: 48,
              height: 48,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12),
              ),
              child: iconWidget,
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    title,
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: textColor,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    subtitle,
                    style: TextStyle(fontSize: 12, color: subTextColor),
                  ),
                ],
              ),
            ),
            Icon(Icons.arrow_forward_ios, size: 24, color: subTextColor),
          ],
        ),
      ),
    );
  }
}
