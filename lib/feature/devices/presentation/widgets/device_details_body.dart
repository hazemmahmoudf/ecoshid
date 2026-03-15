import 'package:ecoshid/feature/devices/presentation/widgets/usage_summary.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gap/gap.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_icons.dart';
import '../../../../core/routing/app_router.dart';
import '../../../../core/widgets/custom_app_bar.dart';
import '../../../../core/widgets/custom_button.dart';
import '../../../../core/widgets/show_confirm_dialog.dart';
import '../../../../core/widgets/tips_widget.dart';
import '../../logic/device/device_cubit.dart';
import 'card_details.dart';

class DeviceDetailsBody extends StatelessWidget {
  const DeviceDetailsBody({
    super.key,
    required this.isActive,
    required this.id,
  });
  final bool isActive;
  final String id;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        children: [
          const CustomAppBar(label: 'Device Details'),
          SizedBox(height: 32.h),
          CardDetails(isActive: isActive),
          SizedBox(height: 24.h),
          const UsageSummary(),
          const TipsWidget(),
          CustomButton(
            isActive: isActive,
            onPressed: () {},
            borderRadius: 32,
            child: SvgPicture.asset(AppIcons.off2),
          ),
          SizedBox(height: 30.h),
          Row(
            children: [
              Expanded(
                child: _ActionButton(
                  label: "Edit",
                  backgroundColor: AppColors.forestGreen,
                  onPressed: () {
                    // Edit logic
                    if (!context.mounted) return;
                    context.push(
                      AppRouter.kAddNewDevice,
                      extra: {"deviceId": id},
                    );
                  },
                ),
              ),
              SizedBox(width: 16.w),
              Expanded(
                child: _ActionButton(
                  label: "Delete",
                  backgroundColor: AppColors.backGroundColor,
                  onPressed: () {
                    // Delete logic
                    showConfirmDialog(
                      context: context,
                      title: 'Are you sure you want to delete this device ?',
                      cancelText: 'Cancel',
                      confirmText: 'Confirm delete',
                      onCancel: () => context.pop(),
                      onConfirm: () async {
                        context.read<DeviceCubit>().deleteDevice(id);
                        context.pop();
                      },
                    );
                  },
                ),
              ),
            ],
          ),
          const Gap(60),
        ],
      ),
    );
  }
}

class _ActionButton extends StatelessWidget {
  final String label;
  final Color backgroundColor;
  final VoidCallback onPressed;

  const _ActionButton({
    required this.label,
    required this.backgroundColor,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        elevation: 0,
        backgroundColor: backgroundColor,
        padding: EdgeInsets.symmetric(vertical: 12.h),
        shape: RoundedRectangleBorder(
          side: const BorderSide(color: AppColors.borderLineColor),
          borderRadius: BorderRadius.circular(16.r),
        ),
      ),
      onPressed: onPressed,
      child: Text(label, style: Theme.of(context).textTheme.labelMedium),
    );
  }
}
