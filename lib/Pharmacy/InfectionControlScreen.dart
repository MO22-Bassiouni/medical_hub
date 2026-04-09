import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../manager_dark/setings_cubit/setings_cubit.dart';
import '../../../manager_dark/setings_states/seting_states.dart';
import 'ProductScreen.dart';

class InfectionControlScreen extends StatelessWidget {
  const InfectionControlScreen({super.key});
  
  final List<Map<String, String>> productsEn = const [
    {
      'name': 'Adult replacement mask for inhalation device',
      'price': '25 EGP',
      'image': 'assets/logo/Adult replacement mask for inhalation device .png',
    },
    {
      'name': "Children replacement\n mask for inhaler",
      'price': '20 EGP',
      'image': 'assets/logo/Children is replacement mask fr inhaler.png',
    },
    {
      'name': 'Garnier Hand Sanitizer',
      'price': '80 EGP',
      'image': 'assets/logo/Garnier Hand Sanitizer 60 ml .png',
    },
    {
      'name': 'Medil steam inhaler',
      'price': '900 EGP',
      'image': 'assets/logo/Medil steam inhaler.png',
    },
    {
      'name': 'Eva Antibacterial Gel',
      'price': '135 EGP',
      'image': 'assets/logo/Eva Antibacterial Gel 70% Alcohol 350 ml.png',
    },
    {
      'name': 'Dr.Rashel face mask',
      'price': '80 EGP',
      'image':
          'assets/logo/DR. Rashel face mask with Vitamin C Extract - 25g.png',
    },
  ];

  final List<Map<String, String>> productsAr = const [
    {
      'name': 'قناع استنشاق بديل للبالغين لجهاز الاستنشاق',
      'price': '25 ج.م',
      'image': 'assets/logo/Adult replacement mask for inhalation device .png',
    },
    {
      'name': "قناع استنشاق بديل\n للأطفال لجهاز الاستنشاق",
      'price': '20 ج.م',
      'image': 'assets/logo/Children is replacement mask fr inhaler.png',
    },
    {
      'name': 'جارنييه معقم لليدين',
      'price': '80 ج.م',
      'image': 'assets/logo/Garnier Hand Sanitizer 60 ml .png',
    },
    {
      'name': 'جهاز استنشاق بخار ميديل',
      'price': '900 ج.م',
      'image': 'assets/logo/Medil steam inhaler.png',
    },
    {
      'name': 'إيفا جل مضاد للبكتيريا',
      'price': '135 ج.م',
      'image': 'assets/logo/Eva Antibacterial Gel 70% Alcohol 350 ml.png',
    },
    {
      'name': 'دكتور راشيل قناع للوجه',
      'price': '80 ج.م',
      'image':
          'assets/logo/DR. Rashel face mask with Vitamin C Extract - 25g.png',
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
        Color searchBarColor = isDark
            ? const Color(0xFF1E1E1E)
            : const Color(0xFF4A7FA7).withOpacity(0.5);
        Color borderColor = isDark ? Colors.white10 : Colors.blue.shade100;

        final products = isArabic ? productsAr : productsEn;

        return Scaffold(
          backgroundColor: bgColor,
          appBar: AppBar(
            backgroundColor: bgColor,
            elevation: 0,
            leading: IconButton(
              icon: Icon(
                Icons.arrow_back,
                color: isDark ? Colors.white : const Color(0xFF0D1B3E),
              ),
              onPressed: () => Navigator.pop(context),
            ),
            title: Text(
              isArabic ? 'مكافحة العدوى' : 'Infection control',
              style: const TextStyle(
                color: Color(0xFF5D8AA8),
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          body: Column(
            children: [
              Padding(
                padding: const EdgeInsets.all(15),
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 15),
                  decoration: BoxDecoration(
                    color: searchBarColor,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: TextField(
                    style: TextStyle(color: textColor),
                    decoration: InputDecoration(
                      icon: const Icon(Icons.search, color: Color(0xFF4A7FA7)),
                      hintText: isArabic ? 'ابحث حسب الفئة' : 'Search by category',
                      hintStyle: const TextStyle(color: Colors.grey),
                      border: InputBorder.none,
                    ),
                  ),
                ),
              ),
              Expanded(
                child: GridView.builder(
                  itemCount: products.length,
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    childAspectRatio: 0.75,
                  ),
                  itemBuilder: (context, index) {
                    return Container(
                      decoration: BoxDecoration(
                        border: Border.all(color: borderColor, width: 0.5),
                      ),
                      child: Column(
                        children: [
                          const SizedBox(height: 15),
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 10),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  products[index]['price']!,
                                  style: const TextStyle(
                                    color: Color(0xFF5D8AA8),
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                Expanded(
                                  child: Image.asset(
                                    products[index]['image']!,
                                    height: 150,
                                    fit: BoxFit.contain,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(height: 10),
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 5),
                            child: Text(
                              products[index]['name']!,
                              textAlign: TextAlign.center,
                              maxLines: 2,
                              style: TextStyle(fontSize: 14, color: textColor),
                            ),
                          ),
                          const Spacer(),
                          Padding(
                            padding: const EdgeInsets.only(bottom: 5),
                            child: ElevatedButton(
                              onPressed: () {},
                              style: ElevatedButton.styleFrom(
                                backgroundColor: const Color(0xFF5D8AA8),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(10),
                                ),
                              ),
                              child: Text(
                                isArabic ? 'إضافة' : 'Add',
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 13,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ),
              SafeArea(
                child: Container(
                  padding: const EdgeInsets.all(20),
                  child: SizedBox(
                    width: double.infinity,
                    height: 55,
                    child: ElevatedButton(
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const ProductScreen(),
                          ),
                        );
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF5D8AA8),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Icon(Icons.add_shopping_cart, color: Colors.white),
                          const SizedBox(width: 12),
                          Text(
                            isArabic ? 'إضافة إلى العربة' : 'Add to cart',
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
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
