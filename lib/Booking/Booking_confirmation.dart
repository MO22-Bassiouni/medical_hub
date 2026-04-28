import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../app_colors/app_colors.dart';
import '../home_escren/home_escren.dart';
import '../manager_dark/setings_cubit/setings_cubit.dart';
import '../manager_dark/setings_states/seting_states.dart';

class BookingConfirmation extends StatefulWidget {
  const BookingConfirmation({super.key});

  @override
  State<BookingConfirmation> createState() => _BookingConfirmationState();
}

class _BookingConfirmationState extends State<BookingConfirmation> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController nameController = TextEditingController();
  final TextEditingController phoneController = TextEditingController();
  final TextEditingController medicalController = TextEditingController();

  bool showSuccess = false;

  void confirmBooking() {
    if (_formKey.currentState!.validate()) {
      setState(() {
        showSuccess = true;
      });

      Timer(const Duration(seconds: 3), () {
        if (mounted) {
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (context) => const home_escren()),
          );
        }
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<SetingsCubit, setingstates>(
      builder: (context, state) {
        final cubit = context.read<SetingsCubit>();
        bool isDark = cubit.isDark;
        bool isArabic = cubit.isArabic;

        Color bgColor = isDark ? const Color(0xFF121212) : Colors.white;
        Color cardColor = isDark ? const Color(0xFF1E1E1E) : Colors.white;
        Color textColor = isDark ? Colors.white : Colors.black;
        Color subTextColor = isDark ? Colors.white70 : Colors.black87;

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
              isArabic ? "تأكيد الحجز" : "Booking confirmation",
              style: TextStyle(
                color: textColor,
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          body: Stack(
            alignment: Alignment.center,
            children: [
              SingleChildScrollView(
                child: Form(
                  key: _formKey,
                  child: Column(
                    children: [
                      const SizedBox(height: 40),
                      Container(
                        margin: const EdgeInsets.symmetric(horizontal: 20),
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: cardColor,
                          borderRadius: BorderRadius.circular(14),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(isDark ? 0.3 : 0.1),
                              blurRadius: 10,
                              offset: const Offset(0, 4),
                            ),
                          ],
                        ),
                        child: Row(
                          children: [
                            const CircleAvatar(
                              radius: 28,
                              backgroundImage: AssetImage(
                                "assets/Booking/DR_Mohamed Ali.png",
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    isArabic ? "د. محمد علي" : "DR. Mohamed Ali",
                                    style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                      fontSize: 15,
                                      color: textColor,
                                    ),
                                  ),
                                  const SizedBox(height: 3),
                                  Text(
                                    isArabic ? "أستاذ طب القلب والأوعية الدموية" : "Professor of Cardiovascular Medicine",
                                    style: TextStyle(
                                      fontWeight: FontWeight.w400,
                                      fontSize: 12,
                                      color: subTextColor,
                                    ),
                                  ),
                                  const SizedBox(height: 6),
                                  const Row(
                                    children: [
                                      Icon(Icons.star, color: Colors.amber, size: 16),
                                      Icon(Icons.star, color: Colors.amber, size: 16),
                                      Icon(Icons.star, color: Colors.amber, size: 16),
                                      Icon(Icons.star, color: Colors.amber, size: 16),
                                      Icon(Icons.star_half, color: Colors.amber, size: 16),
                                    ],
                                  ),
                                  const SizedBox(height: 3),
                                  Text(
                                    isArabic ? "التقييم العام من 260 زائر" : "Overall rating from 260 visitors",
                                    style: const TextStyle(
                                      fontSize: 11,
                                      color: Color(0xFF4A7FA7),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 51),
                      Container(
                        height: 65,
                        margin: const EdgeInsets.symmetric(horizontal: 20),
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                        decoration: BoxDecoration(
                          color: isDark
                              ? const Color(0xFF2C3E50)
                              : appcolors.boxicons(context),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              isArabic ? "تاريخ الزيارة" : "Date of visit",
                              style: TextStyle(
                                fontWeight: FontWeight.w600,
                                color: textColor,
                              ),
                            ),
                            Text(
                              isArabic ? "السبت، 29 نوفمبر، 2025" : "Sat, Nov 29, 2025",
                              style: TextStyle(
                                fontWeight: FontWeight.w600,
                                color: textColor,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 22),
                      Container(
                        margin: const EdgeInsets.symmetric(horizontal: 20),
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: cardColor,
                          borderRadius: BorderRadius.circular(14),
                          border: Border.all(color: appcolors.boxicons(context)),
                        ),
                        child: Column(
                          children: [
                            _buildConfirmationField(
                              hint: isArabic ? "الاسم الكامل" : "Full Name",
                              controller: nameController,
                              isDark: isDark,
                              textColor: textColor,
                              isArabic: isArabic,
                            ),
                            const SizedBox(height: 12),
                            _buildConfirmationField(
                              hint: isArabic ? "الهاتف" : "Phone",
                              controller: phoneController,
                              isDark: isDark,
                              textColor: textColor,
                              isArabic: isArabic,
                              keyboardType: TextInputType.phone,
                            ),
                            const SizedBox(height: 12),
                            _buildConfirmationField(
                              hint: isArabic ? "الرقم الطبي (إن وجد)" : "Medical number, if available",
                              controller: medicalController,
                              isDark: isDark,
                              textColor: textColor,
                              isArabic: isArabic,
                              isRequired: false,
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 20),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 20),
                        child: Row(
                          children: [
                            const Icon(
                              Icons.location_on_outlined,
                              size: 16,
                              color: Color(0xFF4A7FA7),
                            ),
                            const SizedBox(width: 5),
                            Expanded(
                              child: Text(
                                isArabic ? "الشروق، حي جاردينيا، عمارة 142" : "El-Shorouk, Gardina neighborhood, Building 142",
                                style: TextStyle(
                                  fontWeight: FontWeight.w400,
                                  fontSize: 12,
                                  color: textColor,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 50),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 40),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              isArabic ? "السعر الإجمالي" : "Total price",
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                                color: textColor,
                              ),
                            ),
                            Text(
                              isArabic ? "400 ج.م" : "400EGP",
                              style: const TextStyle(
                                color: Color(0xFF4A7FA7),
                                fontWeight: FontWeight.bold,
                                fontSize: 16,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 90),
                      SafeArea(
                        child: Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 20),
                          child: SizedBox(
                            width: double.infinity,
                            height: 55,
                            child: ElevatedButton(
                              style: ElevatedButton.styleFrom(
                                backgroundColor: const Color(0xFF0D1B2E),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(16),
                                ),
                              ),
                              onPressed: confirmBooking,
                              child: Text(
                                isArabic ? "تأكيد الحجز" : "Booking confirmation",
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 16,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 40),
                    ],
                  ),
                ),
              ),
              if (showSuccess)
                Container(
                  width: 270,
                  height: 95,
                  padding: const EdgeInsets.symmetric(horizontal: 18),
                  decoration: BoxDecoration(
                    color: const Color(0xff0B2545),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Expanded(
                        child: Text(
                          isArabic ? "تم تأكيد الحجز\nبنجاح" : "The booking has been\nsuccessfully confirmed",
                          style: const TextStyle(color: Colors.white, fontSize: 14),
                        ),
                      ),
                      const Icon(Icons.check_circle, color: Colors.green, size: 28),
                    ],
                  ),
                ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildConfirmationField({
    required String hint,
    required TextEditingController controller,
    required bool isDark,
    required Color textColor,
    required bool isArabic,
    bool isRequired = true,
    TextInputType keyboardType = TextInputType.text,
  }) {
    return TextFormField(
      controller: controller,
      keyboardType: keyboardType,
      validator: (value) {
        if (isRequired && (value == null || value.isEmpty)) {
          return isArabic ? 'مطلوب' : 'Required';
        }
        return null;
      },
      style: TextStyle(color: textColor, fontSize: 15),
      decoration: InputDecoration(
        hintText: hint,
        hintStyle: TextStyle(
          color: isDark ? Colors.white24 : Colors.grey.shade400,
          fontSize: 14,
        ),
        filled: true,
        fillColor: isDark ? const Color(0xFF2C3E50) : const Color(0xffC0D6E4),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(15),
          borderSide: BorderSide.none,
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(15),
          borderSide: const BorderSide(color: Color(0xFF4A7FA7), width: 1.5),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(15),
          borderSide: const BorderSide(color: Colors.redAccent, width: 1),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(15),
          borderSide: const BorderSide(color: Colors.redAccent, width: 1.5),
        ),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 18,
        ),
      ),
    );
  }
}