import 'package:flutter/material.dart';

import 'widgets/edit_locations_body.dart';

class EditLocationsScreen extends StatelessWidget {
  const EditLocationsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const EditLocationsBody(
      locationName: '',
    );
  }
}
