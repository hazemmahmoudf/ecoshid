import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import '../../core/constants/app_colors.dart';

class CustomLoader {
  static OverlayEntry? _overlayEntry;

  static void show(BuildContext context, {String? status}) {
    if (_overlayEntry != null) return;

    _overlayEntry = OverlayEntry(builder: (context) => _LoaderWidget(status: status));

    Overlay.of(context).insert(_overlayEntry!);
  }

  static void dismiss() {
    _overlayEntry?.remove();
    _overlayEntry = null;
  }
}

class _LoaderWidget extends StatefulWidget {
  final String? status;
  const _LoaderWidget({this.status});

  @override
  State<_LoaderWidget> createState() => _LoaderWidgetState();
}

class _LoaderWidgetState extends State<_LoaderWidget> with TickerProviderStateMixin {
  late AnimationController _rotationController;
  late AnimationController _pulseController;

  @override
  void initState() {
    super.initState();
    _rotationController = AnimationController(vsync: this, duration: const Duration(seconds: 2))..repeat();

    _pulseController = AnimationController(vsync: this, duration: const Duration(milliseconds: 1500))
      ..repeat(reverse: true);
  }

  @override
  void dispose() {
    _rotationController.dispose();
    _pulseController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Positioned.fill(
      child: Container(
        color: AppColors.backGroundColor.withValues(alpha: 0.75),
        child: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Stack(
                alignment: Alignment.center,
                children: [
                  // Outer Glow Pulse Effect
                  AnimatedBuilder(
                    animation: _pulseController,
                    builder: (context, child) {
                      return Container(
                        width: 85.w,
                        height: 85.w,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          boxShadow: [
                            BoxShadow(
                              color: AppColors.primaryColor.withValues(alpha: 0.2 * _pulseController.value),
                              blurRadius: 35 * _pulseController.value,
                              spreadRadius: 10 * _pulseController.value,
                            ),
                          ],
                        ),
                      );
                    },
                  ),

                  // Rotating Arcs Border
                  RotationTransition(
                    turns: _rotationController,
                    child: CustomPaint(
                      painter: _LoaderPainter(color: AppColors.primaryColor),
                      size: Size(75.w, 75.w),
                    ),
                  ),

                  // Inner Core Bolt Icon
                  Container(
                    width: 45.w,
                    height: 45.w,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: AppColors.primaryColor,
                      boxShadow: [BoxShadow(color: AppColors.primaryColor.withValues(alpha: 0.4), blurRadius: 15)],
                    ),
                    child: Icon(Icons.bolt_rounded, color: Colors.white, size: 28.w),
                  ),
                ],
              ),
              if (widget.status != null) ...[
                Gap(35.h),
                Text(widget.status!, textAlign: TextAlign.center, style: Theme.of(context).textTheme.titleMedium),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

class _LoaderPainter extends CustomPainter {
  final Color color;
  _LoaderPainter({required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..strokeWidth = 3.w
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    final rect = Rect.fromLTWH(0, 0, size.width, size.height);

    // Draw three rotating arcs for a sophisticated look
    for (int i = 0; i < 3; i++) {
      canvas.drawArc(rect, (i * 120) * math.pi / 180, 60 * math.pi / 180, false, paint);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
