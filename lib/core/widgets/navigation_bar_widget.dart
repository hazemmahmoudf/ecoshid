// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/svg.dart';
import '../constants/app_icons.dart';
import '../routing/app_routes.dart';
import '../utils/navigator_extentions.dart';

class NavigationBarWidget extends StatelessWidget {
  final int currentIndex;

  const NavigationBarWidget({
    super.key,
    required this.currentIndex,
  });

  @override
  Widget build(BuildContext context) {
    final labels = ['Home', 'Reports', 'Plan', 'Devices', 'Profile'];
    final icons = [
      AppIcons.home,
      AppIcons.reports,
      AppIcons.plan2,
      AppIcons.devices,
      AppIcons.profile,
    ];

    return MediaQuery(
      data: MediaQuery.of(context).copyWith(
        textScaler: const TextScaler.linear(1.0),
      ),
      child: ClipRRect(
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(26),
          topRight: Radius.circular(26),
        ),
        child: BottomNavigationBar(
          elevation: 0,
          currentIndex: currentIndex,
          onTap: (index) {
            HapticFeedback.heavyImpact();
            if (index == currentIndex) return;
            switch (index) {
              case 0:
                context.pushReplacementNamed(AppRoutes.home);
                break;
              case 1:
                context.pushReplacementNamed(AppRoutes.reports);
                break;
              case 2:
                context.pushReplacementNamed(AppRoutes.plan);
                break;
              case 3:
                context.pushReplacementNamed(AppRoutes.allDevices);
                break;
              case 4:
                context.pushReplacementNamed(AppRoutes.profile);
                break;
            }
          },
          selectedItemColor: Colors.green,
          unselectedItemColor: Colors.grey,
          showUnselectedLabels: true,
          items: List.generate(labels.length, (index) {
            return BottomNavigationBarItem(
              icon: SvgPicture.asset(
                icons[index],
                width: 30,
                height: 30,
                color: currentIndex == index
                    ? Colors.green
                    : Colors.grey,
              ),
              label: labels[index],
            );
          }),
        ),
      ),
    );
  }
}

