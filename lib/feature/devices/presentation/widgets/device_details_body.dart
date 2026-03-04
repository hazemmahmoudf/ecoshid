import 'package:ecoshid/core/constants/app_colors.dart';
import 'package:ecoshid/core/constants/app_icons.dart';
import 'package:ecoshid/core/widgets/app_background.dart';
import 'package:ecoshid/core/widgets/custom_app_bar.dart';
import 'package:ecoshid/core/widgets/custom_button.dart';
import 'package:ecoshid/feature/devices/logic/device_cubit/device_cubit.dart';
import 'package:ecoshid/feature/devices/logic/device_cubit/device_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import '../../../../../core/widgets/tips_widget.dart';
import '../../../../core/routing/app_router.dart';
import '../../../../core/utils/request_state.dart';
import '../../../../core/widgets/app_snackbar.dart';
import '../../../../core/widgets/show_confirm_dialog.dart';
import 'card_details.dart';
import 'usage_summary.dart';

class DeviceDetailsBody extends StatefulWidget {
  const DeviceDetailsBody({super.key, required this.deviceId});
  final String deviceId;

  @override
  State<DeviceDetailsBody> createState() => _DeviceDetailsBodyState();
}

class _DeviceDetailsBodyState extends State<DeviceDetailsBody> {
  bool isActive = true;
  @override
  void initState() {
    super.initState();
    context.read<DeviceCubit>().getDeviceById(widget.deviceId);
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<DeviceCubit, DeviceState>(
        listenWhen: (previous, current) =>
        previous.deleteDeviceState != current.deleteDeviceState,
        listener: (context, state) {
          if (state.deleteDeviceState == RequestState.success) {
            final cubit = context.read<DeviceCubit>();
            cubit.getDevices();
            context.go(
              AppRouter.kMainLayout,
              extra: {"initialIndex": 3},
            );

            AppSnackBar.show(
              context,
              message: 'Device deleted successfully.',
              backgroundColor: AppColors.errorColor,
            );
          }

          if (state.deleteDeviceState == RequestState.failure) {
            AppSnackBar.show(
              context,
              message: 'Failed to delete device.',
              backgroundColor: AppColors.errorColor,
            );
          }
        },
        child:
    AppBackground(
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.only(top: 24, right: 16, left: 16),
          child: SingleChildScrollView(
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
                  onPressed: () {
                    setState(() {
                      isActive = !isActive;
                    });
                  },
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
                              context.go(AppRouter.kAddNewDevice,extra: widget.deviceId);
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
                                title:
                                    'Are you sure you want to delete this device ?',
                                cancelText: 'Cancel',
                                confirmText: 'Confirm delete',
                                onCancel: () => context.pop(),
                                onConfirm: () async {
                                  context.read<DeviceCubit>().deleteDevice(
                                    widget.deviceId,
                                  );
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
          ),
        ),
      ),
    )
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
