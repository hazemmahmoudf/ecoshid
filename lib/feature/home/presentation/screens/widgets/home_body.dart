// ignore_for_file: prefer_const_constructors

import 'package:ecoshid/core/utils/request_state.dart';
import 'package:ecoshid/core/widgets/custom_button.dart';
import 'package:ecoshid/core/widgets/widget_failure.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:skeletonizer/skeletonizer.dart';

import '../../../../../core/constants/app_colors.dart';
import '../../../../../core/routing/app_router.dart';
import '../../../../../core/widgets/no_device_widget.dart';
import '../../../../devices/logic/device/device_cubit.dart';
import '../../../../devices/logic/device/device_state.dart';
import 'daily_consumption_card.dart';
import 'device_card_list_view.dart';
import 'device_usage_header.dart';
import 'monthly_plan_card.dart';
import 'welcome_card.dart';

class HomeBody extends StatelessWidget {
  final bool isNewUser;

  const HomeBody({super.key, this.isNewUser = false});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<DeviceCubit, DeviceState>(
      builder: (context, state) {
        if(state.getDevicesStatus==RequestState.loading){
          return Skeletonizer(
              enabled: true,
              child: _buildHomeContent(context));
        }
        if(state.getDevicesStatus==RequestState.success) {
          if (state.allDevices.isEmpty) {
            return NoDeviceWidget(appBar: const WelcomeCard());
          }
          return _buildHomeContent(context);
        }
        else{
          return WidgetFailure(appBar: const WelcomeCard(),);
        }
      },
    );
  }

  Widget _buildHomeContent(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        children: [
          WelcomeCard(),
          SizedBox(height: 32.h),
          const DailyConsumptionCard(),
          SizedBox(height: 32.h),
          const MonthlyPlanCard(),
          SizedBox(height: 22.h),
          const DeviceUsageHeader(),
          SizedBox(height: 36.h),
          const DeviceCardListView(),
          SizedBox(height: 24.h),
          CustomButton(
            onPressed: () {
              context.push('${AppRouter.kMainLayout}${AppRouter.kAddNewDevice}');
            },
            child: Text(
              'Add New Device',
              style: Theme
                  .of(context)
                  .textTheme
                  .labelLarge,
            ),
          ),
          SizedBox(height: 50.h),
        ],
      ),
    );
  }

}