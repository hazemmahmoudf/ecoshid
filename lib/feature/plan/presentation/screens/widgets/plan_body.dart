import 'package:ecoshid/core/widgets/custom_app_bar.dart';
import 'package:ecoshid/core/widgets/widget_failure.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:skeletonizer/skeletonizer.dart';
import '../../../../../core/utils/request_state.dart';
import '../../../../../core/widgets/no_device_widget.dart';
import '../../../../../core/widgets/tips_widget.dart';
import '../../../../devices/logic/device/device_cubit.dart';
import '../../../../devices/logic/device/device_state.dart';
import '../../../logic/plan/plan_cubit.dart';
import '../../../logic/plan/plan_state.dart';
import 'no_plan_widget.dart';
import 'energy_plan_over_view_card.dart';

class PlanBody extends StatefulWidget {
  const PlanBody({super.key});

  @override
  State<PlanBody> createState() => _PlanBodyState();
}

class _PlanBodyState extends State<PlanBody> {
  @override
  void initState() {
    super.initState();
    // Fetch plan data when widget initializes
    context.read<PlanCubit>().getCurrentPlan();
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<DeviceCubit, DeviceState>(
      builder: (context, deviceState) {
        // Step 1: Check if devices exist
        if (deviceState.getDevicesStatus == RequestState.loading) {
          return Skeletonizer(
            enabled: true,
            child: _buildSkeletonContent(context),
          );
        } else if (deviceState.getDevicesStatus == RequestState.success) {
          // No devices case
          if (deviceState.allDevices.isEmpty) {
            return NoDeviceWidget(
              appBar: const CustomAppBar(
                label: 'My Energy Plan',
                showBackIcon: false,
              ),
            );
          }

          // Step 2: Devices exist - load plan data
          return BlocBuilder<PlanCubit, PlanState>(
            builder: (context, planState) {
              return planState.when(
                initial: () => Skeletonizer(
                  enabled: true,
                  child: _buildSkeletonContent(context),
                ),
                loading: () => Skeletonizer(
                  enabled: true,
                  child: _buildSkeletonContent(context),
                ),
                success: (planResponse) =>
                    _planBody(context, planResponse, null),
                error: (message) => _planBody(context, null, message),
              );
            },
          );
        } else {
          // Device fetch error
          return Column(
            children: [
              const CustomAppBar(
                label: 'My Energy Plan',
                showBackIcon: false,
              ),
              SizedBox(height: 100.h),
              WidgetFailure(
                errorModel: deviceState.errorModel,
                onRetry: () {
                  context.read<DeviceCubit>().getDevices();
                },
              ),
            ],
          );
        }
      },
    );
  }
}

Widget _planBody(
  BuildContext context,
  dynamic planResponse,
  String? errorMessage,
) {
  // Show NoPlanWidget if no plan exists
  if ((planResponse == null && errorMessage != null) || planResponse == null) {
    return NoPlanWidget(
      appBar: const CustomAppBar(
        label: 'My Energy Plan',
        showBackIcon: false,
      ),
    );
  }

  return SingleChildScrollView(
    physics: const AlwaysScrollableScrollPhysics(),
    child: Column(
      children: [
        const CustomAppBar(
          label: 'My Energy Plan',
          showBackIcon: false,
          isPlanScreen: true,
        ),
        SizedBox(height: 24.h),
        EnergyPlanOverviewCard(
          planResponse: planResponse,
          onEditComplete: () {
            // Refresh plan data when edit is complete
            context.read<PlanCubit>().getCurrentPlan();
          },
        ),
        TipsWidget(messageRecommendation: planResponse.recommendation ?? ''),
      ],
    ),
  );
}

/// Build skeleton content for loading state
/// Shows CustomAppBar, EnergyPlanOverviewCard, TipsWidget wrapped in Skeletonizer
Widget _buildSkeletonContent(BuildContext context) {
  return SingleChildScrollView(
    physics: const AlwaysScrollableScrollPhysics(),
    child: Column(
      children: [
        const CustomAppBar(
          label: 'My Energy Plan',
          showBackIcon: false,
        ),
        SizedBox(height: 24.h),
        const EnergyPlanOverviewCard(planResponse: null),
        const TipsWidget(),
      ],
    ),
  );
}