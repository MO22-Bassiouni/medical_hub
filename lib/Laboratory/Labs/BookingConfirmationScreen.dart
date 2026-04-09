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

  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _phoneController = TextEditingController();

  bool _isButtonEnabled = false;

  @override
  void initState() {
    super.initState();

    _nameController.addListener(_validateForm);
    _phoneController.addListener(_validateForm);
  }


  void _validateForm() {
    setState(() {
      _isButtonEnabled =
          _nameController.text.trim().isNotEmpty &&
          _phoneController.text.trim().isNotEmpty;
    });
  }

  @override
  void dispose() {
    _nameController.dispose();
    _phoneController.dispose();
    super.dispose();
  }

  void _showSuccessDialog(BuildContext context, bool isDark, bool isArabic) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext context) {
        Future.delayed(const Duration(seconds: 3), () {
          if (context.mounted) {
            Navigator.of(context).popUntil((route) => route.isFirst);
          }
        });
        return Dialog(
          backgroundColor: Colors.transparent,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 30),
            decoration: BoxDecoration(
              color: const Color(0xFF0D1B3E),
              borderRadius: BorderRadius.circular(15),
              border: isDark ? Border.all(color: Colors.white10) : null,
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Expanded(
                  child: Text(
                    isArabic ? 'تم تأكيد الحجز بنجاح' : 'The booking has been successfully confirmed',
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                const Icon(Icons.check_circle, color: Color(0xFF00C853), size: 30),
              ],
            ),
          ),
        );
      },
    );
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
        Color fieldColor = isDark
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
          body: SingleChildScrollView(
            padding: const EdgeInsets.all(20),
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
                      _buildTextField(
                        isArabic ? 'الاسم الكامل' : 'Full Name',
                        fieldColor,
                        isDark,
                        _nameController,
                      ),
                      const SizedBox(height: 10),
                      _buildTextField(
                        isArabic ? 'الهاتف' : 'Phone',
                        fieldColor,
                        isDark,
                        _phoneController,
                        isPhone: true,
                      ),
                      const SizedBox(height: 10),

                      _buildTextField(
                        isArabic ? 'الرقم الطبي (إن وجد)' : 'Medical number, if available',
                        fieldColor,
                        isDark,
                        null,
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
                  onPressed: _isButtonEnabled
                      ? () => _showSuccessDialog(context, isDark, isArabic)
                      : null,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: buttonColor,
                    disabledBackgroundColor: buttonColor.withOpacity(0.5),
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
        );
      },
    );
  }

  Widget _buildTextField(
    String hint,
    Color color,
    bool isDark,
    TextEditingController? controller, {
    bool isPhone = false,
  }) {
    return TextField(
      controller: controller,
      keyboardType: isPhone ? TextInputType.phone : TextInputType.text,
      style: TextStyle(color: isDark ? Colors.white : Colors.black),
      decoration: InputDecoration(
        hintText: hint,
        hintStyle: TextStyle(
          fontSize: 13,
          color: isDark ? Colors.white38 : Colors.black54,
        ),
        filled: true,
        fillColor: color,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide.none,
        ),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 20,
          vertical: 15,
        ),
      ),
    );
  }
}
