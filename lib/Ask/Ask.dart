import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../manager_dark/setings_cubit/setings_cubit.dart';
import '../manager_dark/setings_states/seting_states.dart';

class AskDoctorScreen extends StatefulWidget {
  const AskDoctorScreen({super.key});

  @override
  State<AskDoctorScreen> createState() => _AskDoctorScreenState();
}

class _AskDoctorScreenState extends State<AskDoctorScreen> {
  int selectedIndex = 0;
  String searchQuery = "";

  final TextEditingController searchController = TextEditingController();

  final List<String> categoriesEn = ["All", "Heart", "Bone", "Teeth", "Eye"];
  final List<String> categoriesAr = ["الكل", "القلب", "العظام", "الأسنان", "العيون"];

  final List<Map<String, String>> faqList = [
    {
      "categoryEn": "Eye",
      "categoryAr": "العيون",
      "questionEn": "What are the causes of persistent eye redness?",
      "questionAr": "ما هي أسباب احمرار العين المستمر؟",
      "answerEn": "Redness can be due to inflammation, allergy, dryness, or strain. It is recommended to see an eye specialist if it lasts more than 48 hours.",
      "answerAr": "يمكن أن يكون الاحمرار بسبب الالتهاب أو الحساسية أو الجفاف أو الإجهاد. يُنصح بمراجعة اختصاصي عيون إذا استمر لأكثر من 48 ساعة.",
      "doctorEn": "Dr. Sara Ahmed - Ophthalmologist",
      "doctorAr": "د. سارة أحمد - أخصائية عيون",
    },
    {
      "categoryEn": "Bone",
      "categoryAr": "العظام",
      "questionEn": "How do I deal with knee pain while walking?",
      "questionAr": "كيف أتعامل مع آلام الركبة أثناء المشي؟",
      "answerEn": "Rest, reducing weight on the joint, strengthening exercises, and consulting an orthopedic specialist can help improve symptoms.",
      "answerAr": "الراحة، وتقليل الوزن على المفصل، وتقوية العضلات، واستشارة أخصائي عظام يمكن أن تساعد في تحسين الأعراض.",
      "doctorEn": "Dr. Karim Hussein - Orthopedic Surgery",
      "doctorAr": "د. كريم حسين - جراحة العظام",
    },
    {
      "categoryEn": "Teeth",
      "categoryAr": "الأسنان",
      "questionEn": "What causes tooth sensitivity?",
      "questionAr": "ما الذي يسبب حساسية الأسنان؟",
      "answerEn": "Enamel erosion, exposed roots, or cavities may cause sensitivity. Use special toothpaste and visit your dentist.",
      "answerAr": "قد يؤدي تآكل المينا أو الجذور المكشوفة أو التسوس إلى الحساسية. استخدم معجون أسنان خاصاً وقم بزيارة طبيب الأسنان.",
      "doctorEn": "Dr. Nawal Samir - Dentist",
      "doctorAr": "د. نوال سمير - طبيبة أسنان",
    },
    {
      "categoryEn": "Heart",
      "categoryAr": "القلب",
      "questionEn": "What are the symptoms of high blood pressure?",
      "questionAr": "ما هي أعراض ارتفاع ضغط الدم؟",
      "answerEn": "It may not show clear symptoms, but can include headaches or dizziness. Regular monitoring is recommended.",
      "answerAr": "قد لا تظهر أعراض واضحة، ولكن يمكن أن تشمل الصداع أو الدوخة. يوصى بالمراقبة المنتظمة.",
      "doctorEn": "Dr. Ahmed Ali - Cardiologist",
      "doctorAr": "د. أحمد علي - أخصائي أمراض القلب",
    },
  ];

  List<Map<String, String>> getFilteredList(bool isArabic) {
    return faqList.where((item) {
      final categories = isArabic ? categoriesAr : categoriesEn;
      final categoryKey = isArabic ? "categoryAr" : "categoryEn";
      final questionKey = isArabic ? "questionAr" : "questionEn";

      final matchesCategory = selectedIndex == 0
          ? true
          : item[categoryKey] == categories[selectedIndex];

      final matchesSearch = item[questionKey]!.toLowerCase().contains(
            searchQuery.toLowerCase(),
          );

      return matchesCategory && matchesSearch;
    }).toList();
  }

