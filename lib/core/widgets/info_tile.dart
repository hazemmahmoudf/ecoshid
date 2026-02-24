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
            SvgPicture.asset(icon, width: 18.w, height: 18.h),
            AutoSizeText(
              ' $label :',
              style: Theme.of(
                context,
              ).textTheme.bodyMedium!.copyWith(fontSize: 14),

            ),
          ],
        ),
        SizedBox(height: 6.h),
        isPower
            ? Padding(
                padding: const EdgeInsets.symmetric(vertical: 8.0),
                child: Text(
                  'High consumption',
                  style: Theme.of(
                    context,
                  ).textTheme.bodySmall!.copyWith(color: Colors.red),
                ),
              )
            : const SizedBox(height: 0),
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
