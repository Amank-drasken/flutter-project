import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../utils/app_colors.dart';
import 'dashboard_screen.dart';
import 'services_screen.dart';
import 'projects_screen.dart';
import 'profile_screen.dart';

/// Home Screen - Main container with Bottom Navigation
/// Manages navigation between Dashboard, Services, Projects, and Profile
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  // Current tab index
  int _currentIndex = 0;

  // Navigation items list
  final List<String> _navLabels = ['Home', 'Services', 'Projects', 'Profile'];
  final List<IconData> _navIcons = [
    Icons.dashboard_outlined,
    Icons.cloud_outlined,
    Icons.folder_outlined,
    Icons.person_outline,
  ];

  // Screens list
  late final List<Widget> _screens;

  @override
  void initState() {
    super.initState();
    _screens = [
      const DashboardScreen(),
      const ServicesScreen(),
      const ProjectsScreen(),
      const ProfileScreen(),
    ];
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _screens[_currentIndex],
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          color: AppColors.bgDarkSecondary,
          border: Border(
            top: BorderSide(color: AppColors.bgDarkTertiary, width: 1),
          ),
        ),
        child: BottomNavigationBar(
          currentIndex: _currentIndex,
          onTap: (index) {
            setState(() {
              _currentIndex = index;
            });
          },
          backgroundColor: Colors.transparent,
          elevation: 0,
          type: BottomNavigationBarType.fixed,
          selectedItemColor: AppColors.primary,
          unselectedItemColor: AppColors.textTertiary,
          selectedLabelStyle: GoogleFonts.poppins(
            fontSize: 12,
            fontWeight: FontWeight.w600,
          ),
          unselectedLabelStyle: GoogleFonts.poppins(
            fontSize: 12,
            fontWeight: FontWeight.w400,
          ),
          items: List.generate(
            4,
            (index) => BottomNavigationBarItem(
              icon: Icon(_navIcons[index]),
              activeIcon: Icon(_navIcons[index]),
              label: _navLabels[index],
            ),
          ),
        ),
      ),
    );
  }
}
