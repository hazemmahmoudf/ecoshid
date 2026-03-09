import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_icons.dart';
import '../../../../core/routing/app_router.dart';
import '../../../../core/widgets/app_background.dart';
import '../../../../core/widgets/show_confirm_dialog.dart';
import 'admin_appbar.dart';
import 'card_options_sheet.dart';
import 'card_widget.dart';

class BadgeItem {
  final String name;
  final String icon;

  BadgeItem({required this.name, required this.icon});
}

class BadgesBody extends StatelessWidget {
  const BadgesBody({super.key});

  @override
  Widget build(BuildContext context) {
    final List<BadgeItem> badges = [
      BadgeItem(name: 'Energy Saver', icon: AppIcons.medal),
      BadgeItem(name: 'Eco Friendly', icon: AppIcons.money),
    ];

    return Scaffold(
      body: AppBackground(
        child: SafeArea(
          child: SingleChildScrollView(
            child: Padding(
              padding: EdgeInsets.only(top: 40.h, left: 16.w, right: 16.w),
              child: Column(
                children: [
                  AdminAppbar(
                    text: 'Badges',
                    onTap: () {
                      context.push(AppRouter.kAddBadges);
                    },
                  ),
                  SizedBox(height: 40.h),
                  Column(
                    children: List.generate(
                      badges.length,
                      (index) {
                        final badge = badges[index];
                        return Padding(
                          padding: EdgeInsets.only(bottom: 20.h),
                          child: CardWidget(
                            title: badge.name,
                            icon: badge.icon,
                            onTap: () {
                              CardOptionsSheet.show(
                                context,
                                title: badge.name,
                                iconPath: badge.icon,
                                onEdit: () {
                                  context.pop();
                                  context.push(AppRouter.kEditBadges);
                                },
                                onDelete: () {
                                  showConfirmDialog(
                                    context: context,
                                    title:
                                        'Are you sure you want to delete this badge ?',
                                    cancelText: 'Cancel',
                                    confirmText: 'Confirm',
                                    confirmButtonColor: AppColors.errorColor,
                                    titleAlign: TextAlign.center,
                                    onCancel: () => context.pop(),
                                    onConfirm: () {
                                      context.pop(); // close dialog
                                      context.pop(); // close sheet
                                    },
                                  );
                                },
                              );
                            },
                          ),
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
