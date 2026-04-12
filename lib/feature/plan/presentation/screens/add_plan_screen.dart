import 'package:ecoshid/feature/plan/logic/add_plan/add_plan_cubit.dart';
import 'package:ecoshid/feature/plan/logic/plan/plan_cubit.dart';
import 'package:ecoshid/feature/plan/presentation/screens/widgets/add_plan_body.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/di/dependency_injection.dart';

class AddPlanScreen extends StatefulWidget {
  const AddPlanScreen({super.key});

  @override
  State<AddPlanScreen> createState() => _AddPlanScreenState();
}

class _AddPlanScreenState extends State<AddPlanScreen> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (context) => getIt<AddPlanCubit>()),
        BlocProvider(create: (context) => getIt<PlanCubit>()),
      ],
      child: AddPlanBody(formKey: _formKey),
    );
  }
}
