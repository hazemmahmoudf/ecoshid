import 'package:ecoshid/core/widgets/main_layout.dart';
import 'package:ecoshid/feature/reports/presentation/ui/widgets/reports_body.dart';
import 'package:flutter/material.dart';

class ReportsScreen extends StatelessWidget {
  const ReportsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const MainLayout(currentIndex: 1,
    child: ReportsBody());
  }
}
