import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../Sign_up/Sign_up.dart';
import '../manager_dark/setings_cubit/setings_cubit.dart';
import '../manager_dark/setings_states/seting_states.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final User? currentUser = FirebaseAuth.instance.currentUser;

    final String displayUserName =
        currentUser?.displayName ?? currentUser?.email?.split('@')[0] ?? "User";

    return BlocBuilder<SetingsCubit, setingstates>(
      builder: (context, state) {
        var cubit = context.read<SetingsCubit>();

        Color mainBgColor = cubit.isDark
            ? const Color(0xFF1A1A2E)
            : const Color(0xFF0D1B3E);
        Color cardColor = cubit.isDark ? const Color(0xFF121212) : Colors.white;
        Color textColor = cubit.isDark ? Colors.white : const Color(0xFF0D1B3E);
        Color dividerColor = cubit.isDark
            ? Colors.white12
            : const Color(0xFFE1E8F0);

        return Scaffold(
          appBar: AppBar(
            backgroundColor: mainBgColor,
            elevation: 0,
            leading: IconButton(
              icon: const Icon(Icons.arrow_back, color: Colors.white),
              onPressed: () => Navigator.pop(context),
            ),
          ),
          backgroundColor: mainBgColor,
          body: Stack(
            children: [
              SafeArea(
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 24.0,
                    vertical: 30.0,
                  ),
                  child: Row(
                    children: [
                      Container(
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(color: Colors.white, width: 2),
                        ),
                        child: const CircleAvatar(
                          radius: 35,
                          backgroundImage: AssetImage(
                            'assets/profile/s-l960.jpg',
                          ),
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: Text(
                          cubit.isArabic 
                              ? 'مرحباً $displayUserName، نتمنى لك صحة أفضل'
                              : 'Hello $displayUserName, we wish you better health',
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 18,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              Align(
                alignment: Alignment.bottomCenter,
                child: Container(
                  height: MediaQuery.of(context).size.height * 0.73,
                  decoration: BoxDecoration(
                    color: cardColor,
                    borderRadius: const BorderRadius.only(
                      topLeft: Radius.circular(35),
                      topRight: Radius.circular(35),
                    ),
                  ),
                  child: ListView(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 24,
                      vertical: 25,
                    ),
                    children: [
                      _buildMenuItem(
                        icon: 'assets/profile/icon_profile/The_state.svg',
                        title: cubit.isArabic ? 'الحالة' : 'The state',
                        onTap: () {},
                        color: textColor,
                      ),
                      Divider(height: 35, thickness: 0.8, color: dividerColor),
                      _buildMenuItem(
                        icon: 'assets/profile/icon_profile/Language.svg',
                        title: cubit.isArabic ? 'اللغة' : 'Language',
                        onTap: () {
                          cubit.toggleLanguage();
                        },
                        color: textColor,
                      ),
                      Divider(height: 35, thickness: 0.8, color: dividerColor),
                      _buildMenuItem(
                        icon: 'assets/profile/icon_profile/Credit_card.svg',
                        title: cubit.isArabic ? 'بطاقة الائتمان' : 'Credit card',
                        onTap: () {},
                        color: textColor,
                      ),
                      Divider(height: 35, thickness: 0.8, color: dividerColor),
                      _buildMenuItem(
                        icon: 'assets/profile/icon_profile/Favorites.svg',
                        title: cubit.isArabic ? 'المفضلة' : 'Favorites',
                        onTap: () {},
                        color: textColor,
                      ),
                      Divider(height: 35, thickness: 0.8, color: dividerColor),

                      const LightDarkModeSelector(),

                      Divider(height: 35, thickness: 0.8, color: dividerColor),

                      _buildMenuItem(
                        icon: 'assets/profile/icon_profile/Log_out.svg',
                        title: cubit.isArabic ? 'تسجيل الخروج' : 'Log out',
                        onTap: () async {
                          await FirebaseAuth.instance.signOut();
                          if (context.mounted) {
                            Navigator.pushAndRemoveUntil(
                              context,
                              MaterialPageRoute(builder: (context) => Signup()),
                              (route) => false,
                            );
                          }
                        },
                        color: cubit.isDark ? Colors.redAccent : textColor,
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildMenuItem({
    required String icon,
    required String title,
    required VoidCallback onTap,
    required Color color,
  }) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 8.0),
        child: Row(
          children: [
            SvgPicture.asset(
              icon,
              width: 24,
              height: 24,
              colorFilter: ColorFilter.mode(color, BlendMode.srcIn),
            ),
            const SizedBox(width: 16),
            Text(
              title,
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: color,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class LightDarkModeSelector extends StatelessWidget {
  const LightDarkModeSelector({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<SetingsCubit, setingstates>(
      builder: (context, state) {
        var cubit = context.read<SetingsCubit>();

        Color activeColor = const Color(0xFFABC2D6);
        Color inactiveColor = cubit.isDark
            ? Colors.white10
            : const Color(0xFFD3E0EC);
        Color activeTextColor = const Color(0xFF000000);
        Color inactiveTextColor = cubit.isDark
            ? Colors.white38
            : const Color(0xFF8A9CAF);
        Color labelColor = cubit.isDark
            ? Colors.white
            : const Color(0xFF0D1B3E);

        return Row(
          children: [
            SvgPicture.asset(
              'assets/profile/icon_profile/Mood.svg',
              width: 24,
              height: 24,
              colorFilter: ColorFilter.mode(labelColor, BlendMode.srcIn),
            ),
            const SizedBox(width: 16),
            Text(
              cubit.isArabic ? 'المظهر' : 'Mood',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: labelColor,
              ),
            ),
            const Spacer(),
            _buildToggleButton(
              text: cubit.isArabic ? 'داكن' : 'Dark',
              icon: Icons.dark_mode_outlined,
              isActive: cubit.isDark,
              activeColor: activeColor,
              inactiveColor: inactiveColor,
              activeTextColor: activeTextColor,
              inactiveTextColor: inactiveTextColor,
              onTap: () => cubit.changeThene(newvalue: true),
            ),
            const SizedBox(width: 10),
            _buildToggleButton(
              text: cubit.isArabic ? 'فاتح' : 'Light',
              icon: Icons.wb_sunny_outlined,
              isActive: !cubit.isDark,
              activeColor: activeColor,
              inactiveColor: inactiveColor,
              activeTextColor: activeTextColor,
              inactiveTextColor: inactiveTextColor,
              onTap: () => cubit.changeThene(newvalue: false),
            ),
          ],
        );
      },
    );
  }

  Widget _buildToggleButton({
    required String text,
    required IconData icon,
    required bool isActive,
    required Color activeColor,
    required Color inactiveColor,
    required Color activeTextColor,
    required Color inactiveTextColor,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          color: isActive ? activeColor : inactiveColor,
          borderRadius: BorderRadius.circular(8),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              text,
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.bold,
                color: isActive ? activeTextColor : inactiveTextColor,
              ),
            ),
            const SizedBox(width: 6),
            Icon(
              icon,
              size: 16,
              color: isActive ? activeTextColor : inactiveTextColor,
            ),
          ],
        ),
      ),
    );
  }
}
