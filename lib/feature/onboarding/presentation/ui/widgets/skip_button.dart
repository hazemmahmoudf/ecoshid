import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:shared_preferences/shared_preferences.dart';

  
  
import '../../../../../core/routing/app_router.dart';
import '../../cubit/onboard_cubit.dart';
import '../../cubit/onboard_state.dart';
class SkipButton extends StatelessWidget {
  const SkipButton({super.key});

  @override
  Widget build(BuildContext context) {
    return  Positioned(
      top: 40.h,
      right: 5.w,
      child: BlocBuilder<OnboardCubit, OnboardState>(
        builder: (context, state) {
          return GestureDetector(
              onTap: () async {
                HapticFeedback.heavyImpact();
                if(state.index<2){
                  // Mark onboarding as completed when skipping
                  final prefs = await SharedPreferences.getInstance();
                  await prefs.setBool('has_seen_onboarding', true);
                  if (context.mounted) {
                    context.go(AppRouter.kLogin);
                  }
                }
              },
              child: Text(state.skip,style: Theme.of(context).textTheme.bodyMedium,));
        },
      ),
    );
  }
}
