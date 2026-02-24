import 'package:ecoshid/core/routing/app_router.dart';
import 'package:ecoshid/core/widgets/text_loading.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import '../constants/app_icons.dart';
import 'icon_widget.dart';

class CustomAppBar extends StatelessWidget {
  const CustomAppBar({required this.label, super.key, this.showBackIcon = true,  this.isLoading=false,
});
  final String label;
  final bool showBackIcon;
  final bool isLoading;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
       if (showBackIcon) 
          IconWidget(
            onTap: () {
              if (GoRouter.of(context).canPop()) {
                GoRouter.of(context).pop();
              } else {
               GoRouter.of(context).go(AppRouter.kMainLayout);
              }
            },
            isDevice: false,
            icon: AppIcons.lightArrowLeft,
            borderRadius: 12,
            width: 26.w,
            height: 26.h,
          )
        else
          SizedBox(width: 26.w),

        Expanded(
          child: Center(
            child:isLoading? TextLoading.buildSkeleton(width: 200, height: 20): Text(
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
