import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'daily_consumption_card.dart';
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
              SizedBox(height: 32.h,),
              MonthlyPlanCard(),
            ],
          ),
        ),
      ],
    );
  }
}

class MonthlyPlanCard extends StatelessWidget {
  const MonthlyPlanCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container();
  }
}