import 'package:ecoshid/core/widgets/custom_app_bar.dart';
import 'package:flutter/material.dart';

class SearchForSensorsBody extends StatelessWidget {
  const SearchForSensorsBody({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        CustomAppBar(label: 'Searching for Sensors'),
      ],
    );
  }
}