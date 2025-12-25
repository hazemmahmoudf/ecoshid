import 'package:ecoshid/core/routing/app_router.dart';
import 'package:ecoshid/core/routing/app_routes.dart';
import 'package:ecoshid/core/theme/app_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class Ecoshid extends StatelessWidget {
  const Ecoshid({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(375, 812),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (_, child) {
        return MaterialApp(
          debugShowCheckedModeBanner: false,
          theme: AppTheme.darkTheme,
          onGenerateRoute: AppRouter.onGenerate,
          initialRoute: AppRoutes.onboarding,
        );
      },
    );
  }
}
