import 'dart:math';

import 'package:flutter/material.dart';

class HalfCircleWidget extends StatelessWidget {
  const HalfCircleWidget(
      {Key? key,
      required this.radius,
      required this.color,
      required this.direction})
      : super(key: key);

  final Color color;
  final HalfCircleDirection direction;
  final double radius;

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      size: Size(radius * 2, radius), // this is the size of the canvas
      painter: HalfCirclePainter(
        color: color,
        radius: radius,
        direction: direction,
      ),
    );
  }
}

enum HalfCircleDirection { left, right }

class HalfCirclePainter extends CustomPainter {
  HalfCirclePainter(
      {required this.color, required this.radius, required this.direction});

  final Color color;
  final HalfCircleDirection direction;
  final double radius;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.fill;

    final center = Offset(size.width / 2, size.height / 2);
    final rect = Rect.fromCircle(center: center, radius: radius);

    double startAngle;
    if (direction == HalfCircleDirection.left) {
      startAngle = -pi / 2;
    } else {
      // HalfCircleDirection.right
      startAngle = pi / 2;
    }
    final sweepAngle = pi;

    canvas.drawArc(rect, startAngle, sweepAngle, false, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) {
    return false;
  }
}
