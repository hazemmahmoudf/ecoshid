  
import 'package:ecoshid/core/widgets/custom_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
  
import '../../../../../core/routing/app_router.dart';
import 'daily_consumption_card.dart';
import 'device_card_list_view.dart';
import 'device_usage_header.dart';
import 'monthly_plan_card.dart';
import 'welcome_card.dart';

class HomeBody extends StatelessWidget {
  const HomeBody({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        children: [
          Container(
            decoration: BoxDecoration(borderRadius: BorderRadius.circular(16)),
            child: Column(
              children: [
                const WelcomeCard(),
                SizedBox(height: 32.h),
                const DailyConsumptionCard(),
                SizedBox(height: 32.h),
                const MonthlyPlanCard(),
                SizedBox(height: 22.h),
                const DeviceUsageHeader(),
                SizedBox(height: 16.h),
                const DeviceCardListView(),
                SizedBox(height: 24.h),
                CustomButton(
                  onPressed: () {
                    context.go(
                       AppRouter.kAddNewDevice,
                    );
                  },
                  child: Text(
                    'Add New Device',
                    style: Theme.of(context).textTheme.labelLarge,
                  ),
                ),
                SizedBox(height: 100.h),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
