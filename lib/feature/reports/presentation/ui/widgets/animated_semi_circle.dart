import 'package:flutter/material.dart';
import 'semi_circle_painter.dart';

class AnimatedSemiCircle extends StatefulWidget {
  final double percentage;
  final int segments;
  final Size size;
  final Duration duration;

  const AnimatedSemiCircle({
    super.key,
    required this.percentage,
    required this.segments,
    this.size = const Size(200, 100),
    this.duration = const Duration(milliseconds: 1800),
  });

  @override
  State<AnimatedSemiCircle> createState() => _AnimatedSemiCircleState();
}

class _AnimatedSemiCircleState extends State<AnimatedSemiCircle> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(vsync: this, duration: widget.duration);

    _animation = _createAnimation();
    _controller.forward();
  }

  Animation<double> _createAnimation() {
    return Tween<double>(
      begin: 0,
      end: widget.percentage,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeOutCubic));
  }

  @override
  void didUpdateWidget(covariant AnimatedSemiCircle oldWidget) {
    super.didUpdateWidget(oldWidget);

    if (oldWidget.percentage != widget.percentage) {
      _controller
        ..stop()
        ..reset();

      _animation = _createAnimation();

      _controller.forward();
    }
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _animation,
      builder: (context, _) {
        return CustomPaint(
          size: widget.size,
          painter: SemiCirclePainter(percentage: _animation.value, segments: widget.segments),
        );
      },
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }
}
