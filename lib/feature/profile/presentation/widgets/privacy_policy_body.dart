import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../../../../core/constants/app_colors.dart';
import '../../../../../core/constants/app_icons.dart';
import '../../../../../core/widgets/custom_app_bar.dart';
import 'term_section.dart';

class PrivacyPolicyBody extends StatelessWidget {
  const PrivacyPolicyBody({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const CustomAppBar(label: 'Privacy Policy'),
        SizedBox(height: 30.h),
        Row(
          children: [
            SvgPicture.asset(AppIcons.hour, width: 24.w, height: 24.h),
            SizedBox(width: 8.w),
            Expanded(
              child: Text(
                'Last update : 1 february 2026',
                style: Theme.of(
                  context,
                ).textTheme.bodyMedium!.copyWith(fontSize: 18),
                softWrap: true,
              ),
            ),
          ],
        ),
        SizedBox(height: 16.h),
        Text(
          'Privacy Policy',
          style: Theme.of(
            context,
          ).textTheme.headlineLarge!.copyWith(fontSize: 26.sp),
        ),
        SizedBox(height: 8.h),
        RichText(
          text: TextSpan(
            style: Theme.of(context).textTheme.labelMedium!.copyWith(
              fontSize: 17.sp,
              fontWeight: FontWeight.w400,
            ),
            children: [
              const TextSpan(
                text:
                    'At Sportify, your privacy is important to us. Please review our ',
              ),
              TextSpan(
                text: 'Privacy Policy',
                style: const TextStyle(
                  color: AppColors.primaryColor,
                  decoration: TextDecoration.underline,
                  fontWeight: FontWeight.w600,
                ),
                recognizer: TapGestureRecognizer()
                  ..onTap = () async {
                    final uri = Uri.parse(
                      'https://moaraby.github.io/sportify-privacy-policy/',
                    );
                    if (await canLaunchUrl(uri)) {
                      await launchUrl(
                        uri,
                        mode: LaunchMode.externalApplication,
                      );
                    }
                  },
              ),
              const TextSpan(
                text:
                    ' to understand how we collect, use, and protect your data.',
              ),
            ],
          ),
        ),
        Padding(
          padding: EdgeInsets.symmetric(vertical: 20.h),
          child: const Divider(),
        ),
        Text(
          'Terms & Conditions',
          style: Theme.of(
            context,
          ).textTheme.headlineLarge!.copyWith(fontSize: 26.sp),
        ),
        SizedBox(height: 8.h),
        Text(
          'By using the Sportify application, you agree to the following terms and conditions. Please read them carefully before using the app.',
          softWrap: true,
          style: Theme.of(context).textTheme.labelMedium!.copyWith(
            fontSize: 17.sp,
            fontWeight: FontWeight.w400,
          ),
        ),
        SizedBox(height: 30.h),
        const TermsSection(
          title: '1. Booking Confirmation & Deposit',
          description:
              'No booking will be confirmed within the Sportify app unless a deposit of at least 50 EGP is paid.\n'
              'The deposit amount will be deducted from the total booking price upon completing the payment.\n'
              'Any booking made without paying the required deposit will be considered unconfirmed, '
              'and Sportify reserves the right to cancel it automatically.',
        ),
        SizedBox(height: 24.h),
        const TermsSection(
          title: '2. Pricing & Booking Duration',
          description:
              'All prices displayed in the Sportify app are in Egyptian Pounds (EGP).\n'
              'The booking duration is determined based on the time selected by the user within the app.',
        ),
        SizedBox(height: 24.h),
        const TermsSection(
          title: '3. Attendance & Punctuality',
          description:
              'Users must arrive at the booked time.\n'
              'If the user is more than 15 minutes late, the court management has the right to cancel the booking '
              'without refunding the deposit.\n'
              'Failure to attend the booking time will be considered an automatic cancellation with no deposit refund.',
        ),
        SizedBox(height: 24.h),
        const TermsSection(
          title: '4. Cancellation & Rescheduling',
          description:
              'Bookings can be canceled and the deposit refunded only if the cancellation is made at least '
              '48 hours (2 full days) before the booking time.\n'
              'Cancellations made after the 48-hour period are non-refundable.\n'
              'The booking time may be rescheduled once only, provided the request is made at least '
              '48 hours before the scheduled time.',
        ),
        SizedBox(height: 24.h),
        const TermsSection(
          title: '5. Payment Methods',
          description:
              'The following payment methods are supported within the Sportify app:\n'
              '- Vodafone Cash\n'
              '- Orange Cash\n'
              '- Etisalat Cash\n'
              '- InstaPay',
        ),
        SizedBox(height: 24.h),
        const TermsSection(
          title: '6. User Responsibility',
          description:
              'Users are responsible for ensuring the accuracy and correctness of all information entered in the app.\n'
              'Users are fully responsible for all bookings made through their accounts.\n'
              'Creating more than one account for the same user is strictly prohibited.',
        ),
        SizedBox(height: 24.h),
        const TermsSection(
          title: '7. Account Management',
          description:
              'Sportify reserves the right to suspend or ban any account that violates these terms or '
              'misuses the application, without prior notice.',
        ),
        SizedBox(height: 24.h),
        const TermsSection(
          title: '8. Court Usage & Damages',
          description:
              'Users must maintain and respect the courts and their facilities.\n'
              'Any damages caused during the booking period will be the responsibility of the booking owner.',
        ),
        SizedBox(height: 24.h),
        const TermsSection(
          title: '9. Court-Initiated Cancellation',
          description:
              'If a booking is canceled by the court management due to circumstances beyond control, '
              'the deposit will either be:\n'
              '• Fully refunded, or\n'
              '• The booking will be rescheduled at the court\'s discretion.',
        ),
        SizedBox(height: 24.h),
        const TermsSection(
          title: '10. Agreement',
          description:
              'Using the Sportify app indicates full acceptance of all terms and conditions stated above.',
        ),
        SizedBox(height: 24.h),
        const TermsSection(
          title: '11. Booking Modification Limit',
          description:
              'A booking may be rescheduled only once, provided that the request is made at least '
              '48 hours before the scheduled booking time.',
        ),
        SizedBox(height: 24.h),
        const TermsSection(
          title: '12. Currency',
          description:
              'All transactions and prices within the Sportify app are processed exclusively in '
              'Egyptian Pounds (EGP).',
        ),
        SizedBox(height: 24.h),
        const TermsSection(
          title: '13. Data Accuracy',
          description:
              'The user is solely responsible for providing accurate, complete, and up-to-date '
              'information within the application.',
        ),
        SizedBox(height: 24.h),
        const TermsSection(
          title: '14. Account Liability',
          description:
              'The user is fully responsible for all activities and bookings made through their account, '
              'whether performed by the user or by any third party using the account.',
        ),
        SizedBox(height: 24.h),
        const TermsSection(
          title: '15. Single Account Policy',
          description:
              'Creating or using more than one account for the same user is strictly prohibited.',
        ),
        SizedBox(height: 24.h),
        const TermsSection(
          title: '16. Account Suspension',
          description:
              'Sportify reserves the right to suspend, restrict, or permanently ban any account '
              'that violates these terms or abuses the application.',
        ),
        SizedBox(height: 24.h),
        const TermsSection(
          title: '17. Facility Care',
          description:
              'Users must treat the court and all associated facilities with care and respect '
              'throughout the booking period.',
        ),
        SizedBox(height: 24.h),
        const TermsSection(
          title: '18. Damage Responsibility',
          description:
              'Any damage occurring during the booking period shall be fully borne by the booking owner.',
        ),
        SizedBox(height: 24.h),
        const TermsSection(
          title: '19. Force Majeure Cancellations',
          description:
              'If a booking is canceled by the court management due to circumstances beyond their control, '
              'the deposit will either be fully refunded or the booking will be rescheduled.',
        ),
        SizedBox(height: 24.h),
        const TermsSection(
          title: '20. Final Acceptance',
          description:
              'By using the Sportify application, the user confirms full understanding and acceptance '
              'of all terms and conditions stated above.',
        ),
        SizedBox(height: 100.h),
      ],
    );
  }
}