  void performSearch() {
    setState(() {
      searchQuery = searchController.text;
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
        Color cardColor = isDark ? const Color(0xFF1E1E1E) : Colors.white;
        Color textColor = isDark ? Colors.white : Colors.black;
        Color subTextColor = isDark ? Colors.white70 : const Color(0xFF374151);

        final categories = isArabic ? categoriesAr : categoriesEn;
        final filteredList = getFilteredList(isArabic);

        return Scaffold(
          backgroundColor: bgColor,
          appBar: AppBar(
            backgroundColor: bgColor,
            elevation: 0,
            leading: IconButton(
              icon: Icon(Icons.arrow_back, color: textColor),
              onPressed: () {
                Navigator.pop(context);
              },
            ),
            title: Text(
              isArabic ? "اسأل طبيباً" : "Ask a Doctor",
              style: TextStyle(color: textColor, fontWeight: FontWeight.w600),
            ),
          ),
          body: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Column(
              children: [
                const SizedBox(height: 10),
                Text(
                  isArabic ? "الأسئلة الشائعة" : "FAQ",
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: textColor,
                  ),
                ),
                const SizedBox(height: 5),
                Text(
                  isArabic
                      ? "تصفح الأسئلة الشائعة وإجابات الأطباء بسرعة"
                      : "Quickly browse frequently asked questions\nand doctor's answers",
                  textAlign: TextAlign.center,
                  style: const TextStyle(fontSize: 12, color: Color(0xff6B9BC3)),
                ),
                const SizedBox(height: 18),

                /// 🔍 Search Bar
                Row(
                  children: [
                    Expanded(
                      child: Container(
                        height: 48,
                        decoration: BoxDecoration(
                          color: const Color(0xFFB3CFE5),
                          borderRadius: BorderRadius.circular(14),
                          border: Border.all(
                            color: Colors.black.withOpacity(0.1),
                            width: 1,
                          ),
                        ),
                        padding: const EdgeInsets.symmetric(horizontal: 12),
                        child: TextField(
                          controller: searchController,
                          onChanged: (value) {
                            performSearch();
                          },
                          style: const TextStyle(color: Color(0xff1F2937)),
                          decoration: InputDecoration(
                            hintText: isArabic ? "ابحث عن سؤالك" : "Search for your question",
                            hintStyle: const TextStyle(color: Color(0xff9CA3AF)),
                            border: InputBorder.none,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 10),
                    GestureDetector(
                      onTap: performSearch,
                      child: Container(
                        height: 48,
                        padding: const EdgeInsets.symmetric(horizontal: 20),
                        decoration: BoxDecoration(
                          color: const Color(0xFF4A7FA7),
                          borderRadius: BorderRadius.circular(14),
                        ),
                        child: Center(
                          child: Text(
                            isArabic ? "بحث" : "Search",
                            style: const TextStyle(
                              color: Colors.black,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 18),

                /// 🏷 Categories
                SizedBox(
                  height: 42,
                  child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    itemCount: categories.length,
                    itemBuilder: (context, index) {
                      final isSelected = selectedIndex == index;

                      return GestureDetector(
                        onTap: () {
                          setState(() {
                            selectedIndex = index;
                          });
                        },
                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 200),
                          margin: const EdgeInsets.only(right: 10),
                          padding: const EdgeInsets.symmetric(horizontal: 22),
                          decoration: BoxDecoration(
                            color: isSelected
                                ? const Color(0xFF4A7FA7)
                                : cardColor,
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(
                              color: isSelected
                                  ? Colors.transparent
                                  : textColor.withOpacity(0.1),
                            ),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withOpacity(0.05),
                                blurRadius: 4,
                                offset: const Offset(0, 2),
                              ),
                            ],
                          ),
                          child: Center(
                            child: Text(
                              categories[index],
                              style: TextStyle(
                                color: isSelected ? Colors.black : textColor,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                ),

                const SizedBox(height: 20),

                /// 📋 FAQ List
                Expanded(
                  child: filteredList.isEmpty
                      ? Center(
                          child: Text(
                            isArabic ? "لم يتم العثور على نتائج" : "No results found",
                            style: const TextStyle(color: Color(0xff9CA3AF)),
                          ),
                        )
                      : ListView.builder(
                          itemCount: filteredList.length,
                          itemBuilder: (context, index) {
                            final item = filteredList[index];

                            return Container(
                              margin: const EdgeInsets.only(bottom: 21),
                              padding: const EdgeInsets.all(18),
                              decoration: BoxDecoration(
                                color: cardColor,
                                borderRadius: BorderRadius.circular(15),
                                border: Border.all(
                                  color: textColor.withOpacity(0.1),
                                  width: 1,
                                ),
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.black.withOpacity(0.05),
                                    blurRadius: 10,
                                    offset: const Offset(0, 4),
                                  ),
                                ],
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    item[isArabic ? "questionAr" : "questionEn"]!,
                                    style: const TextStyle(
                                      fontWeight: FontWeight.bold,
                                      fontSize: 16,
                                      color: Color(0xFF4A7FA7),
                                    ),
                                  ),
                                  const SizedBox(height: 8),
                                  Text(
                                    item[isArabic ? "answerAr" : "answerEn"]!,
                                    style: TextStyle(
                                      fontSize: 14,
                                      fontWeight: FontWeight.w400,
                                      color: subTextColor,
                                      height: 1.4,
                                    ),
                                  ),
                                  const SizedBox(height: 16),
                                  Row(
                                    children: [
                                      Container(
                                        padding: const EdgeInsets.symmetric(
                                          horizontal: 18,
                                          vertical: 8,
                                        ),
                                        decoration: BoxDecoration(
                                          color: const Color(0xFFB3CFE5),
                                          borderRadius: BorderRadius.circular(
                                            12,
                                          ),
                                          border: Border.all(
                                            color: Colors.black12,
                                          ),
                                        ),
                                        child: Text(
                                          item[isArabic ? "categoryAr" : "categoryEn"]!,
                                          style: const TextStyle(
                                            fontSize: 13,
                                            color: Colors.black,
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),
                                      ),
                                      const SizedBox(width: 10),
                                      Expanded(
                                        child: Text(
                                          "— ${item[isArabic ? "doctorAr" : "doctorEn"]!}",
                                          style: const TextStyle(
                                            fontSize: 12,
                                            color: Color(0xFF6B9BC3),
                                          ),
                                          overflow: TextOverflow.ellipsis,
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            );
                          },
                        ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
