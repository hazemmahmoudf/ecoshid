import 'package:flutter/material.dart';
import '../../../../../core/theme/app_theme.dart';
class DeviceCardText extends StatelessWidget {
  const DeviceCardText({
    super.key,
    required this.title,
    required this.consumption,
    required this.location,
    required this.isOn,
    required this.activeColor,
  });

  final String title;
  final String consumption;
  final String location;
  final bool isOn;
  final Color activeColor;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 12.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: AppTheme.darkTheme.textTheme.headlineSmall,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
          Text(
            consumption,
            style: AppTheme.darkTheme.textTheme.headlineMedium?.copyWith(
              color: isOn ? activeColor : Colors.white,
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
          Text(
            location,
            style: AppTheme.darkTheme.textTheme.bodyMedium,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }
}
