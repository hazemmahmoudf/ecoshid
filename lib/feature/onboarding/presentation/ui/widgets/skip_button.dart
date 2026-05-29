import 'package:ecoshid/core/routing/routes.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../cubit/onboard_cubit.dart';
import '../../cubit/onboard_state.dart';

class SkipButton extends StatelessWidget {
  const SkipButton({super.key});

  @override
  Widget build(BuildContext context) {
    final topPadding = MediaQuery.of(context).padding.top;

    return Positioned(
      top: topPadding + 8.h,
      right: 16.w,
      child: BlocBuilder<OnboardCubit, OnboardState>(
        builder: (context, state) {
          return GestureDetector(
            onTap: () async {
              HapticFeedback.lightImpact();

              final prefs = await SharedPreferences.getInstance();
              await prefs.setBool('has_seen_onboarding', true);

              if (context.mounted) {
                context.go(Routes.login);
              }
            },
            child: Text(
              state.skip,
              style: Theme.of(context).textTheme.bodyMedium
            ),
          );
        },
      ),
    );
  }
}