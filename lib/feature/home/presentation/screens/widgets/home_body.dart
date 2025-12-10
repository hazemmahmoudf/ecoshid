import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'daily_consumption_card.dart';
import 'device_card_list_view.dart';
import 'device_usage_header.dart';
import 'monthly_plan_card.dart';
import 'welcome_card.dart';

class HomeBody extends StatelessWidget {
  const HomeBody({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          decoration: BoxDecoration(borderRadius: BorderRadius.circular(16)),
          child: Column(
            children: [
              WelcomeCard(),
              SizedBox(height: 32.h),
              DailyConsumptionCard(),
              SizedBox(height: 32.h),
              MonthlyPlanCard(),
              SizedBox(height: 22.h),
              DeviceUsageHeader(),
              SizedBox(height: 16.h),
              DeviceCardListView(),
              SizedBox(height: 116.h),
            ],
          ),
        ),
      ],
    );
  }
}

