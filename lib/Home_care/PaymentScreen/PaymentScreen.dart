import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../manager_dark/setings_cubit/setings_cubit.dart';
import '../../../manager_dark/setings_states/seting_states.dart';
import '../../home_escren/home_escren.dart';

class PaymentScreen extends StatefulWidget {
  const PaymentScreen({super.key});

  @override
  State<PaymentScreen> createState() => _PaymentScreenState();
}

class _PaymentScreenState extends State<PaymentScreen> {
  final _cardholderNameController = TextEditingController();
  final _cardNumberController = TextEditingController();
  final _expirationDateController = TextEditingController();
  final _cvvController = TextEditingController();

  final _cardholderNameFocus = FocusNode();
  final _cardNumberFocus = FocusNode();
  final _expirationDateFocus = FocusNode();
  final _cvvFocus = FocusNode();

  bool _isButtonEnabled = false;
  bool _showSuccessMessage = false;

  @override
  void initState() {
    super.initState();
    _cardholderNameController.addListener(_validateFields);
    _cardNumberController.addListener(_validateFields);
    _expirationDateController.addListener(_validateFields);
    _cvvController.addListener(_validateFields);

    _cardholderNameFocus.addListener(() => setState(() {}));
    _cardNumberFocus.addListener(() => setState(() {}));
    _expirationDateFocus.addListener(() => setState(() {}));
    _cvvFocus.addListener(() => setState(() {}));
  }

  void _validateFields() {
    final allFilled =
        _cardholderNameController.text.isNotEmpty &&
        _cardNumberController.text.isNotEmpty &&
        _expirationDateController.text.isNotEmpty &&
        _cvvController.text.isNotEmpty;

    setState(() {
      _isButtonEnabled = allFilled;
    });
  }

  void _submitPayment() {
    setState(() {
      _showSuccessMessage = true;
    });

    Future.delayed(const Duration(seconds: 3), () {
      if (mounted) {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => const home_escren()),
        );
      }
    });
  }

  @override
  void dispose() {
    _cardholderNameController.dispose();
    _cardNumberController.dispose();
    _expirationDateController.dispose();
    _cvvController.dispose();
    _cardholderNameFocus.dispose();
    _cardNumberFocus.dispose();
    _expirationDateFocus.dispose();
    _cvvFocus.dispose();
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
        Color cardColor = isDark ? const Color(0xFF1E1E1E) : Colors.white;
        Color fieldBgColor = isDark ? const Color(0xFF2C2C2C) : Colors.white;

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
              isArabic ? 'إضافة بطاقة' : 'Add a card',
              style: TextStyle(
                color: textColor,
                fontWeight: FontWeight.bold,
                fontSize: 20,
              ),
            ),
          ),
          body: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 24,
                    vertical: 16,
                  ),
                  child: Text(
                    isArabic ? "الدفع عبر" : "Pay via",
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: textColor,
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 24),
                  child: Container(
                    width: double.infinity,
                    padding: const EdgeInsets.symmetric(
                      vertical: 16,
                      horizontal: 20,
                    ),
                    decoration: BoxDecoration(
                      color: isDark
                          ? const Color(0xFF4A7FA7).withOpacity(0.2)
                          : const Color(0xFFBDD4E7).withOpacity(.8),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Row(
                      children: [
                        const Icon(Icons.payment, color: Color(0xFF4A7FA7)),
                        const SizedBox(width: 12),
                        Text(
                          isArabic ? "الدفع أونلاين" : "Online Payment",
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: textColor,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 32),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 24),
                  child: Container(
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: cardColor,
                      border: Border.all(
                        color: isDark
                            ? Colors.white12
                            : const Color(0xFF4A78A8).withOpacity(.3),
                      ),
                      borderRadius: BorderRadius.circular(15),
                    ),
                    child: Column(
                      children: [
                        _buildTextField(
                          isArabic ? "اسم صاحب البطاقة" : "Cardholder's Name",
                          _cardholderNameController,
                          _cardholderNameFocus,
                          isDark,
                          textColor,
                          fieldBgColor,
                          isArabic,
                        ),
                        const SizedBox(height: 16),
                        _buildTextField(
                          isArabic ? "رقم البطاقة" : "Card number",
                          _cardNumberController,
                          _cardNumberFocus,
                          isDark,
                          textColor,
                          fieldBgColor,
                          isArabic,
                        ),
                        const SizedBox(height: 16),
                        Row(
                          children: [
                            Expanded(
                              child: _buildTextField(
                                isArabic ? "تاريخ الانتهاء" : "Expiration date",
                                _expirationDateController,
                                _expirationDateFocus,
                                isDark,
                                textColor,
                                fieldBgColor,
                                isArabic,
                              ),
                            ),
                            const SizedBox(width: 16),
                            Expanded(
                              child: _buildTextField(
                                isArabic ? "رمز التحقق\n(CVV)" : "Verification code\n(CVV)",
                                _cvvController,
                                _cvvFocus,
                                isDark,
                                textColor,
                                fieldBgColor,
                                isArabic,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 25),
                if (_showSuccessMessage)
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 24),
                    child: Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        color: const Color(0xff0B2545),
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Row(
                        children: [
                          const Icon(
                            Icons.check_circle,
                            color: Colors.green,
                            size: 30,
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Text(
                              isArabic 
                                  ? "تم تأكيد الزيارة - كن مستعداً،\nطبيبك في الطريق إليك" 
                                  : "Visit confirmed — stay ready,\nyour doctor is coming to you",
                              style: const TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w600,
                                height: 1.4,
                                color: Colors.white,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                const SizedBox(height: 40),
              ],
            ),
          ),
          bottomNavigationBar: SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: SizedBox(
                height: 56,
                child: ElevatedButton(
                  onPressed: _isButtonEnabled ? _submitPayment : null,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF0A1D37),
                    disabledBackgroundColor: const Color(
                      0xFF0A1D37,
                    ).withOpacity(.5),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                  ),
                  child: Text(
                    isArabic ? "تأكيد الزيارة" : "Visit confirmation",
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildTextField(
    String hint,
    TextEditingController controller,
    FocusNode focusNode,
    bool isDark,
    Color textColor,
    Color fieldBgColor,
    bool isArabic,
  ) {
    return Container(
      decoration: BoxDecoration(
        color: fieldBgColor,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: focusNode.hasFocus
              ? (isDark ? Colors.blue.shade300 : Colors.black)
              : Colors.transparent,
          width: 2,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(isDark ? 0.2 : .08),
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: TextField(
        controller: controller,
        focusNode: focusNode,
        style: TextStyle(color: textColor),
        decoration: InputDecoration(
          hintText: hint,
          hintStyle: TextStyle(
            color: isDark ? Colors.white38 : Colors.black26,
            fontSize: 14,
          ),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide.none,
          ),
          filled: true,
          fillColor: fieldBgColor,
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 16,
          ),
        ),
      ),
    );
  }
}
