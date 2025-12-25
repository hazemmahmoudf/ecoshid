import 'package:ecoshid/core/routing/app_routes.dart';
import 'package:flutter/material.dart';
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
              style: Theme.of(context).textTheme.headlineMedium),
        GestureDetector(
          onDoubleTap: () {
            context.pushNamed(AppRoutes.allDevices);
          },
          child: Text('All',
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                decoration: TextDecoration.underline,
              )),
        ),    
        ],
      ),
    );
  }
}

