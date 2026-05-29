import 'package:ecoshid/core/constants/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gap/gap.dart';


class InfoTile extends StatelessWidget {
  const InfoTile({
    super.key,
    required this.label,
    required this.value,
    required this.icon,
    this.isPower = false, required this.type,
  });
  final String label;
  final String value;
  final String type;
  final String icon;
  final bool isPower;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SvgPicture.asset(icon, width: 22.w, height: 22.h),
            Expanded(
              child: Text(
                ' $label :',
                style: Theme.of(
                  context,
                ).textTheme.bodySmall,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        ),
        isPower
            ? Padding(
                padding: const EdgeInsets.symmetric(vertical: 2.0),
                child: Text(
                  type,
                  style: Theme.of(context).textTheme.bodySmall!.copyWith(
                    color: AppColors.errorColor,
                    overflow: TextOverflow.ellipsis,
                    fontSize:10.sp,
                  ),
                ),
              )
            : const SizedBox.shrink(),
        Gap( 4.h),
        Text(
          value,
          style: Theme.of(context).textTheme.titleMedium
        ),
      ],
    );
  }
}
