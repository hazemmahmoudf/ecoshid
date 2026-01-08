import 'dart:math';
import 'package:flutter/material.dart';
import 'package:ecoshid/core/constants/app_colors.dart';

class SemiCirclePainter extends CustomPainter {
  final double percentage;
  final int segments;

  SemiCirclePainter({
    required this.percentage,
    required this.segments,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height);
    final outerRadius = size.width / 2;
    final innerRadius = outerRadius * 0.65;

    final bgPaint = Paint()..color = Colors.grey.shade300;

    final activePaint = Paint()
      ..shader = const SweepGradient(
        startAngle: pi,
        endAngle: 2 * pi,
        colors: [
          AppColors.kColor,
          AppColors.primaryColor,
        ],
      ).createShader(
        Rect.fromCircle(center: center, radius: outerRadius),
      );

    final segmentAngle = pi / segments;
    final totalFill = (percentage.clamp(0, 100) / 100) * segments;

    const gap = 0.03;

    for (int i = 0; i < segments; i++) {
      // final startAngle = pi + i * segmentAngle + gap / 2;
      //
      // double sweepAngle;
      // Paint paint;

      for (int i = 0; i < segments; i++) {
        final startAngle = pi + i * segmentAngle + gap / 2;
        double sweepAngle = segmentAngle - gap;
        Paint paint = bgPaint;

        if (i < totalFill) {
          paint = activePaint;
        } else if (i < totalFill.ceil()) {
          // الجزء الأخير الجزئي
          sweepAngle = (segmentAngle - gap) * (totalFill - i);
          paint = activePaint;
        }

        _drawSegment(
          canvas,
          center,
          innerRadius,
          outerRadius,
          startAngle,
          sweepAngle,
          paint,
        );
      }
    }}


  void _drawSegment(
      Canvas canvas,
      Offset center,
      double innerRadius,
      double outerRadius,
      double startAngle,
      double sweepAngle,
      Paint paint,
      ) {
    if (sweepAngle <= 0) return;

    final path = Path();

    final outerStart = Offset(
      center.dx + outerRadius * cos(startAngle),
      center.dy + outerRadius * sin(startAngle),
    );
    final outerEnd = Offset(
      center.dx + outerRadius * cos(startAngle + sweepAngle),
      center.dy + outerRadius * sin(startAngle + sweepAngle),
    );
    final innerEnd = Offset(
      center.dx + innerRadius * cos(startAngle + sweepAngle),
      center.dy + innerRadius * sin(startAngle + sweepAngle),
    );
    final innerStart = Offset(
      center.dx + innerRadius * cos(startAngle),
      center.dy + innerRadius * sin(startAngle),
    );

    const radius = Radius.circular(8);

    path.moveTo(innerStart.dx, innerStart.dy);
    path.lineTo(outerStart.dx, outerStart.dy);
    path.arcToPoint(outerEnd, radius: radius);
    path.lineTo(innerEnd.dx, innerEnd.dy);
    path.arcToPoint(innerStart, radius: radius);
    path.close();

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant SemiCirclePainter oldDelegate) {
    return oldDelegate.percentage != percentage ||
        oldDelegate.segments != segments;
  }
}
