import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import '../../../../../core/constants/app_icons.dart';

class NavigationBarWidget extends StatelessWidget {
  const NavigationBarWidget({super.key});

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
        ),
      );
  }
}
