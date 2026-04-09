import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../manager_dark/setings_cubit/setings_cubit.dart';
import '../../../manager_dark/setings_states/seting_states.dart';
import 'RequestListScreen.dart';

class ProductScreen extends StatefulWidget {
  const ProductScreen({super.key});
  @override
  State<ProductScreen> createState() => _ProductScreenState();
}

class _ProductScreenState extends State<ProductScreen> {
  int totalPrice = 0;
  List<Map<String, dynamic>> selectedProducts = [];
  
  final List<Map<String, dynamic>> productsEn = const [
    {
      'id': '1',
      'name': 'Adult replacement mask for inhalation device',
      'price': 25,
      'image': 'assets/logo/Adult replacement mask for inhalation device .png',
    },
    {
      'id': '2',
      'name': "Children's replacement mask for inhaler",
      'price': 20,
      'image': 'assets/logo/Children is replacement mask fr inhaler.png',
    },
    {
      'id': '3',
      'name': 'Garnier Hand Sanitizer 60 ml',
      'price': 80,
      'image': 'assets/logo/Garnier Hand Sanitizer 60 ml .png',
    },
    {
      'id': '4',
      'name': 'MediL steam inhaler',
      'price': 900,
      'image': 'assets/logo/Medil steam inhaler.png',
    },
    {
      'id': '5',
      'name': 'Eva Antibacterial Gel 70% Alcohol 350 ml',
      'price': 135,
      'image': 'assets/logo/Eva Antibacterial Gel 70% Alcohol 350 ml.png',
    },
    {
      'id': '6',
      'name': 'Dr. Rashel Face Mask with Vitamin C Extract - 25g',
      'price': 80,
      'image':
          'assets/logo/DR. Rashel face mask with Vitamin C Extract - 25g.png',
    },
  ];

  final List<Map<String, dynamic>> productsAr = const [
    {
      'id': '1',
      'name': 'قناع استنشاق بديل للبالغين لجهاز الاستنشاق',
      'price': 25,
      'image': 'assets/logo/Adult replacement mask for inhalation device .png',
    },
    {
      'id': '2',
      'name': "قناع استنشاق بديل للأطفال لجهاز الاستنشاق",
      'price': 20,
      'image': 'assets/logo/Children is replacement mask fr inhaler.png',
    },
    {
      'id': '3',
      'name': 'جارنييه معقم لليدين 60 مل',
      'price': 80,
      'image': 'assets/logo/Garnier Hand Sanitizer 60 ml .png',
    },
    {
      'id': '4',
      'name': 'جهاز استنشاق بخار ميديل',
      'price': 900,
      'image': 'assets/logo/Medil steam inhaler.png',
    },
    {
      'id': '5',
      'name': 'إيفا جل مضاد للبكتيريا 70% كحول 350 مل',
      'price': 135,
      'image': 'assets/logo/Eva Antibacterial Gel 70% Alcohol 350 ml.png',
    },
    {
      'id': '6',
      'name': 'دكتور راشيل قناع للوجه بخلاصة فيتامين سي - 25 جم',
      'price': 80,
      'image':
          'assets/logo/DR. Rashel face mask with Vitamin C Extract - 25g.png',
    },
  ];

