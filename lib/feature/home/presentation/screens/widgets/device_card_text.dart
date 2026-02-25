import 'package:auto_size_text/auto_size_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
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
    return LayoutBuilder(
      builder: (context, constraints) {
        return ConstrainedBox(
          constraints: BoxConstraints(
            maxHeight: 70.h, // أقصى ارتفاع للكارد للنصوص
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Flexible(
                child: AutoSizeText(
                  title,
                  style: Theme.of(context).textTheme.headlineSmall,
                  maxLines: 1,
                  minFontSize: 12,
                  overflow: TextOverflow.ellipsis,
                  softWrap: true,
                ),
              ),
              Flexible(
                child: AutoSizeText(
                  consumption,
                  style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                    color: isOn
                        ? AppColors.secondaryColorLight
                        : AppColors.background2Color,
                  ),
                  maxLines: 1,
                  minFontSize: 10,
                  overflow: TextOverflow.ellipsis,
                  softWrap: true,
                ),
              ),
              Flexible(
                child: AutoSizeText(
                  location,
                  style: Theme.of(context).textTheme.bodyMedium,
                  maxLines: 1,
                  minFontSize: 10,
                  overflow: TextOverflow.ellipsis,
                  softWrap: true,
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}