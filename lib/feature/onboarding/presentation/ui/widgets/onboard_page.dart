import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';

 class OnboardPage extends StatelessWidget {

  final String image;
  final String title;
  final String des;

  const OnboardPage({super.key, required this.image, required this.title, required this.des});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Gap(93.h),
        Image.asset(image),
        Gap(40.h),
        Text(title
          ,
          style: Theme.of(context).textTheme.headlineLarge,
        ),
        Gap(8.h),
        Text(
          des,
          textAlign: TextAlign.center,
          style: Theme.of(context).textTheme.bodyMedium,
        ),
      ],
    );
  }
}
