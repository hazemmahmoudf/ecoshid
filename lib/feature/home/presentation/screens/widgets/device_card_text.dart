import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import '../../../../../core/constants/app_colors.dart';

class DeviceCardText extends StatelessWidget {
  const DeviceCardText({
    super.key,
    required this.title,
    required this.consumption,
    required this.location,
    required this.isOn,
    this.forHome = false,
  });

  final String title;
  final String consumption;
  final String location;
  final bool isOn;
  final bool forHome ;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        return ConstrainedBox(
          constraints: BoxConstraints(
            maxHeight: 55.h, // أقصى ارتفاع للكارد للنصوص
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Flexible(
                child: Text(
                  title,
                  style: Theme.of(context).textTheme.bodyLarge,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  softWrap: true,
                ),
              ),
              const Gap(4),
              Flexible(
                child: Text(
                  consumption,
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    color: isOn
                        ? AppColors.secondaryColorLight
                        : AppColors.background2Color,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  softWrap: true,
                ),
              ),
           if (forHome==true)
            ... [
              const Gap(4),
              Flexible(
                child: Text(
                  location,
                  style: Theme.of(context).textTheme.bodyMedium,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  softWrap: true,
                ),
              ),]
            ],
          ),
        );
      },
    );
  }
}