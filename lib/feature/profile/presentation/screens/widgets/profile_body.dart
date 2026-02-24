import 'package:ecoshid/core/constants/app_icons.dart';
import 'package:ecoshid/core/widgets/custom_app_bar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import '../../../../../core/theme/theme_controller.dart';
import '../../model/expand_tile_item.dart';
import 'expand_tile.dart';
import 'profile_heafer_card.dart';

class ProfileBody extends StatelessWidget {
  const ProfileBody({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const CustomAppBar(label: 'Profile', showBackIcon: false),
        SizedBox(height: 24.h),
        const ProfileHeaderCard(),
        SizedBox(height: 24.h),
        ExpandableTile(
          label: 'Settings',
          iconRight: AppIcons.settings,
          iconLeft: AppIcons.arrowDown,
          items: [
            ExpandableTileItem(
              label: 'Notifications',
              iconRight: AppIcons.notification,
              isToggle: true,
              toggleValue: true,
              onToggle: (value) {},
            ),
            ExpandableTileItem(
              label: 'Language',
              iconRight: AppIcons.language2,
              iconLeft: AppIcons.arrowRightRound,
              onTap: () {},
            ),
            ExpandableTileItem(
              label: 'Privacy Policy',
              iconRight: AppIcons.privacy3,
              iconLeft: AppIcons.arrowRightRound,
              onTap: () {},
            ),
            ExpandableTileItem(
              label: 'Help Center',
              iconRight: AppIcons.help,
              iconLeft: AppIcons.arrowRightRound,
              onTap: () {},
            ),
            ExpandableTileItem(
              label: 'Dark mode',
              iconRight: AppIcons.darkModes,
              isToggle: true,
              toggleValue: false,
              onToggle: (value) {
                ThemeController.themeMode.value = value
                    ? ThemeMode.dark
                    : ThemeMode.light;
              },
            ),
            ExpandableTileItem(
              label: 'Log out',
              isLogOut: true,
              iconRight: AppIcons.logout,
              iconLeft: AppIcons.arrowRightRound,
              onTap: () {},
            ),
          ],
        ),
        const SizedBox(height: 18),
        const ExpandableTile(
          label: 'Your Achievements',
          iconRight: AppIcons.medal,
          hasColor: true,
          iconLeft: AppIcons.arrowDown,
          items: [],
        ),
        const Gap(350)
      ],
    );
  }
}
