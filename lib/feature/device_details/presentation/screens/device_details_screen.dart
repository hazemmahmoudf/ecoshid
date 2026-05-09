import 'package:ecoshid/core/widgets/app_background.dart';
import 'package:ecoshid/core/widgets/custom_snackbar.dart';
import 'package:ecoshid/core/widgets/widget_failure.dart';
import 'package:ecoshid/feature/device_details/logic/delete_device/delete_device_cubit.dart';
import 'package:ecoshid/feature/device_details/logic/delete_device/delete_device_state.dart';
import 'package:ecoshid/feature/device_details/logic/update_status/update_status_cubit.dart';
import 'package:ecoshid/feature/device_details/logic/update_status/update_status_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:skeletonizer/skeletonizer.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_icons.dart';
import '../../../../core/di/dependency_injection.dart';
import '../../../../core/routing/app_router.dart';
import '../../../../core/shared/models/device_model.dart';
import '../../../../core/widgets/custom_app_bar.dart';
import '../../../../core/widgets/custom_button.dart';
import '../../../../core/widgets/show_confirm_dialog.dart';
import '../../../../core/widgets/tips_widget.dart';
import '../../../all_devices/logic/all_devices/all_devices_cubit.dart';
import '../../data/models/health_model.dart';
import '../../logic/device_details/device_details_cubit.dart';
import '../../logic/device_details/device_details_state.dart';
import '../widget/action_button.dart';
import '../widget/card_details.dart';
import '../widget/usage_summary.dart';

class DeviceDetailsScreen extends StatelessWidget {
  const DeviceDetailsScreen({super.key, required this.deviceId});

  final String deviceId;

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (_) =>
              getIt<DeviceDetailsCubit>()..getDeviceDetails(deviceId),
        ),
        BlocProvider(create: (_) => getIt<DeleteDeviceCubit>()),
        BlocProvider(create: (_) => getIt<UpdateStatusCubit>()),
      ],
      child: MultiBlocListener(
        listeners: [
          BlocListener<DeleteDeviceCubit, DeleteDeviceState>(
            listener: (context, state) {
              state.whenOrNull(
                loading: () => EasyLoading.show(status: 'Deleting...'),
                success: (message) {
                  EasyLoading.dismiss();
                  CustomSnackBar.showSuccess(context, message);
                  getIt<AllDevicesCubit>().getAllDevices();
                  context.pop();
                },
                error: (message) {
                  EasyLoading.dismiss();
                  CustomSnackBar.showError(context, message);
                },
              );
            },
          ),

          BlocListener<UpdateStatusCubit, UpdateStatusState>(
            listener: (context, state) {
              state.whenOrNull(
                loading: () {},
                success: () {
                  EasyLoading.dismiss();
                  final cubit = context.read<DeviceDetailsCubit>();

                  cubit.state.whenOrNull(
                    success: (device, health, recommendation) {
                      final newStatus = device?.status == "ON" ? "OFF" : "ON";

                      cubit.updateStatusLocally(newStatus);
                    },
                  );
                },
                failure: (message) {
                  EasyLoading.dismiss();
                  CustomSnackBar.showError(context, message);
                },
              );
            },
          ),
        ],
        child: Scaffold(
          body: AppBackground(
            child: SafeArea(
              child: Padding(
                padding: const EdgeInsets.only(top: 24),
                child: Column(
                  children: [
                    const Padding(
                      padding: EdgeInsets.symmetric(horizontal: 16),
                      child: CustomAppBar(label: 'Device Details'),
                    ),

                    Expanded(
                      child:
                          BlocBuilder<DeviceDetailsCubit, DeviceDetailsState>(
                            builder: (context, state) {
                              return state.maybeWhen(
                                loading: () => Skeletonizer(
                                  enabled: true,
                                  child: _buildDetailsContent(
                                    context,
                                    null,
                                    null,
                                    null,
                                    true,
                                  ),
                                ),
                                success: (device, health, recommendation) =>
                                    _buildDetailsContent(
                                      context,
                                      device,
                                      health,
                                      recommendation,
                                      false,
                                    ),
                                error: (errorModel) => Padding(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 16,
                                  ),
                                  child: WidgetFailure(
                                    errorModel: errorModel,
                                    onRetry: () => context
                                        .read<DeviceDetailsCubit>()
                                        .getDeviceDetails(deviceId),
                                  ),
                                ),
                                orElse: () => const SizedBox.shrink(),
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
      ),
    );
  }

  Widget _buildDetailsContent(
    BuildContext context,
    DeviceModel? device,
    HealthModel? health,
    String? recommendation,
    bool isLoading,
  ) {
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
              SizedBox(height: 20.h),
              CardDetails(device: device),

              SizedBox(height: 24.h),
              UsageSummary(
                health: health,
                device: device,
                isLoading: isLoading,
              ),

              SizedBox(height: 24.h),
              TipsWidget(
                messageRecommendation:
                    recommendation ??
                    "Try reducing usage during peak hours to save energy.",
              ),

              SizedBox(height: 32.h),

              BlocBuilder<UpdateStatusCubit, UpdateStatusState>(
                builder: (context, statusState) {
                  final isStatusLoading = statusState.maybeWhen(
                    loading: () => true,
                    orElse: () => false,
                  );

                  return CustomButton(
                    isActive: device?.status == "ON",
                    isLoading: isStatusLoading,

                    onPressed: (device == null || isStatusLoading || isLoading)
                        ? null
                        : () {
                            final nextStatus = device.status == "ON"
                                ? "OFF"
                                : "ON";

                            context
                                .read<UpdateStatusCubit>()
                                .emitUpdateDeviceStatus(deviceId, nextStatus);
                          },

                    borderRadius: 32,
                    child: SvgPicture.asset(
                      AppIcons.off2,
                      colorFilter: const ColorFilter.mode(
                        Colors.white,
                        BlendMode.srcIn,
                      ),
                    ),
                  );
                },
              ),

              SizedBox(height: 30.h),

              Row(
                children: [
                  Expanded(
                    child: ActionButton(
                      label: "Edit",
                      backgroundColor: AppColors.forestGreen,
                      onPressed: () {
                        context.push(
                          "${AppRouter.kMainLayout}${AppRouter.kAddNewDevice}",
                          extra: device,
                        );
                      },
                    ),
                  ),
                  SizedBox(width: 16.w),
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
                            context.read<DeleteDeviceCubit>().deleteDevice(
                              deviceId,
                            );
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
