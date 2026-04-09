import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../manager_dark/setings_cubit/setings_cubit.dart';
import '../../../manager_dark/setings_states/seting_states.dart';
import '../PaymentScreen/PaymentScreen.dart';

class BookingFormScreen extends StatefulWidget {
  const BookingFormScreen({super.key});

  @override
  State<BookingFormScreen> createState() => _BookingFormScreenState();
}

class _BookingFormScreenState extends State<BookingFormScreen> {
  final _formKey = GlobalKey<FormState>();

  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _addressController = TextEditingController();
  final TextEditingController _apartmentController = TextEditingController();
  final TextEditingController _buildingController = TextEditingController();
  final TextEditingController _phoneController = TextEditingController();

  bool _isButtonEnabled = false;

  @override
  void initState() {
    super.initState();
    _nameController.addListener(_validateForm);
    _addressController.addListener(_validateForm);
    _apartmentController.addListener(_validateForm);
    _buildingController.addListener(_validateForm);
    _phoneController.addListener(_validateForm);
  }

  void _validateForm() {
    final bool isValid =
        _nameController.text.isNotEmpty &&
        _addressController.text.isNotEmpty &&
        _apartmentController.text.isNotEmpty &&
        _buildingController.text.isNotEmpty &&
        _phoneController.text.isNotEmpty;

    if (isValid != _isButtonEnabled) {
      setState(() {
        _isButtonEnabled = isValid;
      });
    }
  }

  @override
  void dispose() {
    _nameController.dispose();
    _addressController.dispose();
    _apartmentController.dispose();
    _buildingController.dispose();
    _phoneController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<SetingsCubit, setingstates>(
      builder: (context, state) {
        final cubit = context.read<SetingsCubit>();
        bool isDark = cubit.isDark;
        bool isArabic = cubit.isArabic;

        Color bodyBgColor = isDark ? const Color(0xFF121212) : Colors.white;

        Color upperContainerColor = isDark
            ? const Color(0xFF121212)
            : const Color(0xFF001F3F);
        Color formBgColor = isDark ? const Color(0xFF1E1E1E) : Colors.white;
        Color fieldBgColor = isDark ? const Color(0xFF25282B) : Colors.white;
        Color textColor = isDark ? const Color(0xFFE1E1E1) : Colors.black;
        Color borderColor = isDark
            ? Colors.white.withOpacity(0.05)
            : const Color(0xFFE1E8F0);
        Color primaryActionColor = const Color(0xFF0A1931);

        return Scaffold(
          backgroundColor: bodyBgColor,
          body: SingleChildScrollView(
            child: Column(
              children: [

                Container(
                  width: double.infinity,
                  height: MediaQuery.of(context).size.height * 0.38,
                  decoration: BoxDecoration(color: upperContainerColor),
                  child: SafeArea(
                    bottom: false,
                    child: Column(
                      children: [
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 8),
                          child: Row(
                            children: [
                              IconButton(
                                icon: const Icon(
                                  Icons.arrow_back,
                                  color: Colors.white,
                                  size: 28,
                                ),
                                onPressed: () => Navigator.pop(context),
                              ),
                              Text(
                                isArabic ? 'حجز' : 'Book',
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 20,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ],
                          ),
                        ),
                        Expanded(
                          child: Center(
                            child: Image.asset(
                              "assets/homecare_egeypt/logo.png",
                              height: 180,
                              width: 320,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),


                Padding(
                  padding: const EdgeInsets.fromLTRB(
                    20,
                    10,
                    20,
                    24,
                  ),
                  child: Container(
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: formBgColor,
                      borderRadius: BorderRadius.circular(24),
                      border: Border.all(color: borderColor, width: 1.2),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(isDark ? 0.5 : 0.06),
                          blurRadius: 25,
                          offset: const Offset(0, 10),
                        ),
                      ],
                    ),
                    child: Form(
                      key: _formKey,
                      child: Column(
                        children: [
                          _buildTextField(
                            isArabic ? 'الاسم الكامل' : 'Full Name',
                            _nameController,
                            isDark,
                            textColor,
                            fieldBgColor,
                            borderColor,
                          ),
                          const SizedBox(height: 16),
                          _buildTextField(
                            isArabic ? 'العنوان' : 'Address',
                            _addressController,
                            isDark,
                            textColor,
                            fieldBgColor,
                            borderColor,
                          ),
                          const SizedBox(height: 16),
                          Row(
                            children: [
                              Expanded(
                                child: _buildTextField(
                                  isArabic ? 'رقم الشقة' : 'Apartment number',
                                  _apartmentController,
                                  isDark,
                                  textColor,
                                  fieldBgColor,
                                  borderColor,
                                ),
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: _buildTextField(
                                  isArabic ? 'رقم العمارة' : 'Building number',
                                  _buildingController,
                                  isDark,
                                  textColor,
                                  fieldBgColor,
                                  borderColor,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 16),
                          _buildPhoneField(
                            _phoneController,
                            isDark,
                            textColor,
                            fieldBgColor,
                            borderColor,
                            isArabic,
                          ),
                          const SizedBox(height: 32),


                          SizedBox(
                            width: double.infinity,
                            height: 56,
                            child: ElevatedButton(
                              onPressed: _isButtonEnabled
                                  ? () => Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (context) =>
                                            const PaymentScreen(),
                                      ),
                                    )
                                  : null,
                              style: ElevatedButton.styleFrom(
                                backgroundColor: isDark
                                    ? primaryActionColor
                                    : const Color(0xFF001F3F),
                                disabledBackgroundColor: isDark
                                    ? Colors.white10
                                    : const Color(0xFF001F3F).withOpacity(0.4),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(16),
                                ),
                                elevation: 0,
                              ),
                              child: Text(
                                isArabic ? 'تأكيد' : 'Confirmation',
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                  letterSpacing: 0.5,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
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
    TextEditingController controller,
    bool isDark,
    Color textColor,
    Color fieldBg,
    Color borderCol,
  ) {
    return TextFormField(
      controller: controller,
      style: TextStyle(color: textColor, fontSize: 15),
      decoration: InputDecoration(
        hintText: hint,
        hintStyle: TextStyle(
          color: isDark ? Colors.white24 : Colors.grey.shade400,
          fontSize: 14,
        ),
        filled: true,
        fillColor: fieldBg,
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide(color: borderCol, width: 1),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: Color(0xFF4A7FA7), width: 1.5),
        ),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 18,
        ),
      ),
    );
  }

  Widget _buildPhoneField(
    TextEditingController controller,
    bool isDark,
    Color textColor,
    Color fieldBg,
    Color borderCol,
    bool isArabic,
  ) {
    return TextFormField(
      controller: controller,
      keyboardType: TextInputType.phone,
      style: TextStyle(color: textColor, fontSize: 15),
      decoration: InputDecoration(
        hintText: isArabic ? 'رقم الهاتف' : 'Phone number',
        hintStyle: TextStyle(
          color: isDark ? Colors.white24 : Colors.grey.shade400,
          fontSize: 14,
        ),
        suffixIcon: Padding(
          padding: const EdgeInsets.all(12.0),
          child: Image.asset(
            'assets/homecare_egeypt/twemoji_flag-egypt.png',
            width: 24,
          ),
        ),
        filled: true,
        fillColor: fieldBg,
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide(color: borderCol, width: 1),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: Color(0xFF4A7FA7), width: 1.5),
        ),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 18,
        ),
      ),
    );
  }
}
