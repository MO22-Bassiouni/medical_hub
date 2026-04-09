import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../manager_dark/setings_cubit/setings_cubit.dart';
import '../../../manager_dark/setings_states/seting_states.dart';
import 'Labs_Cairo.dart';

class Labs_Choosethecity extends StatefulWidget {
  const Labs_Choosethecity({super.key});

  @override
  State<Labs_Choosethecity> createState() => _CitySelectionScreenState();
}

class _CitySelectionScreenState extends State<Labs_Choosethecity> {
  final List<String> citiesEn = const [
    'Cairo',
    'Giza',
    'Alexandria',
    'Port Said',
    'Suez',
    'Sinai',
    'Beni Suef',
    'Assiut',
    'Luxor',
    'Aswan',
  ];

  final List<String> citiesAr = const [
    'القاهرة',
    'الجيزة',
    'الإسكندرية',
    'بورسعيد',
    'السويس',
    'سيناء',
    'بني سويف',
    'أسيوط',
    'الأقصر',
    'أسوان',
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
        Color dividerColor = isDark ? Colors.white12 : Colors.grey.shade300;
        Color iconColor = isDark ? Colors.white54 : Colors.black;

        final cities = isArabic ? citiesAr : citiesEn;

        return Scaffold(
          backgroundColor: bgColor,
          appBar: AppBar(
            backgroundColor: bgColor,
            elevation: 0,
            automaticallyImplyLeading: false,
            leading: IconButton(
              icon: Icon(Icons.arrow_back, color: textColor),
              onPressed: () {
                Navigator.popUntil(context, (route) => route.isFirst);
              },
            ),
            title: Text(
              isArabic ? 'اختر المدينة' : 'Choose the city',
              style: TextStyle(
                color: textColor,
                fontSize: 24,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
          body: ListView.separated(
            itemCount: cities.length,
            separatorBuilder: (context, index) =>
                Divider(height: 23, color: dividerColor),
            itemBuilder: (context, index) {
              return ListTile(
                title: Text(
                  cities[index],
                  style: TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.w500,
                    color: textColor,
                  ),
                ),
                trailing: Icon(
                  Icons.arrow_forward_ios,
                  size: 16,
                  color: iconColor,
                ),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => Labs_Cairo(cityName: cities[index]),
                    ),
                  );
                },
              );
            },
          ),
        );
      },
    );
  }
}
