import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../constants/app_icons.dart';
import '../routing/app_routes.dart';
import '../utils/navigator_extentions.dart';
import 'icon_widget.dart';

class CustomAppBar extends StatelessWidget {
  const CustomAppBar({required this.label, super.key});
  final String label;
  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        IconWidget(
          onTap: () {
            if (Navigator.of(context).canPop()) {
              context.pop();
            } else {
              context.pushNamedAndRemoveUntil(AppRoutes.home, (_) => false);
            }
          },
          isDevice: false,
          icon: AppIcons.lightArrowLeft,
          borderRadius: 12,
          width: 20.w,
          height: 20.h,
        ),
        Expanded(
          child: Center(
            child: Text(
              label,
              style: Theme.of(context).textTheme.headlineMedium,
            ),
          ),
        ),
        SizedBox(width: 20.w),
      ],
    );
  }
}
