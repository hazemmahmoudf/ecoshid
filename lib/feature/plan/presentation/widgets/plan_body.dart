import 'package:ecoshid/core/constants/app_colors.dart';
import 'package:ecoshid/core/widgets/custom_app_bar.dart';
import 'package:ecoshid/core/widgets/no_device_widget.dart';
import 'package:ecoshid/feature/all_devices/logic/all_devices/all_devices_cubit.dart'; // استيراد AllDevicesCubit
import 'package:ecoshid/feature/all_devices/logic/all_devices/all_devices_state.dart';
import 'package:ecoshid/feature/home/logic/home/home_cubit.dart';
import 'package:ecoshid/feature/plan/data/models/current_plan_response.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:skeletonizer/skeletonizer.dart';
import '../../../../../core/networking/api_error_model.dart';
import '../../../../../core/widgets/tips_widget.dart';
import '../../../../../core/widgets/widget_failure.dart';
import '../../logic/plan/plan_cubit.dart';
import '../../logic/plan/plan_state.dart';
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
    _loadData();
  }

  void _loadData() {
    context.read<PlanCubit>().getCurrentPlan();
    context.read<AllDevicesCubit>().getAllDevices();
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AllDevicesCubit, AllDevicesState>(
      builder: (context, deviceState) {
        return deviceState.maybeWhen(
          success: (devices, _, _, _) {
            if (devices.isEmpty) {
              return RefreshIndicator(
                color: AppColors.kColor,
                onRefresh: () async => _loadData(),
                child: SingleChildScrollView(
                  physics: const AlwaysScrollableScrollPhysics(),
                  child: NoDeviceWidget(
                    appBar: const CustomAppBar(
                      label: 'My Energy Plan',
                      showBackIcon: false,
                    ),
                  ),
                ),
              );
            }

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
                  error: (error) => _planBody(context, null, error),
                );
              },
            );
          },
          error: (error) => _planBody(context, null, error),
          orElse: () => Skeletonizer(
            enabled: true,
            child: _buildSkeletonContent(context),
          ),
        );
      },
    );
  }
}


Widget _planBody(
    BuildContext context,
    CurrentPlanResponse? planResponse,
    ApiErrorModel? error,
    ) {
  if (planResponse == null) {
    if (error?.code == 404) {
      return NoPlanWidget(
        appBar: CustomAppBar(
          label: 'My Energy Plan',
          showBackIcon: false,
          planResponse: planResponse,
        ),
      );
    } else {
      return Column(
        children: [
          CustomAppBar(
            label: 'My Energy Plan',
            showBackIcon: false,
            planResponse: planResponse,
          ),
          SizedBox(height: 100.h),
          WidgetFailure(
            errorModel: error,
            onRetry: () {
              context.read<PlanCubit>().getCurrentPlan();
            },
          ),
        ],
      );
    }
  }

  return RefreshIndicator(
    color: AppColors.kColor,
    onRefresh: () async {
      context.read<PlanCubit>().getCurrentPlan();
      context.read<AllDevicesCubit>().getAllDevices();
    },
    child: SingleChildScrollView(
      physics: const AlwaysScrollableScrollPhysics(),
      child: Column(
        children: [
           CustomAppBar(
            label: 'My Energy Plan',
            showBackIcon: false,
            isPlanScreen: true,
            planResponse: planResponse,
          ),
          SizedBox(height: 24.h),
          EnergyPlanOverviewCard(
            planResponse: planResponse,
            onEditComplete: () {
              context.read<HomeCubit>().getDashboard();
              context.read<PlanCubit>().getCurrentPlan();
            },
          ),
          TipsWidget(messageRecommendation: planResponse.recommendation ),
        ],
      ),
    ),
  );
}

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