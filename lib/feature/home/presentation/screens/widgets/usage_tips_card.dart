import 'package:flutter/material.dart';
import '../../../../../core/theme/app_theme.dart';

class UsageTipsCard extends StatelessWidget {
  const UsageTipsCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.centerLeft,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                Icons.circle,
                size: 8, // حجم النقطة
                color: Colors.white, // لون النقطة
              ),
              Text(
                'You’ve used 70% of your monthly limit.',
                style: AppTheme.darkTheme.textTheme.bodySmall,
              ),
            ],
          ),
          SizedBox(height: 16),
          Row(
            children: [
              Icon(
                Icons.circle,
                size: 8, // حجم النقطة
                color: Colors.black, // لون النقطة
              ),
              Text(
                'Keep saving to avoid extra charges.',
                style: AppTheme.darkTheme.textTheme.bodySmall,
              ),
            ],
          ),
        ],
      ),
    );
  }
}
