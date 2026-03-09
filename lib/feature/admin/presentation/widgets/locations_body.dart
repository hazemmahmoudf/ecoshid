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

class LocationItem {
  final String name;
  LocationItem({required this.name});
}

class LocationsBody extends StatelessWidget {
  const LocationsBody({super.key});

  @override
  Widget build(BuildContext context) {
    final List<LocationItem> locations = [
      LocationItem(name: 'Living Room',),
      LocationItem(name: 'Kitchen',),
      LocationItem(name: 'Bedroom',),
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
                    text: 'Locations',
                    onTap: () {
                      context.push(AppRouter.kAddLocations);
                    },
                  ),
                  SizedBox(height: 40.h),
                  Column(
                    children: List.generate(
                      locations.length,
                      (index) {
                        final location = locations[index];
                        return Padding(
                          padding: EdgeInsets.only(bottom: 20.h),
                          child: CardWidget(
                            title: location.name,
                            icon: AppIcons.location,
                            onTap: () {
                              CardOptionsSheet.show(
                                context,
                                title: location.name,
                                iconPath: AppIcons.location,
                                onEdit: () {
                                  context.pop();
                                  context.push(AppRouter.kEditLocations);
                                },
                                onDelete: () {
                                  showConfirmDialog(
                                    context: context,
                                    title:
                                        'Are you sure you want to delete this location ?',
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
