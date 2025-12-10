import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../../core/constants/app_icons.dart';
import '../../../../../core/routing/app_routes.dart';
import '../../../../../core/theme/app_theme.dart';
import '../../../../home/presentation/screens/widgets/icon_widget.dart';

class AllDevicesAppBar extends StatelessWidget {
  const AllDevicesAppBar({
    super.key,
  });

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
          icon: AppIcons.lightArrowLeft,
          borderRadius: 12,
          width: 20.w,
          height: 20.h,
        ),
        Expanded(
          child: Center(
            child: Text(
              'Devices',
              style: AppTheme.darkTheme.textTheme.headlineMedium,
            ),
          ),
        ),
        SizedBox(width: 20.w),
      ],
    );
  }
}
