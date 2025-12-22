
import 'package:flutter/material.dart';

/// راوت: سلايد من تحت يمين + فِيد
Route<T> slideFromBottomRightRoute<T>(Widget page, {
  Duration duration = const Duration(milliseconds: 450),
  Duration reverseDuration = const Duration(milliseconds: 300),
  Curve curve = Curves.easeOutCubic,
}) {
  return PageRouteBuilder<T>(
    transitionDuration: duration,
    reverseTransitionDuration: reverseDuration,
    pageBuilder: (context, animation, secondaryAnimation) => page,
    transitionsBuilder: (context, animation, secondaryAnimation, child) {
      final slideTween = Tween<Offset>(
        begin: const Offset(1.0, 1.0),
        end: Offset.zero,
      ).chain(CurveTween(curve: curve));

      final fadeTween = Tween<double>(begin: 0.0, end: 1.0)
          .chain(CurveTween(curve: Curves.easeOut));

      return SlideTransition(
        position: animation.drive(slideTween),
        child: FadeTransition(
          opacity: animation.drive(fadeTween),
          child: child,
        ),
      );
    },
  );
}

/// راوت: سلايد من الأسفل فقط
Route<T> slideFromBottomRoute<T>(Widget page, {
  Duration duration = const Duration(milliseconds: 400),
  Duration reverseDuration = const Duration(milliseconds: 280),
  Curve curve = Curves.easeOutCubic,
}) {
  return PageRouteBuilder<T>(
    transitionDuration: duration,
    reverseTransitionDuration: reverseDuration,
    pageBuilder: (context, animation, secondaryAnimation) => page,
    transitionsBuilder: (context, animation, secondaryAnimation, child) {
      final slideTween = Tween<Offset>(
        begin: const Offset(0.0, 1.0),
        end: Offset.zero,
      ).chain(CurveTween(curve: curve));

      return SlideTransition(
        position: animation.drive(slideTween),
        child: child,
      );
    },
  );
}

/// راوت: فِيد + زوم خفيف
Route<T> fadeScaleRoute<T>(Widget page, {
  Duration duration = const Duration(milliseconds: 320),
  Duration reverseDuration = const Duration(milliseconds: 240),
  Curve curve = Curves.easeOutQuad,
}) {
  return PageRouteBuilder<T>(
    transitionDuration: duration,
    reverseTransitionDuration: reverseDuration,
    pageBuilder: (context, animation, secondaryAnimation) => page,
    transitionsBuilder: (context, animation, secondaryAnimation, child) {
      final fade = Tween<double>(begin: 0.0, end: 1.0)
          .chain(CurveTween(curve: curve));

      final scale = Tween<double>(begin: 0.96, end: 1.0)
          .chain(CurveTween(curve: curve));

      return FadeTransition(
        opacity: animation.drive(fade),
        child: ScaleTransition(
          scale: animation.drive(scale),
          child: child,
        ),
      );
    },
  );
}
