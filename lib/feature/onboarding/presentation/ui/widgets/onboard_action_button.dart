import 'package:ecoshid/core/widgets/custom_buttom.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter/material.dart';
import '../../../../../core/routing/app_routes.dart';
import '../../../../../core/utils/navigator_extentions.dart';
import '../../cubit/onboard_cubit.dart';
import '../../cubit/onboard_state.dart';

class OnboardActionButton extends StatelessWidget {
  final PageController controller;
  const OnboardActionButton({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<OnboardCubit, OnboardState>(
      builder: (context, state) {
        final cubit = context.read<OnboardCubit>();
        return CustomButton(
          onPressed: () {
            HapticFeedback.heavyImpact();
            if (state.index == 2) {
              context.pushNamed(AppRoutes.login);
              return;
            }
            final newIndex = state.index + 1;
            cubit.updatePage();
            controller.animateToPage(
              newIndex,
              duration: const Duration(milliseconds: 300),
              curve: Curves.easeInCirc,
            );
          },
          child: Text(
            state.title,
            style: Theme.of(context).textTheme.headlineMedium,
          ),
        );
      },
    );
  }
}
