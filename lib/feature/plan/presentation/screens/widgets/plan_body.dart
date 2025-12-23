import 'package:ecoshid/core/widgets/custom_app_bar.dart';
import 'package:flutter/material.dart';

class PlanBody extends StatelessWidget {
  const PlanBody({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        CustomAppBar(label: 'My Energy Plan'),
      ],
    );
  }
}