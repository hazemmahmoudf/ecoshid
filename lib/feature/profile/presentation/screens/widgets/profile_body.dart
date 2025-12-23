import 'package:ecoshid/core/constants/app_icons.dart';
import 'package:ecoshid/core/widgets/custom_app_bar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../../core/constants/app_colors.dart';
import 'custom_tile.dart';
import 'profile_heafer_card.dart';

class ProfileBody extends StatelessWidget {
  const ProfileBody({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        CustomAppBar(label: 'Profile'),
        SizedBox(height: 24.h),
        ProfileHeaderCard(),
        SizedBox(height: 32.h,),
        CustomTile(
          label: 'Settings',
          iconRight: AppIcons.settings,
          iconLeft: AppIcons.arrowDown,
        ),
        SizedBox(height: 16.h,),
        CustomTile(
          label: 'Your Achievements',
          iconRight: AppIcons.medal,
          iconColor: AppColors.secondaryColor,
          iconLeft: AppIcons.arrowDown,
        ),
      ],
    );
  }
}

