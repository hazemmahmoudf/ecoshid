import 'package:flutter/material.dart';
import '../../../../../core/theme/app_theme.dart';

class DeviceUsageHeader extends StatelessWidget {
  const DeviceUsageHeader({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text('Most Used Devices',
              style: AppTheme.darkTheme.textTheme.headlineMedium),
        Text('All',
            style: AppTheme.darkTheme.textTheme.bodyMedium?.copyWith(
              decoration: TextDecoration.underline,
            )),    
        ],
      ),
    );
  }
}

