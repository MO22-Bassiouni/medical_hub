import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../manager_dark/setings_cubit/setings_cubit.dart';
import '../../../manager_dark/setings_states/seting_states.dart';

class BookingScreen extends StatefulWidget {
  final String selectedDay;
  final String selectedTime;

  const BookingScreen({
    super.key,
    required this.selectedDay,
    required this.selectedTime,
  });

  @override
  State<BookingScreen> createState() => _BookingScreenState();
}

class _BookingScreenState extends State<BookingScreen> {
  final _formKey = GlobalKey<FormState>();
  bool _showConfirmPopup = false;

  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _addressController = TextEditingController();
  final TextEditingController _apartmentController = TextEditingController();
  final TextEditingController _buildingController = TextEditingController();
  final TextEditingController _phoneController = TextEditingController();

  final Color primaryAppColor = const Color(0xFF0A1931);
  final Color successPopupColor = const Color(0xFF0D1B3E);

  @override
  void dispose() {
    _nameController.dispose();
    _addressController.dispose();
    _apartmentController.dispose();
    _buildingController.dispose();
    _phoneController.dispose();
    super.dispose();
  }

  void _submitForm() {
    if (_formKey.currentState!.validate()) {
      setState(() => _showConfirmPopup = true);
      Future.delayed(const Duration(seconds: 4), () {
        if (mounted) {
          Navigator.of(context).popUntil((route) => route.isFirst);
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
        Color textColor = isDark ? Colors.white : Colors.black;
        Color fieldColor = isDark ? const Color(0xFF1E1E1E) : Colors.white;
        Color accentCardColor = isDark
            ? const Color(0xFF1B3A5F)
            : const Color(0xFFBDD4E7);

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
          body: Stack(
            alignment: Alignment.center,
            children: [
              SingleChildScrollView(
                padding: const EdgeInsets.all(20),
                child: Form(
                  key: _formKey,
                  child: Column(
                    children: [
                      _buildHeaderBanner(isArabic),
                      const SizedBox(height: 20),
                      _buildDateTimeCard(accentCardColor, isDark),
                      const SizedBox(height: 20),
                      _buildFormContainer(isDark, fieldColor, textColor, isArabic),
                      const SizedBox(height: 40),
                    ],
                  ),
                ),
              ),
              if (_showConfirmPopup)
                Container(
                  width: 270,
                  height: 95,
                  padding: const EdgeInsets.symmetric(horizontal: 18),
                  decoration: BoxDecoration(
                    color: successPopupColor,
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Expanded(
                        child: Text(
                          isArabic
                              ? "تم تسجيل طلب الزيارة\nبنجاح"
                              : "Your visit request has\nbeen successful",
                          style: const TextStyle(
                              color: Colors.white,
                              fontSize: 14,
                              fontWeight: FontWeight.w600
                          ),
                        ),
                      ),
                      const Icon(
                          Icons.check_circle,
                          color: Color(0xFF00C853),
                          size: 28
                      ),
                    ],
                  ),
                ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildHeaderBanner(bool isArabic) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(30),
      decoration: BoxDecoration(
        color: primaryAppColor,
        borderRadius: BorderRadius.circular(15),
      ),
      child: Column(
        children: [
          Text(
            isArabic
                ? 'الفحص المنزلي أصبح أسهل\nاحجز زيارتك وسنأتي إليك\nمباشرة حتى باب منزلك'
                : 'Home testing made easy\nbook your visit and we\'ll come\nright to your doorstep',
            textAlign: TextAlign.center,
            style: const TextStyle(color: Colors.white, fontSize: 16, height: 1.5),
          ),
          const SizedBox(height: 10),
          const Icon(Icons.check_circle, color: Colors.green, size: 28),
        ],
      ),
    );
  }

  Widget _buildDateTimeCard(Color cardColor, bool isDark) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        color: cardColor,
        borderRadius: BorderRadius.circular(15),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            widget.selectedDay,
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 16,
              color: isDark ? Colors.white : Colors.black,
            ),
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              const Icon(
                Icons.access_time_filled,
                color: Color(0xFF5D8AA8),
                size: 23,
              ),
              const SizedBox(width: 8),
              Text(
                widget.selectedTime,
                style: TextStyle(
                  fontSize: 15,
                  color: isDark ? Colors.white70 : Colors.black,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildFormContainer(bool isDark, Color fieldColor, Color textColor, bool isArabic) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        border: Border.all(
          color: isDark ? Colors.white12 : const Color(0xFFBDD4E7),
        ),
        borderRadius: BorderRadius.circular(15),
      ),
      child: Column(
        children: [
          _buildTextField(isArabic ? 'الاسم الكامل' : 'Full Name', _nameController, isDark, fieldColor, textColor, isArabic),
          const SizedBox(height: 15),
          _buildTextField(isArabic ? 'العنوان' : 'Address', _addressController, isDark, fieldColor, textColor, isArabic),
          const SizedBox(height: 15),
          Row(
            children: [
              Expanded(
                child: _buildTextField(
                  isArabic ? 'الشقة' : 'Apartment',
                  _apartmentController,
                  isDark,
                  fieldColor,
                  textColor,
                  isArabic,
                ),
              ),
              const SizedBox(width: 15),
              Expanded(
                child: _buildTextField(
                  isArabic ? 'العمارة' : 'Building',
                  _buildingController,
                  isDark,
                  fieldColor,
                  textColor,
                  isArabic,
                ),
              ),
            ],
          ),
          const SizedBox(height: 15),
          _buildPhoneField(isDark, fieldColor, textColor, isArabic),
          const SizedBox(height: 30),
          _buildConfirmationButton(isArabic),
        ],
      ),
    );
  }

  Widget _buildTextField(
      String hint,
      TextEditingController controller,
      bool isDark,
      Color fieldColor,
      Color textColor,
      bool isArabic,
      ) {
    return TextFormField(
      controller: controller,
      style: TextStyle(color: textColor, fontSize: 15),
      validator: (value) {
        if (value == null || value.trim().isEmpty) {
          return isArabic ? 'مطلوب' : 'Required';
        }
        return null;
      },
      decoration: InputDecoration(
        hintText: hint,
        hintStyle: TextStyle(color: isDark ? Colors.white24 : Colors.grey.shade400, fontSize: 14),
        filled: true,
        fillColor: fieldColor,
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 18),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: isDark ? Colors.white12 : Colors.grey.shade300),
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
      ),
    );
  }

  Widget _buildPhoneField(bool isDark, Color fieldColor, Color textColor, bool isArabic) {
    return TextFormField(
      controller: _phoneController,
      style: TextStyle(color: textColor, fontSize: 15),
      keyboardType: TextInputType.phone,
      validator: (value) {
        if (value == null || value.trim().isEmpty) {
          return isArabic ? 'مطلوب' : 'Required';
        }
        return null;
      },
      decoration: InputDecoration(
        hintText: isArabic ? 'رقم الهاتف' : 'Phone number',
        hintStyle: TextStyle(color: isDark ? Colors.white24 : Colors.grey.shade400, fontSize: 14),
        suffixIcon: const Padding(
          padding: EdgeInsets.all(12.0),
          child: Text("🇪🇬", style: TextStyle(fontSize: 18)),
        ),
        filled: true,
        fillColor: fieldColor,
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 18),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: isDark ? Colors.white12 : Colors.grey.shade300),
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
      ),
    );
  }

  Widget _buildConfirmationButton(bool isArabic) {
    return ElevatedButton(
      onPressed: _submitForm,
      style: ElevatedButton.styleFrom(
        backgroundColor: primaryAppColor,
        minimumSize: const Size(double.infinity, 60),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
        elevation: 0,
      ),
      child: Text(
        isArabic ? 'تأكيد' : 'Confirmation',
        style: const TextStyle(
          color: Colors.white,
          fontSize: 18,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}