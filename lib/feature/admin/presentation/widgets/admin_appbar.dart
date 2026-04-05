// ignore_for_file: deprecated_member_use

import 'package:ecoshid/core/constants/app_icons.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/networking/api_result.dart';
import '../../../../core/routing/app_router.dart';
import '../../../../core/widgets/app_snackbar.dart';
import '../../../../core/widgets/icon_widget.dart';
import '../../../../core/widgets/show_confirm_dialog.dart';
import '../../../auth/logic/login_cubit/auth_cubit.dart';

class AdminAppbar extends StatelessWidget {
  final String text;
  final bool isHome;
  final VoidCallback? onTap;
  const AdminAppbar({super.key, required this.text, this.isHome = false, this.onTap });

  void _handleLogout(BuildContext context) {
    showConfirmDialog(
      context: context,
      title: 'Are you sure you want to\n log out?',
      cancelText: 'Cancel',
      confirmText: 'Logout',
      onCancel: () => context.pop(),
      onConfirm: () async {
        context.pop();
        final authCubit = context.read<AuthCubit>();
        final result = await authCubit.logout();

        result.when(
          success: (_) async {
            if (!context.mounted) return;
            context.go(AppRouter.kLogin, extra: {'resetDone': true});
            AppSnackBar.show(
              context,
              message: 'Logged out successfully.',
              backgroundColor: AppColors.errorColor.withOpacity(0.6),
              duration: const Duration(seconds: 2),
            );
          },
          failure: (error) {
            AppSnackBar.show(
              context,
              message: error.apiErrorModel.message ?? "Logout failed",
              backgroundColor: AppColors.errorColor,
              duration: const Duration(seconds: 2),
            );
          },
        );
      },
      confirmButtonColor: AppColors.errorColor,
      titleAlign: TextAlign.center,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        isHome
            ? SvgPicture.asset(AppIcons.profile2, width: 37.w, height: 37.h)
            : IconWidget(
                onTap: () {
                  if (GoRouter.of(context).canPop()) {
                    GoRouter.of(context).pop();
                  }
                },
                isDevice: false,
                icon: AppIcons.lightArrowLeft,
                borderRadius: 12,
                width: 26.w,
                height: 26.h,
              ),
        Text(
          text,
          style: TextStyle(
            fontSize: 24.sp,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        isHome
            ? GestureDetector(
                onTap: () => _handleLogout(context),
                child: SvgPicture.asset(
                  AppIcons.logout2,
                  width: 37.w,
                  height: 37.h,
                ),
              )
            : GestureDetector(
                onTap: onTap,
                child: Container(
                  width: 45.w,
                  height: 45.h,
                  decoration: const BoxDecoration(
                    color: AppColors.primaryColor,
                    shape: BoxShape.circle,
                  ),
                  child: Center(
                    child: Icon(Icons.add, color: Colors.white, size: 30.sp),
                  ),
                ),
              ),
      ],
    );
  }
}
