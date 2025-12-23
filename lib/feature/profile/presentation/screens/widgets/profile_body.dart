import 'package:ecoshid/core/widgets/custom_app_bar.dart';
import 'package:flutter/material.dart';
import 'profile_heafer_card.dart';

class ProfileBody extends StatelessWidget {
  const ProfileBody({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        CustomAppBar(label: 'Profile'),
        SizedBox(height: 24),
        ProfileHeaderCard(),
      ],
    );
  }
}
