import 'package:ecoshid/feature/plan/data/models/current_plan_response.dart';
import 'package:ecoshid/feature/plan/logic/plan/plan_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/di/dependency_injection.dart';
import '../../logic/add_plan/add_plan_cubit.dart';
import '../widgets/add_plan_body.dart';

class AddPlanScreen extends StatefulWidget {
  const AddPlanScreen({super.key,  this.planResponse});
  final CurrentPlanResponse? planResponse;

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
      child: AddPlanBody(formKey: _formKey, planResponse: widget.planResponse),
    );
  }
}
