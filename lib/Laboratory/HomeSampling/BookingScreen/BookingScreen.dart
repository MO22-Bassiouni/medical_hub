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
  bool _showConfirmPopup = false;

  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _addressController = TextEditingController();
  final TextEditingController _apartmentController = TextEditingController();
  final TextEditingController _buildingController = TextEditingController();
  final TextEditingController _phoneController = TextEditingController();

  final Color primaryAppColor = const Color(0xFF0A1931);
  final Color successPopupColor = const Color(0xFF0D1B3E);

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
            children: [
              SingleChildScrollView(
                padding: const EdgeInsets.all(20),
                child: Column(
                  children: [
                    _buildHeaderBanner(isArabic),
                    const SizedBox(height: 20),
                    _buildDateTimeCard(accentCardColor, isDark),
                    const SizedBox(height: 20),
                    _buildFormContainer(isDark, fieldColor, textColor, isArabic),
                  ],
                ),
              ),

              if (_showConfirmPopup) _buildSuccessPopup(isArabic),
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
          _buildTextField(isArabic ? 'الاسم الكامل' : 'Full Name', _nameController, fieldColor, textColor),
          const SizedBox(height: 15),
          _buildTextField(isArabic ? 'العنوان' : 'Address', _addressController, fieldColor, textColor),
          const SizedBox(height: 15),
          Row(
            children: [
              Expanded(
                child: _buildTextField(
                  isArabic ? 'الشقة' : 'Apartment',
                  _apartmentController,
                  fieldColor,
                  textColor,
                ),
              ),
              const SizedBox(width: 15),
              Expanded(
                child: _buildTextField(
                  isArabic ? 'العمارة' : 'Building',
                  _buildingController,
                  fieldColor,
                  textColor,
                ),
              ),
            ],
          ),
          const SizedBox(height: 15),
          _buildPhoneField(fieldColor, textColor, isArabic),
          const SizedBox(height: 30),
          _buildConfirmationButton(isArabic),
        ],
      ),
    );
  }

  Widget _buildTextField(
    String hint,
    TextEditingController controller,
    Color fieldColor,
    Color textColor,
  ) {
    return Container(
      decoration: BoxDecoration(
        color: fieldColor,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 5),
        ],
      ),
      child: TextField(
        controller: controller,
        onChanged: (_) => setState(() {}),
        style: TextStyle(color: textColor),
        decoration: InputDecoration(
          hintText: hint,
          hintStyle: const TextStyle(color: Colors.grey),
          filled: true,
          fillColor: fieldColor,
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 15,
            vertical: 15,
          ),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide.none,
          ),
        ),
      ),
    );
  }

  Widget _buildPhoneField(Color fieldColor, Color textColor, bool isArabic) {
    return Container(
      decoration: BoxDecoration(
        color: fieldColor,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 5),
        ],
      ),
      child: TextField(
        controller: _phoneController,
        onChanged: (_) => setState(() {}),
        style: TextStyle(color: textColor),
        decoration: InputDecoration(
          hintText: isArabic ? 'رقم الهاتف' : 'Phone number',
          hintStyle: const TextStyle(color: Colors.grey),
          suffixIcon: const Padding(
            padding: EdgeInsets.all(12.0),
            child: Text("🇪🇬", style: TextStyle(fontSize: 20)),
          ),
          filled: true,
          fillColor: fieldColor,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide.none,
          ),
        ),
      ),
    );
  }

  Widget _buildConfirmationButton(bool isArabic) {
    bool isValid =
        _nameController.text.isNotEmpty &&
        _addressController.text.isNotEmpty &&
        _apartmentController.text.isNotEmpty &&
        _buildingController.text.isNotEmpty &&
        _phoneController.text.isNotEmpty;

    return ElevatedButton(
      onPressed: isValid
          ? () {
              setState(() => _showConfirmPopup = true);
              Future.delayed(const Duration(seconds: 5), () {
                if (mounted) {
                  Navigator.of(context).popUntil((route) => route.isFirst);
                }
              });
            }
          : null,
      style: ElevatedButton.styleFrom(
        backgroundColor: primaryAppColor,
        minimumSize: const Size(double.infinity, 60),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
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

  Widget _buildSuccessPopup(bool isArabic) {
    return Container(
      color: Colors.black.withOpacity(0.6),
      alignment: Alignment.center,
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 40),
        padding: const EdgeInsets.all(25),
        decoration: BoxDecoration(
          color: successPopupColor,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(color: Colors.black.withOpacity(0.5), blurRadius: 15),
          ],
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Expanded(
              child: Text(
                isArabic 
                    ? 'تم تسجيل طلب الزيارة بنجاح' 
                    : 'Your visit request has been successfully registered',
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 14,
                ),
              ),
            ),
            const SizedBox(width: 10),
            const Icon(Icons.check_circle_outline, color: Colors.green, size: 35),
          ],
        ),
      ),
    );
  }
}
