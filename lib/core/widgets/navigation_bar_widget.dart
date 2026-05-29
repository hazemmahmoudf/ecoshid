import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../constants/app_colors.dart';
import '../constants/app_icons.dart';

class NavigationBarWidget extends StatelessWidget {
  final int currentIndex;
  final Function(int) onTap;

  const NavigationBarWidget({super.key, required this.currentIndex, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final labels = ['Home', 'Reports', 'Plan', 'Devices', 'Profile'];
    final icons = [AppIcons.home, AppIcons.reports, AppIcons.plan2, AppIcons.devices, AppIcons.profile];

    return Container(
      decoration: BoxDecoration(
        color: AppColors.bgCardColor,

        borderRadius: const BorderRadius.only(topLeft: Radius.circular(26), topRight: Radius.circular(26)),

        boxShadow: [
          BoxShadow(
            color: AppColors.backGroundColor.withValues(alpha: 0.05),
            blurRadius: 15,
            offset: const Offset(0, -3),
          ),
        ],
      ),

      child: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,

        backgroundColor: Colors.transparent,

        elevation: 0,

        currentIndex: currentIndex,

        selectedItemColor: AppColors.primaryColor,
        unselectedItemColor: AppColors.primaryTextColor,

        showUnselectedLabels: true,

        onTap: (index) {
          HapticFeedback.lightImpact();
          if (index == currentIndex) return;
          onTap(index);
        },

        items: List.generate(labels.length, (index) {
          final isActive = currentIndex == index;

          return BottomNavigationBarItem(
            icon: SvgPicture.asset(
              icons[index],
              width: 25.w,
              height: 25.h,
              colorFilter: ColorFilter.mode(
                isActive ? AppColors.primaryColor : AppColors.primaryTextColor,
                BlendMode.srcIn,
              ),
            ),
            label: labels[index],
          );
        }),
      ),
    );
  }
}
