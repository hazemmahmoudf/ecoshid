import 'package:ecoshid/core/widgets/main_layout.dart';
import 'package:ecoshid/feature/plan/presentation/screens/widgets/monthly_plan_body.dart';
import 'package:flutter/material.dart';

class MonthlyPlanScreen extends StatelessWidget {
  const MonthlyPlanScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return MainLayout(child: MonthlyPlanBody(),);
  }
}