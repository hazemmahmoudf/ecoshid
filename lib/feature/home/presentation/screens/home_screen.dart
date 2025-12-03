import 'package:ecoshid/core/constants/app_icons.dart';
import 'package:ecoshid/core/widgets/app_background.dart';
import 'package:ecoshid/feature/home/presentation/screens/widgets/home_body.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: AppBackground(
        child: SafeArea(
          child: Padding(
            padding: EdgeInsets.symmetric(vertical: 30.h, horizontal: 16.w),
            child: HomeBody(),
          ),
        ),
      ),
      bottomNavigationBar: NavigationBar(),
    );
  }
}

class NavigationBar extends StatelessWidget {
  const NavigationBar({super.key});

  final List<String> _labels = const [
    'Home',
    'Reports',
    'Plan',
    'Devices',
    'Profile',
  ];

  final List<String> _icons = const [
    AppIcons.home,
    AppIcons.reports,
    AppIcons.plan2,
    AppIcons.devices,
    AppIcons.profile,
  ];

  @override
  Widget build(BuildContext context) {
    return BottomNavigationBar(
      currentIndex: 0,
      onTap: (_) {},
      backgroundColor: Colors.white,
      selectedItemColor: Colors.green,
      unselectedItemColor: Colors.grey,
      showUnselectedLabels: true,
      items: List.generate(_labels.length, (index) {
        return BottomNavigationBarItem(
          icon: SvgPicture.asset(
            _icons[index],
            width: 30,
            height: 30,
          ),
          label: _labels[index],
        );
      }),
    );
  }
}
