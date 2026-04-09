import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../manager_dark/setings_cubit/setings_cubit.dart';
import '../manager_dark/setings_states/seting_states.dart';
import 'Emergency_El Shorouk_City.dart';

class Emergency_CAIRO extends StatefulWidget {
  final String cityName;
  const Emergency_CAIRO({super.key, required this.cityName});

  @override
  State<Emergency_CAIRO> createState() => _CairoState();
}

class _CairoState extends State<Emergency_CAIRO> {
  final TextEditingController _searchController = TextEditingController();
  
  final List<String> _allAreasEn = [
    'Nasr City',
    'Heliopolis',
    'Nozha',
    'Sheraton',
    'Ain Shams',
    'Zamalek',
    'El Shorouk City',
    'Madinty',
    'El Rehab',
  ];

  final List<String> _allAreasAr = [
    'مدينة نصر',
    'مصر الجديدة',
    'النزهة',
    'شيراتون',
    'عين شمس',
    'الزمالك',
    'مدينة الشروق',
    'مدينتي',
    'الرحاب',
  ];

  @override
  void initState() {
    super.initState();
    _searchController.addListener(_filterAreas);
  }

  void _filterAreas() {
    setState(() {});
  }

  List<String> _getFilteredAreas(bool isArabic) {
    final allAreas = isArabic ? _allAreasAr : _allAreasEn;
    final query = _searchController.text.toLowerCase();
    if (query.isEmpty) return allAreas;
    return allAreas
        .where((area) => area.toLowerCase().contains(query))
        .toList();
  }

  @override
  void dispose() {
    _searchController.dispose();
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
        Color searchBarColor = isDark
            ? const Color(0xFF1E1E1E)
            : const Color(0xFFF1F6FA);
        Color dividerColor = isDark ? Colors.white24 : Colors.grey[300]!;

        final filteredAreas = _getFilteredAreas(isArabic);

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
              widget.cityName,
              style: TextStyle(
                color: textColor,
                fontSize: 24,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
          body: Column(
            children: [
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: Container(
                  decoration: BoxDecoration(
                    color: searchBarColor,
                    borderRadius: BorderRadius.circular(20),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(isDark ? 0.3 : 0.1),
                        spreadRadius: 2,
                        blurRadius: 8,
                        offset: const Offset(0, 3),
                      ),
                    ],
                  ),
                  child: TextField(
                    controller: _searchController,
                    style: TextStyle(color: textColor),
                    decoration: InputDecoration(
                      hintText: isArabic ? "ابحث عن المنطقة" : "Search area",
                      hintStyle: TextStyle(color: textColor.withOpacity(0.5)),
                      prefixIcon: const Icon(
                        Icons.search,
                        color: Color(0xFF4A789C),
                      ),
                      filled: true,
                      fillColor: Colors.transparent,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(25),
                        borderSide: BorderSide.none,
                      ),
                    ),
                  ),
                ),
              ),
              Expanded(
                child: filteredAreas.isEmpty
                    ? Center(
                        child: Text(
                          isArabic ? "لم يتم العثور على مناطق" : "No areas found",
                          style: TextStyle(color: textColor),
                        ),
                      )
                    : ListView.separated(
                        itemCount: filteredAreas.length,
                        separatorBuilder: (context, index) =>
                            Divider(height: 23, color: dividerColor),
                        itemBuilder: (context, index) {
                          return ListTile(
                            title: Text(
                              filteredAreas[index],
                              style: TextStyle(fontSize: 17, color: textColor),
                            ),
                            trailing: Icon(
                              Icons.arrow_forward_ios,
                              size: 16,
                              color: textColor,
                            ),
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => EmergencyPage(
                                    areaName: filteredAreas[index],
                                    specialtyName: null,
                                  ),
                                ),
                              );
                            },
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
}
