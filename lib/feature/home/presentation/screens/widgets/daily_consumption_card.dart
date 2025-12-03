import 'package:flutter/material.dart';
import '../../../../../core/constants/app_colors.dart';
import '../../../../../core/theme/app_theme.dart';

class DailyConsumptionCard extends StatelessWidget {
  const DailyConsumptionCard({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white.withAlpha(10),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: AppColors.borderLineColor,
          width: 0.1,
        ),
      ),
      height: 131,
      child: Padding(
        padding: const EdgeInsets.symmetric(
          vertical: 16.0,
          horizontal: 8.0,
        ),
        child: Column(
          children: [
            Row(
              children: [
                Text(
                  'Today',
                  style: AppTheme.darkTheme.textTheme.headlineMedium,
                ),
                Spacer(),
                Text(
                  '22 sep , 2025',
                  style: AppTheme.darkTheme.textTheme.bodyLarge,
                ),
              ],
            ),
            Divider(
              // indent: 1,
              // endIndent: 2,
              color: AppColors.borderLineColor,
              thickness: 1.5,
            ),
            Row(
              children: [
                
              ],
            ),
          ],
        ),
      ),
    );
  }
}

