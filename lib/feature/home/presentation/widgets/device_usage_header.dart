
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../../core/routing/app_router.dart';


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
          Text('Most Used Devices:',
              style: Theme.of(context).textTheme.titleMedium),
          GestureDetector(
            onTap: () {
              context.push( AppRouter.kMainLayout, extra: {'initialIndex': 3},);
            },
            child: Text('All',
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    decoration: TextDecoration.underline
                )),
          ),
        ],
      ),
    );
  }
}