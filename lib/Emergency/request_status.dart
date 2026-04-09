import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import 'package:geolocator/geolocator.dart';
import 'package:geocoding/geocoding.dart';
import '../manager_dark/setings_cubit/setings_cubit.dart';
import '../manager_dark/setings_states/seting_states.dart';

class RequestStatusPage extends StatefulWidget {
  const RequestStatusPage({super.key});

  @override
  State<RequestStatusPage> createState() => _RequestStatusPageState();
}

class _RequestStatusPageState extends State<RequestStatusPage> {
  LatLng _currentPosition = const LatLng(30.1181, 31.6171);
  bool _isLoading = true;
  String _currentAddress = "El Shorouk City";
  final MapController _mapController = MapController();

  @override
  void initState() {
    super.initState();
    _determinePosition();
  }

  Future<void> _determinePosition() async {
    bool serviceEnabled;
    LocationPermission permission;

    serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      if (mounted) {
        setState(() {
          _currentAddress = "Location Services Disabled";
          _isLoading = false;
        });
      }
      return;
    }

    permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        if (mounted) {
          setState(() {
            _currentAddress = "Permission Denied";
            _isLoading = false;
          });
        }
        return;
      }
    }

    if (permission == LocationPermission.deniedForever) {
      if (mounted) {
        setState(() {
          _currentAddress = "Location permissions are permanently denied";
          _isLoading = false;
        });
      }
      return;
    }

    try {
      Position? position = await Geolocator.getLastKnownPosition();
      position ??= await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high,
        timeLimit: const Duration(seconds: 10),
      );

      _currentPosition = LatLng(position.latitude, position.longitude);

      try {
        List<Placemark> placemarks = await placemarkFromCoordinates(
          position.latitude,
          position.longitude,
        ).timeout(const Duration(seconds: 5));

        if (placemarks.isNotEmpty) {
          Placemark place = placemarks[0];
          String name =
              place.locality ??
              place.subAdministrativeArea ??
              place.administrativeArea ??
              "Unknown City";
          String country = place.country ?? "";
          _currentAddress = country.isNotEmpty ? "$name, $country" : name;
        } else {
          _currentAddress = "Address not found";
        }
      } catch (e) {
        _currentAddress =
            "Coordinates: ${position.latitude.toStringAsFixed(4)}, ${position.longitude.toStringAsFixed(4)}";
      }

      if (mounted) {
        setState(() => _isLoading = false);
        _mapController.move(_currentPosition, 15.0);
      }
    } catch (e) {
      if (mounted) {
        setState(() {
          _currentAddress = "Location unavailable";
          _isLoading = false;
        });
      }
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
        Color textColor = isDark ? Colors.white : Colors.black;
        Color cardColor = isDark ? const Color(0xFF1E1E1E) : Colors.white;
        Color bannerColor = isDark
            ? const Color(0xFF2C3E50)
            : const Color(0xFFB3CDE0).withOpacity(0.6);
        Color borderColor = isDark ? Colors.white24 : Colors.grey.shade300;
        Color etaBgColor = isDark
            ? const Color(0xFF37474F)
            : const Color(0xFFBDBDBD);

        return Scaffold(
          backgroundColor: bgColor,
          appBar: AppBar(
            backgroundColor: bgColor,
            elevation: 0,
            scrolledUnderElevation: 0,
            leading: IconButton(
              icon: Icon(Icons.arrow_back, color: textColor),
              onPressed: () => Navigator.pop(context),
            ),
            title: Text(
              _currentAddress,
              style: TextStyle(
                color: textColor,
                fontWeight: FontWeight.bold,
                fontSize: 16,
              ),
            ),
          ),
          body: SingleChildScrollView(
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
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 20),

                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.symmetric(
                    vertical: 16,
                    horizontal: 20,
                  ),
                  decoration: BoxDecoration(
                    color: bannerColor,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Column(
                    children: [
                      Text(
                        isArabic ? 'لقد تم إرسال طلب سيارة الإسعاف' : 'Your ambulance request has been',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 15,
                          color: textColor,
                        ),
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            isArabic ? 'بنجاح ' : 'sent successfully ',
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 15,
                              color: textColor,
                            ),
                          ),
                          SvgPicture.asset(
                            'assets/Icon_emergency/Vector (2).svg',
                            width: 18,
                            height: 22,
                            colorFilter: isDark
                                ? const ColorFilter.mode(
                                    Colors.greenAccent,
                                    BlendMode.srcIn,
                                  )
                                : null,
                          ),
                        ],
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 30),
                Text(
                  isArabic ? 'حالة الطلب' : 'Request Status',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: textColor,
                  ),
                ),
                const SizedBox(height: 12),

                Container(
                  decoration: BoxDecoration(
                    color: cardColor,
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: borderColor),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Padding(
                        padding: const EdgeInsets.all(16.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            RichText(
                              text: TextSpan(
                                style: TextStyle(
                                  color: textColor,
                                  fontSize: 14,
                                ),
                                children: [
                                  TextSpan(
                                    text: isArabic ? 'الحالة: ' : 'Status: ',
                                    style: const TextStyle(
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  TextSpan(
                                    text: isArabic ? 'في انتظار تأكيد الإسعاف' : 'Awaiting ambulance confirmation',
                                  ),
                                ],
                              ),
                            ),
                            Text(
                              isArabic ? 'الموظف المختص يراجع طلبك الآن.' : 'A dispatcher is reviewing your request.',
                              style: TextStyle(
                                fontSize: 14,
                                color: isDark ? Colors.white70 : Colors.black87,
                              ),
                            ),
                            const SizedBox(height: 16),
                            RichText(
                              text: TextSpan(
                                style: TextStyle(
                                  color: textColor,
                                  fontSize: 14,
                                ),
                                children: [
                                  TextSpan(
                                    text: isArabic ? 'موقعك: ' : 'your location: ',
                                    style: const TextStyle(
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  TextSpan(text: _currentAddress),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),

                      Container(
                        height: 200,
                        width: double.infinity,
                        clipBehavior: Clip.antiAlias,
                        decoration: BoxDecoration(
                          color: isDark
                              ? const Color(0xFF263238)
                              : const Color(0xFFEEEEEE),
                        ),
                        child: _isLoading
                            ? const Center(child: CircularProgressIndicator())
                            : FlutterMap(
                                mapController: _mapController,
                                options: MapOptions(
                                  initialCenter: _currentPosition,
                                  initialZoom: 15.0,
                                ),
                                children: [
                                  TileLayer(
                                    urlTemplate:
                                        'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
                                    userAgentPackageName:
                                        'com.example.emergency',
                                    tileBuilder: isDark
                                        ? (context, tileWidget, tile) {
                                            return ColorFiltered(
                                              colorFilter:
                                                  const ColorFilter.matrix([
                                                    -1.0,
                                                    0.0,
                                                    0.0,
                                                    0.0,
                                                    255.0,
                                                    0.0,
                                                    -1.0,
                                                    0.0,
                                                    0.0,
                                                    255.0,
                                                    0.0,
                                                    0.0,
                                                    -1.0,
                                                    0.0,
                                                    255.0,
                                                    0.0,
                                                    0.0,
                                                    0.0,
                                                    1.0,
                                                    0.0,
                                                  ]),
                                              child: tileWidget,
                                            );
                                          }
                                        : null,
                                  ),
                                  MarkerLayer(
                                    markers: [
                                      Marker(
                                        point: _currentPosition,
                                        width: 40,
                                        height: 40,
                                        child: const Icon(
                                          Icons.location_on,
                                          color: Colors.red,
                                          size: 40,
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                      ),

                      Padding(
                        padding: const EdgeInsets.all(16.0),
                        child: Container(
                          width: double.infinity,
                          padding: const EdgeInsets.symmetric(vertical: 14),
                          decoration: BoxDecoration(
                            color: etaBgColor,
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Center(
                            child: RichText(
                              text: TextSpan(
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                ),
                                children: [
                                  TextSpan(text: isArabic ? 'وقت وصول الإسعاف المتوقع: ' : 'Ambulance ETA: '),
                                  TextSpan(
                                    text: isArabic ? '15 دقيقة' : '15minutes',
                                    style: const TextStyle(color: Color(0xFF4A7FA7)),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 30),
                Center(
                  child: GestureDetector(
                    onTap: () => Navigator.pop(context),
                    child: SvgPicture.asset(
                      'assets/Icon_emergency/Frame 63.svg',
                      width: 200,
                      fit: BoxFit.contain,

                    ),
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
