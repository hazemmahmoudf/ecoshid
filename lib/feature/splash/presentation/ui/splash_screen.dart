// ignore_for_file: unused_field

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:ecoshid/core/constants/app_images.dart';
import 'package:ecoshid/core/widgets/app_background.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../../../core/networking/secure_storage_service.dart';
import '../../../../core/routing/app_router.dart';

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
  late Animation<double> _blurEffect;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1500),
    );

    _logoScale = Tween<double>(begin: 0.5, end: 1.0).animate(
      CurvedAnimation(
        parent: _controller,
        curve: const Interval(0.0, 0.8, curve: Curves.easeInOut),
      ),
    );

    _logoOpacity = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _controller,
        curve: const Interval(0.0, 0.5, curve: Curves.easeIn),
      ),
    );

    _blurEffect = Tween<double>(begin: 10.0, end: 0.0).animate(
      CurvedAnimation(
        parent: _controller,
        curve: const Interval(0.2, 0.8, curve: Curves.easeInOut),
      ),
    );

    _controller.forward();
    _navigateToNext();
  }

  Future<void> _navigateToNext() async {
    await Future.delayed(const Duration(milliseconds: 2500));
    if (!mounted) return;

    final token = await SecureStorageService.instance.readAccessToken();
    final prefs = await SharedPreferences.getInstance();
    final role = prefs.getString('role');
    final hasSeenOnboarding = prefs.getBool('has_seen_onboarding') ?? false;

    // Debug logging
    debugPrint('[Splash] Token: ${token?.isNotEmpty == true ? 'EXISTS' : 'NULL'}');
    debugPrint('[Splash] HasSeenOnboarding: $hasSeenOnboarding');
    debugPrint('[Splash] Role: $role');

    String nextRoute;

    // Check if token exists and is not empty/whitespace
    final hasValidToken = token != null && token.trim().isNotEmpty;

    if (hasValidToken) {
      // User is logged in - go to home
      nextRoute = (role == 'admin')
          ? AppRouter.kAdminHome
          : AppRouter.kMainLayout;
    } else {
      // No token = user is not logged in
      // If there's NO role, it's a FIRST INSTALL (never logged in before)
      // Otherwise, user has logged in before but token expired
      if (role == null || role.isEmpty) {
        // TRUE first install - show onboarding
        nextRoute = AppRouter.kOnboarding;
        // Reset onboarding flag to ensure clean state
        await prefs.setBool('has_seen_onboarding', false);
      } else {
        // User has logged in before - show login (token expired)
        nextRoute = AppRouter.kLogin;
      }
    }

    debugPrint('[Splash] Navigating to: $nextRoute');

    if (!mounted) return;
    context.go(nextRoute);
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
        child: AnimatedBuilder(
          animation: _controller,
          builder: (context, child) {
            return Center(
              child: Opacity(
                opacity: _logoOpacity.value,
                child: Transform.scale(
                  scale: _logoScale.value,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      ImageFiltered(
                        imageFilter: const ColorFilter.mode(
                          Colors.transparent,
                          BlendMode.multiply,
                        ),
                        child: Hero(
                          tag: 'app_logo',
                          child: Image.asset(AppImages.logo, width: 180.w),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}