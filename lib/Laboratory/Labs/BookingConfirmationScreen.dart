import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../manager_dark/setings_cubit/setings_cubit.dart';
import '../../../manager_dark/setings_states/seting_states.dart';

class BookingConfirmationScreen1 extends StatefulWidget {
  final String finalDay;
  final String finalTime;

  const BookingConfirmationScreen1({
    super.key,
    required this.finalDay,
    required this.finalTime,
  });

  @override
  State<BookingConfirmationScreen1> createState() =>
      _BookingConfirmationScreen1State();
}

class _BookingConfirmationScreen1State
    extends State<BookingConfirmationScreen1> {

  final _formKey = GlobalKey<FormState>();
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _phoneController = TextEditingController();
  final TextEditingController _medicalController = TextEditingController();

  bool _showSuccess = false;

  void confirmBooking() {
    if (_formKey.currentState!.validate()) {
      setState(() {
        _showSuccess = true;
      });

      Future.delayed(const Duration(seconds: 3), () {
        if (mounted) {
          Navigator.of(context).popUntil((route) => route.isFirst);
        }
      });
    }
  }

  @override
  void dispose() {
    _nameController.dispose();
    _phoneController.dispose();
    _medicalController.dispose();
    super.dispose();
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
        Color subTextColor = isDark ? Colors.white70 : Colors.black54;
        Color cardColor = isDark
            ? const Color(0xFF1E1E1E)
            : const Color(0xFFBDD4E7);
        Color fieldFillColor = isDark
            ? const Color(0xFF2C2C2C)
            : const Color(0xFFBDD4E7);
        Color buttonColor = isDark
            ? const Color(0xFF4A7FA7)
            : const Color(0xFF0D1B3E);

        return Scaffold(
          backgroundColor: bgColor,
          appBar: AppBar(
            backgroundColor: bgColor,
            elevation: 0,
            leading: IconButton(
              icon: Icon(Icons.arrow_back, color: textColor),
              onPressed: () => Navigator.pop(context),
            ),
            title: Text(
              isArabic ? 'تأكيد الحجز' : 'Booking confirmation',
              style: TextStyle(
                color: textColor,
                fontSize: 17,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          body: Stack(
            alignment: Alignment.center,
            children: [
              SingleChildScrollView(
                padding: const EdgeInsets.all(20),
                child: Form(
                  key: _formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          ClipRRect(
                            borderRadius: BorderRadius.circular(10),
                            child: Image.asset(
                              'assets/Factories/AlBorgLabs.png',
                              width: 80,
                              height: 80,
                              fit: BoxFit.contain,
                              color: isDark ? Colors.white.withOpacity(0.9) : null,
                              colorBlendMode: isDark ? BlendMode.dstIn : null,
                            ),
                          ),
                          const SizedBox(width: 15),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  isArabic ? 'معامل البرج - الشروق' : 'Al Borg Labs - Elshorouk',
                                  style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 14,
                                    color: textColor,
                                  ),
                                ),
                                const Row(
                                  children: [
                                    Icon(Icons.star, color: Colors.amber, size: 16),
                                    Icon(Icons.star, color: Colors.amber, size: 16),
                                    Icon(Icons.star, color: Colors.amber, size: 16),
                                    Icon(Icons.star, color: Colors.amber, size: 16),
                                    Icon(
                                      Icons.star_border,
                                      color: Colors.grey,
                                      size: 16,
                                    ),
                                  ],
                                ),
                                Text(
                                  isArabic
                                      ? 'مباني سيتي سنتر - برج الأطباء - بجوار مكتبة بارناسوس - الشروق'
                                      : 'City Center Buildings - Doctors tower - Next to Parnassus Library-El shorouk',
                                  style: TextStyle(fontSize: 10, color: subTextColor),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      Divider(
                        height: 40,
                        color: isDark ? Colors.white10 : Colors.grey.shade300,
                      ),
                      Text(
                        isArabic ? 'تاريخ الزيارة' : 'Date of visit',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 14,
                          color: textColor,
                        ),
                      ),
                      const SizedBox(height: 10),
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.symmetric(
                          vertical: 15,
                          horizontal: 20,
                        ),
                        decoration: BoxDecoration(
                          color: cardColor,
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              widget.finalDay,
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                color: isDark ? Colors.white : Colors.black,
                              ),
                            ),
                            Text(
                              widget.finalTime,
                              style: TextStyle(
                                fontSize: 12,
                                color: isDark ? Colors.white70 : Colors.black54,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 20),
                      Container(
                        padding: const EdgeInsets.all(15),
                        decoration: BoxDecoration(
                          border: Border.all(
                            color: isDark ? Colors.white10 : Colors.blue.shade100,
                          ),
                          borderRadius: BorderRadius.circular(15),
                          color: isDark
                              ? const Color(0xFF1E1E1E)
                              : Colors.transparent,
                        ),
                        child: Column(
                          children: [
                            _buildConfirmationField(
                              hint: isArabic ? 'الاسم الكامل' : 'Full Name',
                              controller: _nameController,
                              isDark: isDark,
                              fillColor: fieldFillColor,
                              textColor: textColor,
                              isArabic: isArabic,
                            ),
                            const SizedBox(height: 12),
                            _buildConfirmationField(
                              hint: isArabic ? 'الهاتف' : 'Phone',
                              controller: _phoneController,
                              isDark: isDark,
                              fillColor: fieldFillColor,
                              textColor: textColor,
                              isArabic: isArabic,
                              keyboardType: TextInputType.phone,
                            ),
                            const SizedBox(height: 12),
                            _buildConfirmationField(
                              hint: isArabic ? 'الرقم الطبي (إن وجد)' : 'Medical number, if available',
                              controller: _medicalController,
                              isDark: isDark,
                              fillColor: fieldFillColor,
                              textColor: textColor,
                              isArabic: isArabic,
                              isRequired: false,
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 30),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            isArabic ? 'السعر الإجمالي' : 'Total price',
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 16,
                              color: textColor,
                            ),
                          ),
                          Text(
                            isArabic ? '200 ج.م' : '200EGP',
                            style: TextStyle(
                              color: isDark
                                  ? const Color(0xFF7BA6C9)
                                  : const Color(0xFF5A789C),
                              fontWeight: FontWeight.bold,
                              fontSize: 16,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 40),
                      ElevatedButton(
                        onPressed: confirmBooking,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: buttonColor,
                          minimumSize: const Size(double.infinity, 65),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(18),
                          ),
                          elevation: 0,
                        ),
                        child: Text(
                          isArabic ? 'تأكيد الحجز' : 'Booking confirmation',
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              if (_showSuccess)
                Container(
                  width: 270,
                  height: 95,
                  padding: const EdgeInsets.symmetric(horizontal: 18),
                  decoration: BoxDecoration(
                    color: const Color(0xFF0D1B3E),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Expanded(
                        child: Text(
                          isArabic
                              ? "تم تأكيد الحجز\nبنجاح"
                              : "The booking has been\nsuccessfully confirmed",
                          style: const TextStyle(
                              color: Colors.white,
                              fontSize: 14,
                              fontWeight: FontWeight.w600
                          ),
                        ),
                      ),
                      const Icon(Icons.check_circle, color: Color(0xFF00C853), size: 28),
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
    required Color fillColor,
    required Color textColor,
    required bool isArabic,
    bool isRequired = true,
    TextInputType keyboardType = TextInputType.text,
  }) {
    return TextFormField(
      controller: controller,
      keyboardType: keyboardType,
      validator: (value) {
        if (isRequired && (value == null || value.trim().isEmpty)) {
          return isArabic ? 'مطلوب' : 'Required';
        }
        return null;
      },
      style: TextStyle(color: textColor, fontSize: 15),
      decoration: InputDecoration(
        hintText: hint,
        hintStyle: TextStyle(
          color: isDark ? Colors.white38 : Colors.black54,
          fontSize: 13,
        ),
        filled: true,
        fillColor: fillColor,
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide.none,
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: Color(0xFF4A7FA7), width: 1.5),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: Colors.redAccent, width: 1),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: Colors.redAccent, width: 1.5),
        ),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 20,
          vertical: 15,
        ),
      ),
    );
  }
}