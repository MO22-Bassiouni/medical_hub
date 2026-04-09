import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../manager_dark/setings_cubit/setings_cubit.dart';
import '../../../manager_dark/setings_states/seting_states.dart';
import 'NearbyPharmaciesScreen.dart';

class RequestListScreen extends StatefulWidget {
  final List<Map<String, dynamic>> cartItems;
  const RequestListScreen({super.key, required this.cartItems});
  @override
  State<RequestListScreen> createState() => _RequestListScreenState();
}

class _RequestListScreenState extends State<RequestListScreen> {
  late List<Map<String, dynamic>> localCartItems;
  @override
  void initState() {
    super.initState();
    localCartItems = widget.cartItems.map((item) {
      return {...item, 'quantity': 1};
    }).toList();
  }

  int _calculateMedicinesTotal() {
    double total = 0;
    for (var item in localCartItems) {
      total += (double.parse(item['price'].toString()) * item['quantity']);
    }
    return total.toInt();
  }

  void _increaseQuantity(int index) {
    setState(() {
      localCartItems[index]['quantity']++;
    });
  }

  void _removeItem(int index) {
    setState(() {
      localCartItems.removeAt(index);
    });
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
        Color shadowColor = isDark
            ? Colors.black.withOpacity(0.3)
            : Colors.blue.withOpacity(0.1);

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
              isArabic ? 'قائمة الطلبات' : 'Request List',
              style: TextStyle(color: textColor, fontWeight: FontWeight.bold),
            ),
          ),
          body: Column(
            children: [
              const SizedBox(height: 10),
              Expanded(
                child: localCartItems.isEmpty
                    ? Center(
                        child: Text(
                          isArabic ? "قائمة طلباتك فارغة" : "Your list is empty",
                          style: TextStyle(color: textColor),
                        ),
                      )
                    : ListView.builder(
                        itemCount: localCartItems.length,
                        itemBuilder: (context, index) {
                          final item = localCartItems[index];
                          return Padding(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 20,
                              vertical: 10,
                            ),
                            child: Container(
                              padding: const EdgeInsets.all(15),
                              decoration: BoxDecoration(
                                color: cardColor,
                                borderRadius: BorderRadius.circular(15),
                                boxShadow: [
                                  BoxShadow(
                                    color: shadowColor,
                                    blurRadius: 10,
                                    spreadRadius: 2,
                                  ),
                                ],
                              ),
                              child: Row(
                                children: [
                                  Image.asset(
                                    item['image'],
                                    height: 90,
                                    width: 90,
                                    fit: BoxFit.contain,
                                  ),
                                  const SizedBox(width: 15),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          item['name'],
                                          style: TextStyle(
                                            fontSize: 13,
                                            fontWeight: FontWeight.bold,
                                            color: textColor,
                                          ),
                                        ),
                                        const SizedBox(height: 5),
                                        Text(
                                          isArabic ? "${item['price']} ج.م" : "${item['price']} EGP",
                                          style: const TextStyle(
                                            color: Color(0xFF5D8AA8),
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),
                                        const SizedBox(height: 10),
                                        Row(
                                          children: [
                                            GestureDetector(
                                              onTap: () =>
                                                  _increaseQuantity(index),
                                              child: const Icon(
                                                Icons.add_circle_outline,
                                                color: Color(0xFF5D8AA8),
                                              ),
                                            ),
                                            const SizedBox(width: 15),
                                            Text(
                                              "${item['quantity']}",
                                              style: TextStyle(
                                                fontSize: 16,
                                                color: textColor,
                                              ),
                                            ),
                                            const SizedBox(width: 15),
                                            GestureDetector(
                                              onTap: () => _removeItem(index),
                                              child: const Icon(
                                                Icons.delete_outline,
                                                color: Color(0xFF5D8AA8),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          );
                        },
                      ),
              ),
              SafeArea(
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: SizedBox(
                    width: double.infinity,
                    height: 55,
                    child: ElevatedButton(
                      onPressed: localCartItems.isEmpty
                          ? null
                          : () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => NearbyPharmaciesScreen(
                                    medicinesPrice: _calculateMedicinesTotal(),
                                  ),
                                ),
                              );
                            },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF5D8AA8),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      child: Text(
                        isArabic ? 'اختر الصيدلية' : 'Choose the pharmacy',
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
