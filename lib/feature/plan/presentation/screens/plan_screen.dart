import 'package:ecoshid/core/widgets/main_layout.dart';
import 'package:ecoshid/feature/plan/presentation/screens/widgets/plan_body.dart';
import 'package:flutter/material.dart';

class PlanScreen extends StatelessWidget {
  const PlanScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const MainLayout(currentIndex: 2,
    child: PlanBody(),);
  }
}