import 'package:flutter/material.dart';
// تأكد من استيراد ملف الألوان الخاص بك بشكل صحيح
import 'package:mwdical_hub/app_colors/app_colors.dart';

class HomeItemWidget extends StatelessWidget {
  final String title;
  final String imagePath;
  final Widget destination;
  final Color textColor; // 1. تعريف المتغير هنا

  const HomeItemWidget({
    super.key,
    required this.title,
    required this.imagePath,
    required this.destination,
    required this.textColor, // 2. استلام المتغير في الـ constructor
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => destination),
        );
      },
      child: Container(
        width: 105,
        height: 105,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(15),
          // 3. استخدام النظام الجديد للألوان (تمرير الـ context)
          color: appcolors.boxicons(context),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(
              imagePath,
              width: 40,
              height: 40,
              color: textColor, // <<< السطر ده اللي أضفته عشان يلون الأيقونة للأبيض
            ),
            const SizedBox(height: 10),
            Text(
              title,
              style: TextStyle( // 4. إزالة const لأن اللون متغير
                fontWeight: FontWeight.w700,
                fontSize: 12,
                color: textColor, // 5. تطبيق اللون الممرر من شاشة الـ Home
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}