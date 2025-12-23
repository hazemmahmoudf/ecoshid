// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import '../constants/app_icons.dart';
import '../routing/app_routes.dart';
import '../utils/navigator_extentions.dart';

class NavigationBarWidget extends StatefulWidget {
  const NavigationBarWidget({super.key});

  @override
  State<NavigationBarWidget> createState() => _NavigationBarWidgetState();
}

class _NavigationBarWidgetState extends State<NavigationBarWidget> {
  int _currentIndex = 0;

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
    return ClipRRect(
      borderRadius: const BorderRadius.only(
        topLeft: Radius.circular(26),
        topRight: Radius.circular(26),
      ),
      child: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });

          if (index == 0) {
            context.pushNamedAndRemoveUntil(AppRoutes.home, (_) => false);
          }
          if (index == 2) {
            context.pushNamedAndRemoveUntil(AppRoutes.plan, (_) => false);
          }
          if (index == 3) {
            context.pushNamedAndRemoveUntil(AppRoutes.allDevices, (_) => false);
          }
        },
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
              color: _currentIndex == index ? Colors.green : Colors.grey,
            ),
            label: _labels[index],
          );
        }),
      ),
    );
  }
}
