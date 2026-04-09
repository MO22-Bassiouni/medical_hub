import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart' show BlocBuilder, ReadContext;
import '../manager_dark/setings_cubit/setings_cubit.dart';
import '../manager_dark/setings_states/seting_states.dart';
import 'Nearby_hospitals.dart';

class Cairo extends StatefulWidget {
  final String cityName;
  const Cairo({super.key, required this.cityName});

  @override
  State<Cairo> createState() => _CairoState();
}

class _CairoState extends State<Cairo> {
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

  List<String> _filteredAreas = [];

  @override
  void initState() {
    super.initState();
    // Initialize will be done in build or by checking locale, 
    // but for simplicity we can just handle filtering logic inside build or use a getter.
    _searchController.addListener(_filterAreas);
  }

  void _filterAreas() {
    setState(() {}); // Just trigger rebuild to apply filter in build
  }

  List<String> _getFilteredList(bool isArabic) {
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
        Color iconColor = isDark ? Colors.white : Colors.black;

        final filteredAreas = _getFilteredList(isArabic);

        return Scaffold(
          backgroundColor: bgColor,
          appBar: AppBar(
            backgroundColor: bgColor,
            elevation: 0,
            leading: IconButton(
              icon: Icon(Icons.arrow_back, color: iconColor),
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
                    color: const Color(0xFFF1F6FA),
                    borderRadius: BorderRadius.circular(20),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.grey.withOpacity(0.4),
                        spreadRadius: 2,
                        blurRadius: 8,
                        offset: const Offset(0, 3),
                      ),
                    ],
                  ),
                  child: TextField(
                    controller: _searchController,
                    decoration: InputDecoration(
                      hintText: isArabic ? "ابحث عن المنطقة" : "Search area",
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
                            const Divider(height: 23),
                        itemBuilder: (context, index) {
                          return ListTile(
                            title: Text(
                              filteredAreas[index],
                              style: TextStyle(fontSize: 17, color: textColor),
                            ),
                            trailing: Icon(
                              Icons.arrow_forward_ios,
                              size: 16,
                              color: iconColor,
                            ),
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => NearbyHospitals(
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
