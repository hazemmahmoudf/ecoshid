import 'package:ecoshid/core/routing/app_routes.dart';
import 'package:flutter/material.dart';
import '../../../../../core/theme/app_theme.dart';
import '../../../../../core/utils/navigator_extentions.dart';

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
        GestureDetector(
          onDoubleTap: () {
            context.pushNamed(AppRoutes.allDevices);
          },
          child: Text('All',
              style: AppTheme.darkTheme.textTheme.bodyMedium?.copyWith(
                decoration: TextDecoration.underline,
              )),
        ),    
        ],
      ),
    );
  }
}

