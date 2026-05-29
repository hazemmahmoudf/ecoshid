// ignore_for_file: unused_field

import 'package:ecoshid/core/routing/routes.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:ecoshid/core/constants/app_images.dart';
import 'package:ecoshid/core/widgets/app_background.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../../../core/networking/secure_storage_service.dart';


class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _logoScale;
  late Animation<double> _logoOpacity;

  String _nextRoute = Routes.onboarding;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1200),
    );

    _logoScale = Tween<double>(begin: 0.5, end: 1.0).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeOutBack),
    );

    _logoOpacity = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeIn),
    );

    _startFlow();
  }

  Future<void> _startFlow() async {
    // تشغيل الأنيميشن والتحقق من الوجهة بالتوازي لتحسين سرعة الإقلاع
    await Future.wait([
      _controller.forward().orCancel,
      _checkNavigationDestination(),
      Future.delayed(const Duration(milliseconds: 1800)), // ضمان الحد الأدنى لظهور الشعار
    ]);

    if (!mounted) return;
    context.go(_nextRoute);
  }

  Future<void> _checkNavigationDestination() async {
    final token = await SecureStorageService.instance.readAccessToken();
    final prefs = await SharedPreferences.getInstance();
    final role = prefs.getString('role');

    final hasValidToken = token != null && token.trim().isNotEmpty;

    if (hasValidToken) {
      _nextRoute = (role == 'admin') ? Routes.adminHome : Routes.mainLayout;
    } else {
      if (role == null || role.isEmpty) {
        _nextRoute = Routes.onboarding;
        await prefs.setBool('has_seen_onboarding', false);
      } else {
        _nextRoute = Routes.login;
      }
    }
    debugPrint('[Splash] Navigating to: $_nextRoute');
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: AppBackground(
        child: Center(
          child: AnimatedBuilder(
            animation: _controller,
            builder: (context, child) {
              return Opacity(
                opacity: _logoOpacity.value,
                child: Transform.scale(
                  scale: _logoScale.value,
                  child: Hero(
                    tag: 'app_logo',
                    child: Image.asset(AppImages.logo, width: 180.w),
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}