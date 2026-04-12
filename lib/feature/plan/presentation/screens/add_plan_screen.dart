import 'package:ecoshid/feature/plan/logic/plan/plan_cubit.dart';
import 'package:ecoshid/feature/plan/presentation/screens/widgets/add_plan_body.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/di/dependency_injection.dart';

class AddPlanScreen extends StatelessWidget {
  const AddPlanScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => getIt<PlanCubit>(),
      child: const AddPlanBody(),
    );
  }
}