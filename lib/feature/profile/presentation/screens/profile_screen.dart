import 'package:ecoshid/core/widgets/main_layout.dart';
import 'package:ecoshid/feature/profile/presentation/screens/widgets/profile_body.dart';
import 'package:flutter/material.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const MainLayout(currentIndex: 4, child: ProfileBody());
  }
}
