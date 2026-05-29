import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../feature/all_devices/presentation/screens/all_devices_screen.dart';
import '../../feature/home/presentation/screens/home_screen.dart';
import '../../feature/reports/presentation/ui/reports_screen.dart';
import '../../feature/plan/presentation/screens/plan_screen.dart';
import '../../feature/profile/presentation/screens/profile_screen.dart';
import 'app_background.dart';
import 'navigation_bar_widget.dart';

class MainLayoutView extends StatefulWidget {
  const MainLayoutView({super.key, required this.initialIndex, this.successMessage});

  final int initialIndex;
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
    return const [HomeScreen(), ReportsScreen(), PlanScreen(), AllDevicesScreen(), ProfileScreen()];
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBody: true,

      body: AppBackground(
        child: Padding(
          padding: EdgeInsets.only(
            left: 16.w,
            right: 16.w,
            top: 40.h,
            bottom: kBottomNavigationBarHeight + 16.h,
          ),

          child: PageView(
            controller: _pageController,
            onPageChanged: (index) {
              setState(() => currentIndex = index);
            },
            children: _buildScreens(),
          ),
        ),
      ),

      bottomNavigationBar: NavigationBarWidget(
        currentIndex: currentIndex,
        onTap: (index) {
          _pageController.jumpToPage(index);
        },
      ),
    );
  }
}
