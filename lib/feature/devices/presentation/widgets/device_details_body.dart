import 'package:ecoshid/feature/devices/presentation/widgets/usage_summary.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gap/gap.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:skeletonizer/skeletonizer.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_icons.dart';
import '../../../../core/routing/app_router.dart';
import '../../../../core/utils/request_state.dart';
import '../../../../core/widgets/custom_app_bar.dart';
import '../../../../core/widgets/custom_button.dart';
import '../../../../core/widgets/show_confirm_dialog.dart';
import '../../../../core/widgets/tips_widget.dart';
import '../../../../core/widgets/widget_failure.dart';
import '../../logic/device/device_cubit.dart';
import '../../logic/device/device_state.dart';
import 'card_details.dart';

class DeviceDetailsBody extends StatelessWidget {
  const DeviceDetailsBody({super.key, required this.id});

  final String id;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<DeviceCubit, DeviceState>(
      builder: (context, state) {
        if(state.getDeviceHealthStatus == RequestState.failure){
          return Column(
            children: [
              const CustomAppBar(label: 'Device Details'),
              SizedBox(height: 100.h),
              WidgetFailure(
                errorModel: state.errorModel,
                onRetry: () {
                  context.read<DeviceCubit>().getDeviceHealth(id);
                },
              )
            ],
          );
        }
        return SingleChildScrollView(
          child: Column(
            children: [
              const CustomAppBar(label: 'Device Details'),
              SizedBox(height: 32.h),
              CardDetails(id: id,),
              SizedBox(height: 24.h),
              const UsageSummary(),
              Skeletonizer(
                enabled:
                state.getDeviceHealthStatus == RequestState.loading,
                child: TipsWidget(
                  messageRecommendation: state.recommendation,
                ),
              ),

              SizedBox(height: 24.h),
              CustomButton(
                isActive: state.device?.status=="ON",
                onPressed: () {
                  if(state.devicePowerStatusById[id] != RequestState.loading) {
                    context.read<DeviceCubit>().updateDeviceStatus(
                      id,
                      state.device?.status == "ON" ? "OFF" : "ON",
                    );
                  }
                },
                borderRadius: 32,
                child: state.devicePowerStatusById[id] == RequestState.loading
                    ? const CircularProgressIndicator(color: Colors.white)
                    : SvgPicture.asset(
                  AppIcons.off2,
                  colorFilter: const ColorFilter.mode(
                    Colors.white,
                    BlendMode.srcIn,
                  ),
                ),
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
                          "${AppRouter.kMainLayout}${AppRouter.kAddNewDevice}",
                          extra: {"deviceId": id,'device': state.device},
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
      },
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
      child: Text(
        label,
        style: Theme.of(
          context,
        ).textTheme.labelMedium?.copyWith(color: Colors.white),
      ),
    );
  }
}