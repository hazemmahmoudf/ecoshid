import 'package:ecoshid/feature/device_details/presentation/widget/usage_summary.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_icons.dart';
import '../../../../core/routing/app_router.dart';
import '../../../../core/shared/models/device_model.dart';
import '../../../../core/widgets/custom_button.dart';
import '../../../../core/widgets/show_confirm_dialog.dart';
import '../../../../core/widgets/tips_widget.dart';
import '../../data/models/analyze_reading_model.dart';
import '../../data/models/health_model.dart';
import '../../logic/delete_device/delete_device_cubit.dart';
import '../../logic/device_details/device_details_cubit.dart';
import '../../logic/update_status/update_status_cubit.dart';
import '../../logic/update_status/update_status_state.dart';
import 'action_button.dart';
import 'card_details.dart';

class BuildDetailsContent extends StatelessWidget {
  const BuildDetailsContent({
    super.key,
    this.device,
    this.health,
    this.analyzeReading,
    this.recommendation,
    required this.isLoading,
    required this.deviceId,
  });
  final DeviceModel? device;
  final HealthModel? health;
  final List<AnalyzeReadingModel>? analyzeReading;
  final String? recommendation;
  final bool isLoading;
  final String deviceId;

  @override
  Widget build(BuildContext context) {
    return RefreshIndicator(
      color: AppColors.kColor,
      onRefresh: () async {
        context.read<DeviceDetailsCubit>().getDeviceDetails(deviceId);
      },
      child: SingleChildScrollView(
        physics: const AlwaysScrollableScrollPhysics(),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Column(
            children: [
              Gap(20.h),
              CardDetails(device: device),

              Gap(24.h),
              UsageSummary(health: health, device: device, analyzeReadings: analyzeReading ?? [], isLoading: isLoading),

              SizedBox(height: 24.h),
              TipsWidget(
                messageRecommendation: recommendation ?? "Try reducing usage during peak hours to save energy.",
              ),

              SizedBox(height: 32.h),

              BlocBuilder<UpdateStatusCubit, UpdateStatusState>(
                builder: (context, statusState) {
                  final isStatusLoading = statusState.maybeWhen(loading: () => true, orElse: () => false);
                  return CustomButton(
                    isActive: device?.status == "ON",
                    isLoading: isStatusLoading,
                    onPressed: (device == null || isStatusLoading || isLoading)
                        ? null
                        : () {
                            final nextStatus = device?.status == "ON" ? "OFF" : "ON";
                            context.read<UpdateStatusCubit>().emitUpdateDeviceStatus(deviceId, nextStatus);
                          },
                    borderRadius: 32,
                    child: SvgPicture.asset(
                      AppIcons.off2,
                      colorFilter: const ColorFilter.mode(Colors.white, BlendMode.srcIn),
                    ),
                  );
                },
              ),
              Gap(30.h),
              Row(
                children: [
                  Expanded(
                    child: ActionButton(
                      label: "Edit",
                      backgroundColor: AppColors.forestGreen,
                      onPressed: () {
                        context.push("${AppRouter.kMainLayout}${AppRouter.kAddNewDevice}", extra: device);
                      },
                    ),
                  ),
                  Gap(16.w),
                  Expanded(
                    child: ActionButton(
                      label: "Delete",
                      backgroundColor: AppColors.backGroundColor,
                      onPressed: () {
                        showConfirmDialog(
                          context: context,
                          title: 'Are you sure you want to delete this device?',
                          cancelText: 'Cancel',
                          confirmText: 'Confirm delete',
                          onCancel: () => context.pop(),
                          onConfirm: () {
                            context.pop();
                            context.read<DeleteDeviceCubit>().deleteDevice(deviceId);
                          },
                        );
                      },
                    ),
                  ),
                ],
              ),
              Gap(60.h),
            ],
          ),
        ),
      ),
    );
  }
}
