import 'package:flutter/material.dart';

import 'widgets/edit_badges_body.dart';

class EditBadgesScreen extends StatelessWidget {
  const EditBadgesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const EditBadgesBody(
      badgeName: '',
      iconUrl: '',
    );
  }
}
