import 'package:auto_size_text/auto_size_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

class InfoTile extends StatelessWidget {
  const InfoTile({
    super.key,
    required this.label,
    required this.value,
    required this.icon,
    this.isPower = false,
  });
  final String label;
  final String value;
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
            AutoSizeText(
              ' $label :',
              style: Theme.of(
                context,
              ).textTheme.bodyMedium!.copyWith(fontSize: 14),
            ),
          ],
        ),
        isPower
            ? Padding(
                padding: const EdgeInsets.symmetric(vertical: 2.0),
                child: Text(
                  'High consumption',
                  style: Theme.of(context).textTheme.bodySmall!.copyWith(
                    color: Colors.red,
                    fontSize: 11,
                  ),
                ),
              )
            : const SizedBox(height: 0),
        SizedBox(height: 4.h),
        Text(
          value,
          style: Theme.of(context).textTheme.labelLarge!.copyWith(
            fontSize: 19,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }
}
