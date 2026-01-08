// ignore_for_file: deprecated_member_use
import 'package:ecoshid/core/constants/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:percent_indicator/flutter_percent_indicator.dart';

class PresentIndicator extends StatefulWidget {
  const PresentIndicator({
    super.key,
    required this.percent,
    required this.label,
    required this.value,
    this.radius = 95.0,
    this.animationDuration = const Duration(milliseconds: 2000),
  });

  final double percent;
  final String label;
  final String value;
  final double radius;
  final Duration animationDuration;

  @override
  State<PresentIndicator> createState() => _PresentIndicatorState();
}

class _PresentIndicatorState extends State<PresentIndicator>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: widget.animationDuration,
    );

    _animation = Tween<double>(begin: 0.0, end: widget.percent).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeOutCubic),
    );

    _controller.forward();
  }

  @override
  void didUpdateWidget(covariant PresentIndicator oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.percent != widget.percent) {
      _animation = Tween<double>(begin: 0.0, end: widget.percent).animate(
        CurvedAnimation(parent: _controller, curve: Curves.easeOutCubic),
      );
      _controller.forward(from: 0.0);
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _animation,
      builder: (context, child) {
        return CircularPercentIndicator(
          radius: widget.radius,
          lineWidth: 20.0,
          percent: _animation.value.clamp(0.0, 1.0),
          animation: true,
          animateFromLastPercent: true,
          circularStrokeCap: CircularStrokeCap.round,
          backgroundColor: Colors.white,
          linearGradient: const LinearGradient(
            colors: [AppColors.kColor, AppColors.primaryColor],
          ),
          center: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                '${widget.label}:',
                style: Theme.of(context).textTheme.bodySmall!.copyWith(
                  color: Colors.white,
                  shadows: [
                    Shadow(
                      color: Colors.greenAccent.withOpacity(0.7),
                      blurRadius: 8.r,
                      offset: const Offset(0, 0),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 4.h),
              Text(
                widget.value,
                style: Theme.of(context).textTheme.headlineMedium!.copyWith(
                  color: Colors.white,
                  shadows: [
                    Shadow(
                      color: Colors.greenAccent.withOpacity(0.7),
                      blurRadius: 8.r,
                      offset: const Offset(0, 0),
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}