  void _toggleCart(Map<String, dynamic> product) {
    setState(() {
      if (!selectedProducts.any((item) => item['id'] == product['id'])) {
        selectedProducts.add(product);
        totalPrice += (product['price'] as int);
      } else {
        selectedProducts.removeWhere((item) => item['id'] == product['id']);
        totalPrice -= (product['price'] as int);
      }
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
        Color borderColor = isDark
            ? Colors.white10
            : const Color(0xFFBDD4E7).withOpacity(0.5);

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
              _buildSearchField(isDark, textColor, isArabic),
              Expanded(
                child: GridView.builder(
                  itemCount: products.length,
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    childAspectRatio: 0.82,
                  ),
                  itemBuilder: (context, index) {
                    final product = products[index];
                    final bool isSelected = selectedProducts.any(
                      (item) => item['id'] == product['id'],
                    );
                    return Container(
                      decoration: BoxDecoration(
                        border: Border.all(color: borderColor, width: 0.5),
                      ),
                      child: Column(
                        children: [
                          const SizedBox(height: 15),
                          _buildProductHeader(product, isArabic),
                          const SizedBox(height: 10),
                          _buildProductTitle(product['name']!, textColor),
                          const Spacer(),
                          Padding(
                            padding: const EdgeInsets.only(bottom: 12),
                            child: ElevatedButton(
                              onPressed: () => _toggleCart(product),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: isSelected
                                    ? const Color(0xFF0D1B3E)
                                    : const Color(0xFF5D8AA8),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                elevation: isSelected ? 5 : 0,
                              ),
                              child: Text(
                                isSelected 
                                    ? (isArabic ? 'تمت الإضافة ✓' : 'Added ✓') 
                                    : (isArabic ? 'إضافة' : 'Add'),
                                style: const TextStyle(color: Colors.white),
                              ),
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
          bottomNavigationBar: _buildBottomNav(context, isDark, isArabic),
        );
      },
    );
  }

  Widget _buildSearchField(bool isDark, Color textColor, bool isArabic) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      child: Container(
        height: 50,
        decoration: BoxDecoration(
          color: isDark
              ? const Color(0xFF1E1E1E)
              : const Color(0xFFBDD4E7).withOpacity(0.6),
          borderRadius: BorderRadius.circular(8),
        ),
        child: TextField(
          style: TextStyle(color: textColor),
          decoration: InputDecoration(
            prefixIcon: const Icon(Icons.search, color: Color(0xFF5D8AA8)),
            hintText: isArabic ? 'ابحث حسب الفئة' : 'Search by category',
            hintStyle: const TextStyle(color: Colors.grey),
            border: InputBorder.none,
          ),
        ),
      ),
    );
  }

  Widget _buildProductHeader(Map<String, dynamic> product, bool isArabic) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            isArabic ? '${product['price']} ج.م' : '${product['price']} EGP',
            style: const TextStyle(
              color: Color(0xFF5D8AA8),
              fontWeight: FontWeight.bold,
            ),
          ),
          Image.asset(
            product['image']!,
            height: 130,
            width: 130,
            fit: BoxFit.contain,
          ),
        ],
      ),
    );
  }

  Widget _buildProductTitle(String name, Color textColor) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8),
      child: Text(
        name,
        textAlign: TextAlign.center,
        maxLines: 2,
        style: TextStyle(fontSize: 11, color: textColor),
      ),
    );
  }

  Widget _buildBottomNav(BuildContext context, bool isDark, bool isArabic) {
    return SafeArea(
      child: Container(
        height: 80,
        padding: const EdgeInsets.all(15),
        decoration: BoxDecoration(
          color: isDark ? const Color(0xFF121212) : Colors.white,
          border: Border(
            top: BorderSide(
              color: isDark ? Colors.white12 : Colors.black12,
              width: 0.5,
            ),
          ),
        ),
        child: Container(
          decoration: BoxDecoration(
            color: const Color(0xFF5D8AA8),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              Text(
                selectedProducts.isEmpty
                    ? (isArabic ? 'لم يتم اختيار منتجات' : 'No products selected')
                    : (isArabic 
                        ? '${selectedProducts.length} منتج - $totalPrice ج.م'
                        : '${selectedProducts.length} product${selectedProducts.length > 1 ? 's' : ''} - $totalPrice EGP'),
                style: const TextStyle(color: Colors.white),
              ),
              const VerticalDivider(
                color: Colors.white54,
                indent: 15,
                endIndent: 15,
              ),
              InkWell(
                onTap: selectedProducts.isEmpty
                    ? null
                    : () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) =>
                                RequestListScreen(cartItems: selectedProducts),
                          ),
                        );
                      },
                child: Text(
                  isArabic ? 'قائمة الطلبات' : 'Request List',
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
