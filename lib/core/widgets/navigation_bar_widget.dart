// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/svg.dart';
import '../constants/app_colors.dart';
import '../constants/app_icons.dart';

class NavigationBarWidget extends StatelessWidget {
  final int currentIndex;
  final Function(int) onTap; 

  const NavigationBarWidget({
    super.key,
    required this.currentIndex,
    required this.onTap, 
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
    ]; Color selectedColor = AppColors.primaryColor;
    Color unselectedColor = AppColors.primaryTextColor;

    return ClipRRect(
      borderRadius: const BorderRadius.only(
        topLeft: Radius.circular(26),
        topRight: Radius.circular(26),
      ),
      child: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        backgroundColor: AppColors.bgCardColor,
        elevation: 0,
        currentIndex: currentIndex,
        onTap: (index) {
          HapticFeedback.heavyImpact();
          if (index == currentIndex) return;
          onTap(index); 
        },
        selectedItemColor: selectedColor,
        unselectedItemColor: unselectedColor,
        showUnselectedLabels: true,
        items: List.generate(labels.length, (index) {
          return BottomNavigationBarItem(
            icon: SvgPicture.asset(
              icons[index],
              width: 30,
              height: 30,
              color: currentIndex == index ? selectedColor : unselectedColor,
            ),
            label: labels[index],
          );
        }),
      ),
    );
  }
}
