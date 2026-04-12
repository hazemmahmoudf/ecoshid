// ignore_for_file: prefer_const_constructors

import 'package:ecoshid/core/constants/app_colors.dart';
import 'package:ecoshid/core/widgets/custom_button.dart';
import 'package:ecoshid/core/widgets/widget_failure.dart';
import 'package:ecoshid/feature/home/data/models/dashboard_response.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:skeletonizer/skeletonizer.dart';

import '../../../../../core/routing/app_router.dart';
import '../../../../../core/widgets/no_device_widget.dart';
import '../../../../plan/logic/plan/plan_cubit.dart';
import '../../../../plan/logic/plan/plan_state.dart';
import '../../../../plan/presentation/screens/widgets/no_plan_widget.dart';
import '../../../logic/home/home_cubit.dart';
import '../../../logic/home/home_state.dart';
import '../../../../devices/logic/device/device_cubit.dart';
import '../../../../devices/logic/device/device_state.dart';

import 'daily_consumption_card.dart';
import 'device_card_list_view.dart';
import 'device_usage_header.dart';
import 'monthly_plan_card.dart';
import 'welcome_card.dart';

class HomeBody extends StatefulWidget {
  final bool isNewUser;

  const HomeBody({super.key, this.isNewUser = false});

  @override
  State<HomeBody> createState() => _HomeBodyState();
}

class _HomeBodyState extends State<HomeBody> {
  @override
  void initState() {
    super.initState();
    // Fetch plan data when widget initializes (like PlanBody does)
    context.read<PlanCubit>().getCurrentPlan();
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<HomeCubit, HomeState>(
      builder: (context, homeState) {
        return BlocBuilder<DeviceCubit, DeviceState>(
          builder: (context, deviceState) {
            return homeState.when(
              initial: () => Skeletonizer(
                enabled: true,
                child: _buildHomeContent(context, null),
              ),
              loading: () => Skeletonizer(
                enabled: true,
                child: _buildHomeContent(context, null),
              ),
              success: (dashboard) {
                if (dashboard.data.devices.isEmpty) {
                  return NoDeviceWidget(appBar: const WelcomeCard());
                }

                return RefreshIndicator(
                  color: AppColors.kColor,
                  onRefresh: () async {
                    await context.read<HomeCubit>().getDashboard();
                  },
                  child: _buildHomeContent(context, dashboard),
                );
              },
              error: (errorModel) => SingleChildScrollView(
                physics: const AlwaysScrollableScrollPhysics(),
                child: Column(
                  children: [
                    const WelcomeCard(),
                    SizedBox(
                      height: MediaQuery.of(context).size.height * 0.6,
                      child: WidgetFailure(
                        errorModel: errorModel,
                        onRetry: () {
                          context.read<HomeCubit>().getDashboard();
                        },
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }

  Widget _buildHomeContent(
    BuildContext context,
    DashboardResponse? dashboardResponse,
  ) {
    return SingleChildScrollView(
      physics: const AlwaysScrollableScrollPhysics(),
      child: Column(
        children: [
          WelcomeCard(),
          SizedBox(height: 32.h),
          DailyConsumptionCard(
            consumption: dashboardResponse?.data.consumption,
          ),
          SizedBox(height: 32.h),
          // Show plan card or no-plan widget based on plan data
          _buildPlanSection(
            dashboardResponse?.data.consumption.planLimit,
            dashboardResponse?.data.consumption.planProgress,
          ),
          SizedBox(height: 22.h),
          const DeviceUsageHeader(),
          SizedBox(height: 36.h),
          DeviceCardListView(),
          SizedBox(height: 24.h),
          CustomButton(
            onPressed: () {
              context.push('${AppRouter.kMainLayout}${AppRouter.kAddNewDevice}');
            },
            child: Text(
              'Add New Device',
              style: Theme.of(context).textTheme.labelLarge,
            ),
          ),
          SizedBox(height: 50.h),
        ],
      ),
    );
  }

  /// Build plan section: Show MonthlyPlanCard if plan exists, NoPlanWidget if not
  /// Uses PlanCubit state to determine plan availability (same as Plan screen)
  Widget _buildPlanSection(dynamic planLimit, dynamic planProgress) {
    return BlocBuilder<PlanCubit, PlanState>(
      builder: (context, planState) {
        return planState.when(
          initial: () => Skeletonizer(
            enabled: true,
            child: const MonthlyPlanCard(),
          ),
          loading: () => Skeletonizer(
            enabled: true,
            child: const MonthlyPlanCard(),
          ),
          success: (planResponse) {
            // Plan data exists, show MonthlyPlanCard
            return MonthlyPlanCard(
              planLimit: planLimit,
              planProgress: planProgress,
            );
          },
          error: (message) {
            // No plan found or error, show compact NoPlanWidget
            return const NoPlanWidget(
              isCompact: true,
            );
          },
        );
      },
    );
  }
}
