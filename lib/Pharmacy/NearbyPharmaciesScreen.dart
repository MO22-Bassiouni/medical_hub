import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../manager_dark/setings_cubit/setings_cubit.dart';
import '../../../manager_dark/setings_states/seting_states.dart';
import 'OrderDetailsScreen.dart';

class NearbyPharmaciesScreen extends StatefulWidget {
  final int medicinesPrice;
  const NearbyPharmaciesScreen({super.key, required this.medicinesPrice});
  @override
  State<NearbyPharmaciesScreen> createState() => _NearbyPharmaciesScreenState();
}

class _NearbyPharmaciesScreenState extends State<NearbyPharmaciesScreen> {
  int? _selectedPharmacyIndex;
  
  final List<Map<String, dynamic>> pharmaciesEn = [
    {
      'name': 'Blue El-Shorouk',
      'rating': 4,
      'deliveryFee': 20,
      'image': 'assets/logo/Blue El-Shorouk .png',
    },
    {
      'name': 'Al-Ansari Jannah Mall',
      'rating': 4,
      'deliveryFee': 30,
      'image': 'assets/logo/Al-Ansari jannah Mail.png',
    },
  ];

  final List<Map<String, dynamic>> pharmaciesAr = [
    {
      'name': 'بلو الشروق',
      'rating': 4,
      'deliveryFee': 20,
      'image': 'assets/logo/Blue El-Shorouk .png',
    },
    {
      'name': 'الأنصاري جنة مول',
      'rating': 4,
      'deliveryFee': 30,
      'image': 'assets/logo/Al-Ansari jannah Mail.png',
    },
  ];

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
        Color borderColor = isDark ? Colors.white10 : Colors.blue.shade50;

        final pharmacies = isArabic ? pharmaciesAr : pharmaciesEn;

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
              isArabic 
                  ? '${pharmacies.length} صيدليات قريبة' 
                  : '${pharmacies.length} pharmacies nearby',
              style: TextStyle(
                color: textColor,
                fontWeight: FontWeight.bold,
                fontSize: 16,
              ),
            ),
          ),
          body: Column(
            children: [
              _buildDeliveryHeader(isDark, textColor, isArabic),
              const SizedBox(height: 10),
              Expanded(
                child: ListView.builder(
                  itemCount: pharmacies.length,
                  itemBuilder: (context, index) {
                    final pharmacy = pharmacies[index];
                    final bool isSelected = _selectedPharmacyIndex == index;
                    final int currentTotal =
                        widget.medicinesPrice +
                        (pharmacy['deliveryFee'] as int);
                    return Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 20,
                        vertical: 10,
                      ),
                      child: InkWell(
                        onTap: () =>
                            setState(() => _selectedPharmacyIndex = index),
                        child: Container(
                          padding: const EdgeInsets.all(15),
                          decoration: BoxDecoration(
                            color: cardColor,
                            borderRadius: BorderRadius.circular(15),
                            border: Border.all(
                              color: isSelected
                                  ? const Color(0xFF5D8AA8)
                                  : borderColor,
                              width: isSelected ? 2 : 1,
                            ),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withOpacity(
                                  isDark ? 0.3 : 0.05,
                                ),
                                blurRadius: 10,
                              ),
                            ],
                          ),
                          child: Column(
                            children: [
                              _buildPharmacyRow(pharmacy, textColor, isArabic),
                              const SizedBox(height: 15),
                              Row(
                                children: [
                                  Expanded(
                                    flex: 2,
                                    child: Container(
                                      padding: const EdgeInsets.all(12),
                                      decoration: BoxDecoration(
                                        color: isDark
                                            ? const Color(
                                                0xFF5D8AA8,
                                              ).withOpacity(0.2)
                                            : const Color(
                                                0xFFBDD4E7,
                                              ).withOpacity(0.4),
                                        borderRadius: BorderRadius.circular(8),
                                      ),
                                      child: Center(
                                        child: Text(
                                          isArabic 
                                              ? 'الإجمالي: $currentTotal ج.م' 
                                              : 'Total: $currentTotal EGP',
                                          style: TextStyle(
                                            fontSize: 12,
                                            fontWeight: FontWeight.bold,
                                            color: textColor,
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                  const SizedBox(width: 10),
                                  Expanded(
                                    child: ElevatedButton(
                                      onPressed: isSelected
                                          ? () {
                                              Navigator.push(
                                                context,
                                                MaterialPageRoute(
                                                  builder: (context) =>
                                                      OrderDetailsScreen(
                                                        medicinePrice: widget
                                                            .medicinesPrice,
                                                        deliveryFee:
                                                            pharmacy['deliveryFee'],
                                                      ),
                                                ),
                                              );
                                            }
                                          : null,
                                      style: ElevatedButton.styleFrom(
                                        backgroundColor: isSelected
                                            ? const Color(0xFF5D8AA8)
                                            : (isDark
                                                  ? Colors.grey.shade800
                                                  : Colors.grey.shade300),
                                        shape: RoundedRectangleBorder(
                                          borderRadius: BorderRadius.circular(
                                            8,
                                          ),
                                        ),
                                        elevation: 0,
                                      ),
                                      child: Text(
                                        isArabic ? 'التالي' : 'Next',
                                        style: const TextStyle(
                                          color: Colors.white,
                                          fontSize: 12,
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildDeliveryHeader(bool isDark, Color textColor, bool isArabic) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 10),
      decoration: BoxDecoration(
        border: Border(
          bottom: BorderSide(
            color: isDark ? Colors.white10 : Colors.blue.shade50,
          ),
        ),
      ),
      child: Column(
        children: [
          Text(
            isArabic ? 'التوصيل إلى' : 'Delivery to',
            style: const TextStyle(color: Color(0xFF5D8AA8), fontSize: 12),
          ),
          Text(
            isArabic ? 'القاهرة، الشروق' : 'Cairo , El-Shorouk',
            style: TextStyle(fontWeight: FontWeight.bold, color: textColor),
          ),
        ],
      ),
    );
  }

  Widget _buildPharmacyRow(Map<String, dynamic> pharmacy, Color textColor, bool isArabic) {
    return Row(
      children: [
        Image.asset(
          pharmacy['image'],
          width: 80,
          height: 80,
          fit: BoxFit.contain,
        ),
        const SizedBox(width: 15),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                pharmacy['name'],
                style: TextStyle(fontWeight: FontWeight.bold, color: textColor),
              ),
              Row(
                children: List.generate(
                  5,
                  (i) => Icon(
                    Icons.star,
                    size: 20,
                    color: i < pharmacy['rating'] ? Colors.orange : Colors.grey,
                  ),
                ),
              ),
              Row(
                children: [
                  const Icon(Icons.delivery_dining, color: Color(0xFF5D8AA8)),
                  const SizedBox(width: 3),
                  Text(
                    isArabic ? '${pharmacy['deliveryFee']} ج.م ' : '${pharmacy['deliveryFee']} EGP ',
                    style: TextStyle(fontSize: 12, color: textColor),
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }
}
