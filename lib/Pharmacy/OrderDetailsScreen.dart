import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../manager_dark/setings_cubit/setings_cubit.dart';
import '../../../manager_dark/setings_states/seting_states.dart';

class OrderDetailsScreen extends StatefulWidget {
  final int medicinePrice;
  final int deliveryFee;
  const OrderDetailsScreen({
    super.key,
    required this.medicinePrice,
    required this.deliveryFee,
  });
  @override
  State<OrderDetailsScreen> createState() => _OrderDetailsScreenState();
}

class _OrderDetailsScreenState extends State<OrderDetailsScreen> {
  String _selectedPayment = "Cash";
  bool _showConfirmPopup = false;

  final _formKey = GlobalKey<FormState>();
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _addressController = TextEditingController();
  final TextEditingController _apartmentController = TextEditingController();
  final TextEditingController _buildingController = TextEditingController();
  final TextEditingController _phoneController = TextEditingController();

  final Color primaryAppColor = const Color(0xFF0D1B3E);
  final Color secondaryBtnColor = const Color(0xFF0D1B3E);
  final Color successPopupColor = const Color(0xFF0B2545);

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
    int total = widget.medicinePrice + widget.deliveryFee;
    return BlocBuilder<SetingsCubit, setingstates>(
      builder: (context, state) {
        final cubit = context.read<SetingsCubit>();
        bool isDark = cubit.isDark;
        bool isArabic = cubit.isArabic;

        Color bgColor = isDark ? const Color(0xFF121212) : Colors.white;
        Color textColor = isDark ? Colors.white : Colors.black;
        Color cardColor = isDark ? const Color(0xFF1E1E1E) : Colors.white;
        Color formBorderColor = isDark
            ? Colors.white10
            : Colors.blue.shade100.withOpacity(0.5);
        Color headerBorderColor = isDark ? Colors.white10 : Colors.blue.shade50;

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
              isArabic ? 'تفاصيل الطلب' : 'Order Details',
              style: TextStyle(color: textColor, fontWeight: FontWeight.bold),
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
                      _buildDeliveryLocation(headerBorderColor, textColor, isArabic),
                      Padding(
                        padding: const EdgeInsets.all(20.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            _buildFormContainer(
                              formBorderColor,
                              isDark,
                              textColor,
                              cardColor,
                              isArabic,
                            ),
                            const SizedBox(height: 20),
                            Text(
                              isArabic ? "الدفع عبر" : "Pay via",
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 16,
                                color: textColor,
                              ),
                            ),
                            const SizedBox(height: 12),
                            _buildPaymentOptions(isDark, textColor, isArabic),
                            const SizedBox(height: 15),
                            _buildNoteField(isDark, textColor, cardColor, isArabic),
                            const SizedBox(height: 25),
                            _buildTotalSection(total, textColor, isArabic),
                            const SizedBox(height: 30),
                            _buildConfirmButton(isDark, secondaryBtnColor, isArabic),
                            const SizedBox(height: 40),
                          ],
                        ),
                      ),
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
                              ? "سيصل طلبك خلال\n35 دقيقة"
                              : "Your order will arrive\nwithin 35 minutes",
                          style: const TextStyle(color: Colors.white, fontSize: 14, fontWeight: FontWeight.w600),
                        ),
                      ),
                      const Icon(
                          Icons.delivery_dining_outlined,
                          color: Color(0xFFBDD4E7),
                          size: 32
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

  Widget _buildDeliveryLocation(Color borderColor, Color textColor, bool isArabic) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 10),
      decoration: BoxDecoration(
        border: Border(bottom: BorderSide(color: borderColor)),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(
            Icons.location_on_outlined,
            color: Color(0xFF5D8AA8),
            size: 18,
          ),
          Text(
            isArabic ? ' التوصيل إلى ' : ' Delivery to ',
            style: const TextStyle(color: Color(0xFF5D8AA8), fontSize: 13),
          ),
          Text(
            isArabic ? 'القاهرة، الشروق' : 'Cairo , El-Shorouk',
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 13,
              color: textColor,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFormContainer(
      Color borderColor,
      bool isDark,
      Color textColor,
      Color cardColor,
      bool isArabic,
      ) {
    return Container(
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: cardColor,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: borderColor),
      ),
      child: Column(
        children: [
          _customTextField(
            isArabic ? "الاسم الكامل" : "Full Name",
            controller: _nameController,
            isDark: isDark,
            textColor: textColor,
            cardColor: cardColor,
            isArabic: isArabic,
          ),
          _customTextField(
            isArabic ? "العنوان" : "Address",
            controller: _addressController,
            isDark: isDark,
            textColor: textColor,
            cardColor: cardColor,
            isArabic: isArabic,
          ),
          Row(
            children: [
              Expanded(
                child: _customTextField(
                  isArabic ? "رقم الشقة" : "Apartment number",
                  controller: _apartmentController,
                  isDark: isDark,
                  textColor: textColor,
                  cardColor: cardColor,
                  isArabic: isArabic,
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: _customTextField(
                  isArabic ? "رقم العمارة" : "Building number",
                  controller: _buildingController,
                  isDark: isDark,
                  textColor: textColor,
                  cardColor: cardColor,
                  isArabic: isArabic,
                ),
              ),
            ],
          ),
          _customTextField(
            isArabic ? "رقم الهاتف" : "Phone number",
            isPhone: true,
            controller: _phoneController,
            isDark: isDark,
            textColor: textColor,
            cardColor: cardColor,
            isArabic: isArabic,
          ),
        ],
      ),
    );
  }

  Widget _customTextField(
      String hint, {
        bool isPhone = false,
        required TextEditingController controller,
        required bool isDark,
        required Color textColor,
        required Color cardColor,
        required bool isArabic,
      }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      child: TextFormField(
        controller: controller,
        validator: (value) {
          if (value == null || value.isEmpty) {
            return isArabic ? 'مطلوب' : 'Required';
          }
          return null;
        },
        style: TextStyle(color: textColor, fontSize: 15),
        keyboardType: isPhone ? TextInputType.phone : TextInputType.text,
        decoration: InputDecoration(
          hintText: hint,
          hintStyle: TextStyle(
            color: isDark ? Colors.white24 : Colors.grey.shade400,
            fontSize: 14,
          ),
          suffixIcon: isPhone
              ? const Padding(
            padding: EdgeInsets.all(12),
            child: Text("🇪🇬", style: TextStyle(fontSize: 18)),
          )
              : null,
          filled: true,
          fillColor: cardColor,
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide(
              color: isDark ? Colors.white12 : Colors.grey.shade300,
              width: 1,
            ),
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
            horizontal: 16,
            vertical: 18,
          ),
        ),
      ),
    );
  }

  Widget _buildPaymentOptions(bool isDark, Color textColor, bool isArabic) {
    List<String> optionsEn = ["Cash", "Card on Delivery", "Online Payment"];
    List<String> optionsAr = ["نقداً", "بطاقة عند الاستلام", "دفع أونلاين"];
    List<String> options = isArabic ? optionsAr : optionsEn;

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: List.generate(options.length, (index) {
        String opt = options[index];
        bool currentIsSel = isArabic
            ? _selectedPayment == optionsAr[index]
            : _selectedPayment == optionsEn[index];

        return GestureDetector(
          onTap: () => setState(() => _selectedPayment = isArabic ? optionsAr[index] : optionsEn[index]),
          child: Container(
            width: MediaQuery.of(context).size.width * 0.28,
            height: 60,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: currentIsSel
                  ? (isDark ? const Color(0xFF5D8AA8) : const Color(0xFFBDD4E7))
                  : (isDark
                  ? const Color(0xFF2C2C2C)
                  : const Color(0xFFBDD4E7).withOpacity(0.3)),
              borderRadius: BorderRadius.circular(12),
              border: currentIsSel
                  ? Border.all(
                color: isDark ? Colors.white : Colors.black87,
                width: 1.2,
              )
                  : null,
            ),
            child: Text(
              opt,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.bold,
                color: currentIsSel
                    ? Colors.white
                    : (isDark ? Colors.white70 : Colors.black),
              ),
            ),
          ),
        );
      }),
    );
  }

  Widget _buildNoteField(bool isDark, Color textColor, Color cardColor, bool isArabic) {
    return Container(
      decoration: BoxDecoration(
        color: cardColor,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(isDark ? 0.2 : 0.04),
            blurRadius: 8,
          ),
        ],
      ),
      child: TextField(
        style: TextStyle(color: textColor),
        decoration: InputDecoration(
          hintText: isArabic ? "ملاحظة عند التوصيل" : "Note upon delivery",
          hintStyle: const TextStyle(color: Colors.grey),
          border: InputBorder.none,
          contentPadding: const EdgeInsets.all(15),
        ),
      ),
    );
  }

  Widget _buildTotalSection(int total, Color textColor, bool isArabic) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          isArabic ? "إجمالي الطلب" : "Total order",
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 18,
            color: textColor,
          ),
        ),
        Text(
          isArabic ? "$total ج.م" : "$total EGP",
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 18,
            color: textColor,
          ),
        ),
      ],
    );
  }

  Widget _buildConfirmButton(bool isDark, Color btnColor, bool isArabic) {
    return SizedBox(
      width: double.infinity,
      height: 60,
      child: ElevatedButton(
        onPressed: () {
          if (_formKey.currentState!.validate()) {
            setState(() => _showConfirmPopup = true);
            Future.delayed(const Duration(seconds: 4), () {
              if (mounted) {
                Navigator.of(context).popUntil((route) => route.isFirst);
              }
            });
          }
        },
        style: ElevatedButton.styleFrom(
          backgroundColor: btnColor,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(15),
          ),
        ),
        child: Text(
          isArabic ? 'تأكيد الطلب' : 'Order Confirmation',
          style: const TextStyle(
            color: Colors.white,
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}