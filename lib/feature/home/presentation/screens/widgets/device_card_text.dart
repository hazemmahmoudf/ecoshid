import 'package:auto_size_text/auto_size_text.dart';
import 'package:flutter/material.dart';
import '../../../../../core/constants/app_colors.dart';
 class DeviceCardText extends StatelessWidget {
  const DeviceCardText({
    super.key,
    required this.title,
    required this.consumption,
    required this.location,
    required this.isOn,
  });

  final String title;
  final String consumption;
  final String location;
  final bool isOn;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 12.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AutoSizeText(
            title,
            style: Theme.of(context).textTheme.headlineSmall,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            textScaleFactor: 1,
          ),
          AutoSizeText(
            consumption,
            style: Theme.of(context).textTheme.headlineMedium?.copyWith(
              color: isOn ? AppColors.secondaryColorLight : AppColors.background2Color,
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            textScaleFactor: 1,
          ),
          AutoSizeText(
            location,
            style: Theme.of(context).textTheme.bodyMedium,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            textScaleFactor: 1,
          ),
        ],
      ),
    );
  }
}
