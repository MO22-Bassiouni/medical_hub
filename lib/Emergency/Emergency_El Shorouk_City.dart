import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:geolocator/geolocator.dart';
import 'package:geocoding/geocoding.dart';
import 'package:mwdical_hub/Emergency/request_status.dart';
import '../manager_dark/setings_cubit/setings_cubit.dart';
import '../manager_dark/setings_states/seting_states.dart';
import 'emergency_dialog.dart';

class EmergencyPage extends StatefulWidget {
  const EmergencyPage({
    super.key,
    required String areaName,
    required specialtyName,
  });

  @override
  State<EmergencyPage> createState() => _EmergencyPageState();
}

class _EmergencyPageState extends State<EmergencyPage> {
  String _currentAddress = "El Shorouk City";

  @override
  void initState() {
    super.initState();
    _getAddress();
  }

  Future<void> _getAddress() async {
    bool serviceEnabled;
    LocationPermission permission;

    serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      setState(() => _currentAddress = "Location Services Disabled");
      return;
    }

    permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        setState(() => _currentAddress = "Permission Denied");
        return;
      }
    }

    try {
      Position position = await Geolocator.getCurrentPosition();
      List<Placemark> placemarks = await placemarkFromCoordinates(
        position.latitude,
        position.longitude,
      );

      if (placemarks.isNotEmpty) {
        Placemark place = placemarks[0];
        setState(() {
          _currentAddress = "${place.locality}, ${place.country}";
        });
      }
    } catch (e) {
      setState(() => _currentAddress = "Error getting location");
    }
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
        Color subTextColor = isDark ? Colors.white70 : Colors.grey[800]!;

        return Scaffold(
          backgroundColor: bgColor,
          appBar: AppBar(
            backgroundColor: bgColor,
            elevation: 0,
            scrolledUnderElevation: 0,
            leading: IconButton(
              icon: Icon(Icons.arrow_back, color: textColor),
              onPressed: () {
                Navigator.of(context).pop();
              },
            ),
            title: Text(
              _currentAddress,
              style: TextStyle(
                color: textColor,
                fontWeight: FontWeight.bold,
                fontSize: 18,
              ),
            ),
          ),
          body: Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: 24.0,
              vertical: 16.0,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  isArabic ? 'المساعدة في حالات الطوارئ' : 'Emergency Assistance',
                  style: const TextStyle(
                    color: Color(0xFFD32F2F),
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  isArabic 
                      ? 'اتصل بالإسعاف فوراً أو اطلب الدعم في حالات الطوارئ.'
                      : 'Call an ambulance immediately or request emergency support.',
                  style: const TextStyle(
                    color: Color(0xFF5C92B1),
                    fontSize: 13,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const SizedBox(height: 40),

                _buildEmergencyCard(
                  title: isArabic ? 'طلب سيارة إسعاف' : 'Request Ambulance',
                  subtitle: isArabic ? 'أرسل طلباً طارئاً لسيارة إسعاف.' : 'Send an emergency request for an ambulance.',
                  buttonText: isArabic ? 'اطلب الآن' : 'Request Now',
                  buttonColor: const Color(0xFFD32F2F),
                  isDark: isDark,
                  cardColor: cardColor,
                  textColor: textColor,
                  subTextColor: subTextColor,
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const RequestStatusPage(),
                      ),
                    );
                  },
                ),

                const SizedBox(height: 60),

                _buildEmergencyCard(
                  title: isArabic ? 'الاتصال برقم الطوارئ' : 'Call Emergency Number',
                  subtitle: isArabic ? 'أرسل طلباً طارئاً لسيارة إسعاف.' : 'Send an emergency request for an ambulance.',
                  buttonText: isArabic ? 'اتصل بـ 123' : 'Call 123',
                  buttonColor: const Color(0xFF5386A6),
                  icon: Icons.phone_outlined,
                  isDark: isDark,
                  cardColor: cardColor,
                  textColor: textColor,
                  subTextColor: subTextColor,
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const EmergencyCallPage(),
                      ),
                    );
                  },
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildEmergencyCard({
    required String title,
    required String subtitle,
    required String buttonText,
    required Color buttonColor,
    required bool isDark,
    required Color cardColor,
    required Color textColor,
    required Color subTextColor,
    IconData? icon,
    String? svgPath,
    required VoidCallback onPressed,
  }) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: cardColor,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(isDark ? 0.3 : 0.05),
            spreadRadius: 0,
            blurRadius: 20,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: textColor,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            subtitle,
            style: TextStyle(fontSize: 14, color: subTextColor, height: 1.4),
          ),
          const SizedBox(height: 24),
          SizedBox(
            width: double.infinity,
            height: 56,
            child: ElevatedButton(
              onPressed: onPressed,
              style: ElevatedButton.styleFrom(
                backgroundColor: buttonColor,
                foregroundColor: Colors.white,
                elevation: 0,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(28),
                ),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  if (svgPath != null) ...[
                    SvgPicture.asset(
                      svgPath,
                      width: 20,
                      height: 20,
                      colorFilter: const ColorFilter.mode(
                        Colors.white,
                        BlendMode.srcIn,
                      ),
                    ),
                    const SizedBox(width: 10),
                  ] else if (icon != null) ...[
                    Icon(icon, size: 22, color: Colors.white),
                    const SizedBox(width: 10),
                  ],
                  Text(
                    buttonText,
                    style: const TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
