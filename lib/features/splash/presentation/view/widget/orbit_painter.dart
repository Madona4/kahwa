import 'dart:math';

import 'package:flutter/material.dart';

class OrbitPainter extends CustomPainter {
  OrbitPainter(this.progress);

  final double progress;

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2 - 30);
    for (var i = 0; i < 34; i++) {
      final radius = 75.0 + (i * 37) % 150;
      final speed = (i.isEven ? 1 : -1) * (0.10 + (i % 5) * 0.05);
      final angle = i * 0.7 + progress * speed * 2 * pi;
      final pos = center +
          Offset(cos(angle) * radius, sin(angle) * radius * 0.78);
      final r = 1.2 + (i % 4) * 1.1;
      final paint = Paint()..color = Colors.white.withAlpha(40 + (i % 5) * 42);

      if (i % 3 == 0) {
        canvas.drawCircle(pos, r, paint);
      } else if (i % 3 == 1) {
        canvas.save();
        canvas.translate(pos.dx, pos.dy);
        canvas.rotate(angle);
        canvas.drawRect(
          Rect.fromCenter(center: Offset.zero, width: r * 2, height: r * 2),
          paint,
        );
        canvas.restore();
      } else {
        paint.strokeWidth = 1.3;
        canvas.drawLine(pos - Offset(r * 1.7, 0), pos + Offset(r * 1.7, 0), paint);
        canvas.drawLine(pos - Offset(0, r * 1.7), pos + Offset(0, r * 1.7), paint);
      }
    }
  }

  @override
  bool shouldRepaint(OrbitPainter old) => old.progress != progress;
}
