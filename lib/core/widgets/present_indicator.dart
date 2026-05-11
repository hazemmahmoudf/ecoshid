import 'dart:math';

import 'package:ecoshid/core/constants/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class PresentIndicator extends StatefulWidget {
  const PresentIndicator({
    super.key,
    required this.percent,
    required this.label,
    required this.value,
    this.size = 140,
    this.strokeWidth = 13,
    this.duration = const Duration(milliseconds: 1500),
  });

  final double percent;
  final String label;
  final String value;
  final double size;
  final double strokeWidth;
  final Duration duration;

  @override
  State<PresentIndicator> createState() => _PresentIndicatorState();
}

class _PresentIndicatorState extends State<PresentIndicator> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(vsync: this, duration: widget.duration);

    _animation = Tween<double>(
      begin: 0,
      end: widget.percent.clamp(0.0, 1.0),
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeOutCubic));

    _controller.forward();
  }

  @override
  void didUpdateWidget(covariant PresentIndicator oldWidget) {
    super.didUpdateWidget(oldWidget);

    if (oldWidget.percent != widget.percent) {
      _animation = Tween<double>(
        begin: _animation.value,
        end: widget.percent.clamp(0.0, 1.0),
      ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeOutCubic));

      _controller
        ..reset()
        ..forward();
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: widget.size.w,
      height: widget.size.w,
      child: AnimatedBuilder(
        animation: _animation,
        builder: (context, child) {
          return Stack(
            alignment: Alignment.center,
            children: [
              CustomPaint(
                size: Size(widget.size.w, widget.size.w),
                painter: _CirclePainter(percent: _animation.value, strokeWidth: widget.strokeWidth.w),
              ),

              Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    widget.label,
                    style: Theme.of(
                      context,
                    ).textTheme.bodySmall?.copyWith(color: AppColors.secondaryTextColor, fontSize: 10.sp),
                  ),

                  SizedBox(height: 4.h),

                  Text(
                    '${(_animation.value * 100).toInt()}%',
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                      color: AppColors.primaryTextColor,
                      fontWeight: FontWeight.bold,
                      fontSize: 20.sp,
                    ),
                  ),
                ],
              ),
            ],
          );
        },
      ),
    );
  }
}

class _CirclePainter extends CustomPainter {
  final double percent;
  final double strokeWidth;

  _CirclePainter({required this.percent, required this.strokeWidth});

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);

    final radius = (size.width / 2) - strokeWidth;

    final backgroundPaint = Paint()
      ..color = Colors.white
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth;

    final progressPaint = Paint()
      ..shader = const LinearGradient(
        colors: [AppColors.kColor, AppColors.primaryColor],
      ).createShader(Rect.fromCircle(center: center, radius: radius))
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round
      ..strokeWidth = strokeWidth;

    canvas.drawCircle(center, radius, backgroundPaint);

    canvas.drawArc(Rect.fromCircle(center: center, radius: radius), -pi / 2, 2 * pi * percent, false, progressPaint);
  }

  @override
  bool shouldRepaint(covariant _CirclePainter oldDelegate) {
    return oldDelegate.percent != percent;
  }
}
