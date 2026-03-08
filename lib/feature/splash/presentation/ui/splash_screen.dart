// ignore_for_file: use_build_context_synchronously
import 'package:ecoshid/core/constants/app_images.dart';

import 'package:ecoshid/core/widgets/app_background.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../../core/di/dependency_injection.dart';
import '../../../../core/networking/secure_storage_service.dart';
import '../../../../core/routing/app_router.dart';
import '../../../profile/logic/profile_cubit/profile_cubit.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scaleAnimation;
  late Animation<double> _fadeInAnimation;
  late Animation<double> _fadeOutAnimation;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 3000),
    );

    _fadeInAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _controller,
        curve: const Interval(0.0, 0.1, curve: Curves.easeOut),
      ),
    );

    _scaleAnimation = Tween<double>(begin: 0.3, end: 1.1).animate(
      CurvedAnimation(
        parent: _controller,
        curve: const Interval(0.1, 0.7, curve: Curves.easeOutBack),
      ),
    );

    _fadeOutAnimation = Tween<double>(begin: 1.0, end: 0.0).animate(
      CurvedAnimation(
        parent: _controller,
        curve: const Interval(0.75, 1.0, curve: Curves.easeInCubic),
      ),
    );

    Future.delayed(const Duration(milliseconds: 300), () {
      if (mounted) _controller.forward();
    });

    _controller.addStatusListener((status) {
      if (status == AnimationStatus.completed) {
        _initializeApp();
      }
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Future<void> _initializeApp() async {
    try {
      final token = await SecureStorageService.instance.readAccessToken();
      final prefs = await SharedPreferences.getInstance();
      final role = prefs.getString('role');
      final hasSeenOnboarding = prefs.getBool('has_seen_onboarding') ?? false;

      if (!mounted) return;

      if (token != null && token.isNotEmpty) {
        final profileCubit = getIt<ProfileCubit>();
        await profileCubit.loadProfileFromCache();
       
        // Navigate based on role
        if (role == 'admin') {
          context.go(AppRouter.kAdminHome);
        } else if (role == null) {
          // Token exists but no role - clear tokens and go to login
          await SecureStorageService.instance.clearTokens();
          context.go(AppRouter.kLogin);
        } else {
          context.go(AppRouter.kMainLayout);
        }
      } else {
        if (hasSeenOnboarding) {
          context.go(AppRouter.kLogin);
        } else {
          await prefs.setBool('has_seen_onboarding', true);
          context.go(AppRouter.kOnboarding);
        }
      }
    } catch (e) {
      if (!mounted) return;
      context.go(AppRouter.kOnboarding);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: AppBackground(
        child: FadeTransition(
          opacity: _fadeOutAnimation,
          child: Center(
            child: FadeTransition(
              opacity: _fadeInAnimation,
              child: ScaleTransition(
                scale: _scaleAnimation,
                child: Hero(
                  tag: 'app_logo',
                  child: Image.asset(AppImages.logo, width: 220.w),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
