import 'package:flutter/material.dart';
import 'package:percent_indicator/flutter_percent_indicator.dart';
import '../../../../../core/theme/app_theme.dart';

class PresentIndicator extends StatelessWidget {
  const PresentIndicator({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return CircularPercentIndicator(
      radius: 95.0,
      lineWidth: 20.0,
      percent: 0.3,
      circularStrokeCap:
          CircularStrokeCap.round,
      backgroundColor: Colors.white,
      progressColor: Colors.green,
      center: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            'Complete:',
            style: AppTheme.darkTheme.textTheme.bodyMedium,
          ),
          SizedBox(height: 4),
          Text(
            '70%',
            style: AppTheme.darkTheme.textTheme.headlineMedium,
          ),
        ],
      ),
    );
  }
}
