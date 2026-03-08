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
    final uri = Uri.parse(url);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        GestureDetector(
          onTap: () {
            if (onChanged != null) onChanged!(!value);
          },
          child: Container(
            width: 24.w,
            height: 24.w,
            decoration: BoxDecoration(
              color: value ? AppColors.primaryColor : Colors.transparent,
              borderRadius: BorderRadius.circular(6.r),
              border: Border.all(
                color: showError && !value ? Colors.red : Colors.grey,
                width: 1.w,
              ),
            ),
            child: value
                ? const Icon(Icons.check, size: 18, color: Colors.white)
                : null,
          ),
        ),
        SizedBox(width: 12.w),
        Expanded(
          child: RichText(
            text: TextSpan(
              style: TextStyle(fontSize: 14.sp, color: Colors.white),
              children: [
                const TextSpan(text: 'I agree to the '),
                TextSpan(
                  text: 'Terms & Conditions',
                  style: const TextStyle(
                    color: AppColors.primaryColor,
                    decoration: TextDecoration.underline,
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
