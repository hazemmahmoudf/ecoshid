import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../feature/home/presentation/screens/home_screen.dart';
import '../../feature/reports/presentation/ui/reports_screen.dart';
import '../../feature/plan/presentation/screens/plan_screen.dart';
import '../../feature/devices/presentation/screens/all_devices_screen.dart';
import '../../feature/profile/presentation/screens/profile_screen.dart';

import 'app_background.dart';
import 'navigation_bar_widget.dart';

class MainLayoutView extends StatefulWidget {
  const MainLayoutView({
    super.key,
    required this.initialIndex,
    required this.fromLogin,
    required this.isNewUser,
    this.successMessage,
  });

  final int initialIndex;
  final bool fromLogin;
  final bool isNewUser;
  final String? successMessage;

  @override
  State<MainLayoutView> createState() => _MainLayoutViewState();
}

class _MainLayoutViewState extends State<MainLayoutView> {
  late int currentIndex;
  late final PageController _pageController;

  @override
  void initState() {
    super.initState();
    currentIndex = widget.initialIndex;
    _pageController = PageController(initialPage: currentIndex);
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  List<Widget> _buildScreens() {
    return [
      HomeScreen(
        isNewUser: widget.isNewUser,
        fromLogin: widget.fromLogin,
      ),
      const ReportsScreen(),
      const PlanScreen(),
      const AllDevicesScreen(),
      const ProfileScreen(),
    ];
  }

  @override
  Widget build(BuildContext context) {
    final screens = _buildScreens();

    return Scaffold(
      body: AppBackground(
        child: PageView(
          controller: _pageController,
          onPageChanged: (index) {
            setState(() {
              currentIndex = index;
            });
          },
          children: screens
              .map(
                (screen) => Padding(
              padding: EdgeInsets.only(
                top: 60.h,
                right: 16.w,
                left: 16.w,
              ),
              child: screen,
            ),
          )
              .toList(),
        ),
      ),
      bottomNavigationBar:  NavigationBarWidget(
        currentIndex: currentIndex,
        onTap: (index) {
          _pageController.animateToPage(
            index,
            duration: const Duration(milliseconds: 300),
            curve: Curves.easeInOut,
          );
        },
      ),
    );
  }
}