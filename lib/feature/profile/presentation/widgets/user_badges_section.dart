import 'package:ecoshid/feature/profile/data/model/badge_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'dart:math' as math;

class UserBadgesSection extends StatelessWidget {
  final List<BadgeModel> badges;

  const UserBadgesSection({super.key, required this.badges});

  @override
  Widget build(BuildContext context) {
    if (badges.isEmpty) return const SizedBox.shrink();

    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      physics: const BouncingScrollPhysics(),
      padding: EdgeInsets.symmetric(horizontal: 16.w),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: badges.map((badge) {
          return Padding(
            padding: EdgeInsets.symmetric(horizontal: 10.w),
            child: BadgeItem(name: badge.name, icon: badge.image),
          );
        }).toList(),
      ),
    );
  }
}

class BadgeItem extends StatelessWidget {
  final String name;
  final String icon;

  const BadgeItem({super.key, required this.name, required this.icon});

  @override
  Widget build(BuildContext context) {
    Color badgeColor = _getBadgeColor(name);

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Stack(
          alignment: Alignment.center,
          children: [
            CustomPaint(
              size: Size(60.w, 60.h),
              painter: HexagonPainter(color: badgeColor),
            ),
            _buildIcon(icon),
          ],
        ),
        SizedBox(height: 10.h),
        Text(
          name,
          textAlign: TextAlign.center,
          style: TextStyle(color: Colors.white, fontSize: 13.sp, fontWeight: FontWeight.w700),
        ),
      ],
    );
  }

  Color _getBadgeColor(String name) {
    final lowerName = name.toLowerCase();
    if (lowerName.contains('energy')) return const Color(0xFF34D399); // Mint Green
    if (lowerName.contains('friendly')) return const Color(0xFF4ADE80); // Bright Green
    if (lowerName.contains('champion')) return const Color(0xFFFACC15); // Golden Yellow
    return const Color(0xFF22C55E);
  }

  Widget _buildIcon(String iconPath) {
    final double iconSize = 28.w;
    if (iconPath.isEmpty) return const SizedBox.shrink();

    return SvgPicture.asset(
      iconPath,
      width: iconSize,
      height: iconSize,
      colorFilter: const ColorFilter.mode(Colors.white, BlendMode.srcIn),
    );
  }
}

class HexagonPainter extends CustomPainter {
  final Color color;

  HexagonPainter({required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final Paint paint = Paint()
      ..color = color
      ..style = PaintingStyle.fill
      ..isAntiAlias = true;

    final double w = size.width;
    final double h = size.height;
    final double radius = 10.0;

    final path = Path();
    final double angle = math.pi / 3;
    final double offset = math.pi / 2;

    for (int i = 0; i < 6; i++) {
      double x = w / 2 + (w / 2) * math.cos(angle * i - offset);
      double y = h / 2 + (h / 2) * math.sin(angle * i - offset);
      if (i == 0) {
        path.moveTo(x, y);
      } else {
        path.lineTo(x, y);
      }
    }
    path.close();
    canvas.drawPath(
      path,
      paint
        ..strokeJoin = StrokeJoin.round
        ..strokeWidth = radius
        ..style = PaintingStyle.fill,
    );
    canvas.drawPath(
      path,
      paint
        ..style = PaintingStyle.stroke
        ..strokeWidth = radius,
    );

    final Paint highlightPaint = Paint()
      ..color = Colors.white.withValues(alpha: 0.3)
      ..style = PaintingStyle.fill;

    final Path highlightPath = Path();
    highlightPath.moveTo(w / 2, -radius / 2);
    highlightPath.lineTo(w + radius / 2, h * 0.25);
    highlightPath.lineTo(w + radius / 2, h * 0.75);
    highlightPath.lineTo(w / 2, h / 2);
    highlightPath.close();

    canvas.clipPath(path);
    canvas.drawPath(highlightPath, highlightPaint);
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) => false;
}
