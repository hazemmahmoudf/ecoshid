import 'package:ecoshid/feature/home/presentation/screens/widgets/home_body.dart';
import 'package:flutter/material.dart';
import '../../../../core/widgets/main_layout.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const MainLayout(
      currentIndex: 0,
      child: HomeBody(),
    );}
}
