import 'package:ecoshid/core/constants/app_colors.dart';
import 'package:ecoshid/core/routing/routes.dart';
import 'package:ecoshid/core/widgets/custom_button.dart';
import 'package:ecoshid/core/widgets/widget_failure.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:skeletonizer/skeletonizer.dart';
import '../../../../../core/widgets/no_device_widget.dart';
import '../../data/models/dashboard_data.dart';
import '../../logic/home/home_cubit.dart';
import '../../logic/home/home_state.dart';
import 'daily_consumption_card.dart';
import 'device_card_list_view.dart';
import 'device_usage_header.dart';
import 'monthly_plan_card.dart';
import 'welcome_card.dart';

class HomeBody extends StatelessWidget {
  const HomeBody({super.key});

  @override
  Widget build(BuildContext context) {
    return RefreshIndicator(
      color: AppColors.kColor,
      backgroundColor:AppColors.backGroundColor,
      onRefresh: () async {
        await context.read<HomeCubit>().getDashboard();
      },
      child: SingleChildScrollView(
        physics: const AlwaysScrollableScrollPhysics(),
        padding: EdgeInsets.only(bottom: 24.h),
        child: Column(
          children: [
            const WelcomeCard(),

            SizedBox(height: 20.h),

            BlocBuilder<HomeCubit, HomeState>(
              builder: (context, state) {
                final isLoading = state.maybeWhen(
                  loading: () => true,
                  initial: () => true,
                  orElse: () => false,
                );

                return Skeletonizer(
                  enabled: isLoading,
                  child: state.when(
                    initial: () => _buildContent(context, null, true),

                    loading: () => _buildContent(context, null, true),

                    success: (dashboard) {
                      if (dashboard.devices.isEmpty) {
                        return const NoDeviceWidget(appBar:SizedBox.shrink());
                      }

                      return _buildContent(
                        context,
                        dashboard,
                        false,
                      );
                    },

                    error: (errorModel) => _buildError(
                      context,
                      errorModel,
                    ),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildError(BuildContext context, errorModel) {
    return SizedBox(
      height: MediaQuery.of(context).size.height * 0.7,
      child: Padding(
        padding: EdgeInsets.only(top: 18.h),
        child: WidgetFailure(
          errorModel: errorModel,
          onRetry: () => context.read<HomeCubit>().getDashboard(),
        ),
      ),
    );
  }

  Widget _buildContent(
      BuildContext context,
      DashboardData? dashboard,
      bool isLoading,
      ) {
    return ConstrainedBox(
      constraints: BoxConstraints(
        minHeight: MediaQuery.of(context).size.height * 0.7,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          DailyConsumptionCard(
            consumption: dashboard?.consumption,
          ),

          SizedBox(height: 10.h),

          MonthlyPlanCard(
            planLimit: dashboard?.consumption.planLimit,
            planProgress: dashboard?.consumption.planProgress,
            monthlyConsumption: dashboard?.consumption.month,
          ),

          SizedBox(height: 16.h),

          const DeviceUsageHeader(),

          SizedBox(height: 10.h),

          DeviceCardListView(
            devices: dashboard?.devices ?? [],
            isLoading: isLoading,
          ),

          SizedBox(height: 18.h),

          CustomButton(
            onPressed: () {
              context.push(
                '${Routes.mainLayout}${Routes.addNewDevice}',
              );
            },
            child: Text(
              'Add New Device',
              style: Theme.of(context).textTheme.labelMedium?.copyWith(
                fontSize: 14.sp,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),

          SizedBox(height: 30.h),
        ],
      ),
    );
  }
}