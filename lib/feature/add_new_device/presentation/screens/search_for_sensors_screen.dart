import 'package:ecoshid/core/widgets/main_layout.dart';
import 'package:ecoshid/feature/add_new_device/presentation/screens/widgets/search_for_sensors_body.dart';
import 'package:flutter/material.dart';

class SearchForSensorsScreen extends StatelessWidget {
  const SearchForSensorsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const MainLayout(
      child: SearchForSensorsBody(),
    );
  }
}