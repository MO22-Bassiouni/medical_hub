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

  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _addressController = TextEditingController();
  final TextEditingController _apartmentController = TextEditingController();
  final TextEditingController _buildingController = TextEditingController();
  final TextEditingController _phoneController = TextEditingController();

  final Color primaryAppColor = const Color(0xFF0D1B3E);
  final Color secondaryBtnColor = const Color(0xFF0D1B3E);
  final Color successPopupColor = const Color(0xFF0D1B3E);

  bool _isFormValid() {
    return _nameController.text.isNotEmpty &&
        _addressController.text.isNotEmpty &&
        _apartmentController.text.isNotEmpty &&
        _buildingController.text.isNotEmpty &&
        _phoneController.text.isNotEmpty;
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
            children: [
              SingleChildScrollView(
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
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              if (_showConfirmPopup) _buildConfirmationPopup(isArabic),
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
          ),
          _customTextField(
            isArabic ? "العنوان" : "Address",
            controller: _addressController,
            isDark: isDark,
            textColor: textColor,
            cardColor: cardColor,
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
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: cardColor,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(isDark ? 0.2 : 0.04),
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: TextField(
        controller: controller,
        style: TextStyle(color: textColor),
        onChanged: (value) {
          setState(() {});
        },
        keyboardType: isPhone ? TextInputType.phone : TextInputType.text,
        decoration: InputDecoration(
          hintText: hint,
          hintStyle: const TextStyle(color: Colors.grey, fontSize: 14),
          suffixIcon: isPhone
              ? const Padding(
                  padding: EdgeInsets.all(12),
                  child: Text("🇪🇬", style: TextStyle(fontSize: 18)),
                )
              : null,
          border: InputBorder.none,
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 15,
            vertical: 15,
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
        bool isSel = _selectedPayment == (isArabic ? optionsAr[index] : optionsEn[index]) || 
                     _selectedPayment == optionsEn[index] || 
                     _selectedPayment == optionsAr[index];
        
        // Handling selection logic specifically
        bool currentIsSel = false;
        if(isArabic) {
           if (_selectedPayment == optionsAr[index]) currentIsSel = true;
           // If selected in EN and now in AR
           if (_selectedPayment == optionsEn[index]) currentIsSel = true;
        } else {
           if (_selectedPayment == optionsEn[index]) currentIsSel = true;
           if (_selectedPayment == optionsAr[index]) currentIsSel = true;
        }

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
    bool canConfirm = _isFormValid();
    return SizedBox(
      width: double.infinity,
      height: 60,
      child: ElevatedButton(
        onPressed: canConfirm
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
          backgroundColor: canConfirm
              ? btnColor
              : (isDark ? Colors.grey.shade800 : Colors.grey),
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

  Widget _buildConfirmationPopup(bool isArabic) {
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
                isArabic ? 'سيصل طلبك خلال 35 دقيقة' : 'Your order will arrive within 35 minutes',
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 15,
                ),
              ),
            ),
            const SizedBox(width: 10),
            const Icon(
              Icons.delivery_dining_outlined,
              color: Color(0xFFBDD4E7),
              size: 35,
            ),
          ],
        ),
      ),
    );
  }
}
