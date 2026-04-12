import 'package:ecoshid/core/widgets/custom_button.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:shared_preferences/shared_preferences.dart';
 
import '../../../../../core/routing/app_router.dart';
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
          onPressed: () async {
            HapticFeedback.heavyImpact();
            if (state.index == 2) {
              // Mark onboarding as completed
              final prefs = await SharedPreferences.getInstance();
              await prefs.setBool('has_seen_onboarding', true);
              if (context.mounted) {
                context.go(AppRouter.kLogin);
              }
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
