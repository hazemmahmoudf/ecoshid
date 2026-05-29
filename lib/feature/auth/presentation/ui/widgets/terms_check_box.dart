import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../../../core/constants/app_colors.dart';

class TermsCheckbox extends StatelessWidget {
  final bool value;
  final void Function(bool)? onChanged;
  final bool showError;

  const TermsCheckbox({
    super.key,
    required this.value,
    this.onChanged,
    this.showError = false,
  });

  Future<void> _launchUrl(String url) async {
    final Uri uri = Uri.parse(url);

    try {
      await launchUrl(
        uri,
        mode: LaunchMode.externalApplication,
      );
    } catch (e) {
      debugPrint("Could not launch url: $e");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        InkWell(
          onTap: () => onChanged?.call(!value),
          borderRadius: BorderRadius.circular(6.r),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 180),
            width: 22.w,
            height: 22.w,
            decoration: BoxDecoration(
              color: value ? AppColors.primaryColor : Colors.transparent,
              borderRadius: BorderRadius.circular(6.r),
              border: Border.all(
                color: showError && !value
                    ? Colors.red
                    : value
                    ? AppColors.primaryColor
                    : AppColors.secondaryTextColor,
                width: 1.5.w,
              ),
            ),
            child: value
                ? Icon(
              Icons.check_rounded,
              size: 16.w,
              color: Colors.white,
            )
                : null,
          ),
        ),
        SizedBox(width: 12.w),
        Expanded(
          child: RichText(
            textAlign: TextAlign.start,
            textScaler: const TextScaler.linear(1.0),
            text: TextSpan(
              style: TextStyle(
                fontSize: 14.sp,
                color: Colors.white,
                fontFamily: 'Inter',
                height: 1.4,
              ),
              children: [
                const TextSpan(
                  text: 'I agree to the ',
                ),
                TextSpan(
                  text: 'Terms & Conditions',
                  style: const TextStyle(
                    color: AppColors.primaryColor,
                    decoration: TextDecoration.underline,
                    decorationColor: AppColors.primaryColor,
                    fontWeight: FontWeight.w600,
                  ),
                  recognizer: TapGestureRecognizer()
                    ..onTap = () {
                      _launchUrl(
                        'https://moaraby.github.io/sportify-privacy-policy/',
                      );
                    },
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}