import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../../core/constants/app_icons.dart';
import '../../../../../core/routing/app_routes.dart';
import '../../../../../core/theme/app_theme.dart';
import '../../../../home/presentation/screens/widgets/icon_widget.dart';

class CustomAppBar extends StatelessWidget {
  const CustomAppBar({
    required this.label,
    super.key,
  });
final String label;
  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        IconWidget(
        onTap: () {
            if (Navigator.of(context).canPop()) {
              Navigator.of(context).pop();
            } else {
                Navigator.of(context).pushNamedAndRemoveUntil(
                AppRoutes.home,
                (route) => false,
              );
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
              style: AppTheme.darkTheme.textTheme.headlineMedium,
            ),
          ),
        ),
        SizedBox(width: 20.w),
      ],
    );
  }
}
