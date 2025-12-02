import 'package:flutter/animation.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter/material.dart';
import '../../../../../core/routing/app_routes.dart';
import '../../../../../core/utils/navigator_extentions.dart';
import '../../../../../core/widgets/app_button.dart';
import '../../cubit/onboard_cubit.dart';

class OnboardActionButton extends StatelessWidget {

  final PageController controller;
  const OnboardActionButton({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return  BlocBuilder<OnboardCubit, OnboardState>(
      builder: (context, state) {
        final cubit = context.read<OnboardCubit>();
        return AppButton(text: state.title, onPressed: () {
          HapticFeedback.heavyImpact();
          if (state.index == 2) {
            context.pushNamed(AppRoutes.register);
            return;
          }
          final newIndex=state.index+1;
          cubit.changeIndex();
          controller.animateToPage(
            newIndex, duration: Duration(milliseconds: 300), curve:Curves.easeInCirc,
          );
        }, borderRadius: 16.r,height: 48.h,);
      },
    );
  }
}
