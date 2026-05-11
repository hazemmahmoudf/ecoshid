import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/widgets/app_background.dart';
import '../widgets/privacy_policy_body.dart';

class PrivacyPolicyScreen extends StatelessWidget {
  const PrivacyPolicyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: AppBackground(
        child: Padding(
          padding: EdgeInsets.only(left: 16.w, right: 16.w, top: 60.h),
          child:const SingleChildScrollView(
            physics: BouncingScrollPhysics(),
            child: PrivacyPolicyBody(),
          ),
        ),
      ),
    );
  }
}
