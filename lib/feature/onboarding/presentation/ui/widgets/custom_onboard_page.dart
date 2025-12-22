import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../data/models/onboard_model.dart';
import '../../cubit/onboard_cubit.dart';
import 'onboard_page.dart';
class CustomOnboardPage extends StatelessWidget {
  final PageController controller;
  const CustomOnboardPage({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return PageView.builder(
        controller: controller,
        onPageChanged: (i) {
          context.read<OnboardCubit>().updateBySwipe(i);
        },
        itemCount: OnboardModel.onboardData.length,
        itemBuilder: (context, i) {
          final item=OnboardModel.onboardData[i];
          return OnboardPage(image: item.image, title: item.title, des:item.description);
        }
    );
  }
}
