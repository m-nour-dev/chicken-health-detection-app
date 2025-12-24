import 'package:flutter/material.dart';
import 'dart:math';

class DashedRect extends StatelessWidget {
  final Widget child;
  final Color color;
  final double strokeWidth;
  final double gap;

  const DashedRect({
    super.key,
    required this.child,
    this.color = Colors.black,
    this.strokeWidth = 1.0,
    this.gap = 5.0,
  });

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      painter: _DashedRectPainter(
        color: color,
        strokeWidth: strokeWidth,
        gap: gap,
      ),
      child: child,
    );
  }
}

class _DashedRectPainter extends CustomPainter {
  final Color color;
  final double strokeWidth;
  final double gap;

  _DashedRectPainter({
    required this.color,
    required this.strokeWidth,
    required this.gap,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final Paint paint = Paint()
      ..color = color
      ..strokeWidth = strokeWidth
      ..style = PaintingStyle.stroke;

    double startX = 0;
    double startY = 0;

    // Top border
    while (startX < size.width) {
      canvas.drawLine(
        Offset(startX, startY),
        Offset(min(startX + gap, size.width), startY),
        paint,
      );
      startX += 2 * gap;
    }

    startX = size.width;
    // Right border
    while (startY < size.height) {
      canvas.drawLine(
        Offset(startX, startY),
        Offset(startX, min(startY + gap, size.height)),
        paint,
      );
      startY += 2 * gap;
    }

    startY = size.height;
    // Bottom border
    while (startX > 0) {
      canvas.drawLine(
        Offset(startX, startY),
        Offset(max(startX - gap, 0), startY),
        paint,
      );
      startX -= 2 * gap;
    }

    startX = 0;
    // Left border
    while (startY > 0) {
      canvas.drawLine(
        Offset(startX, startY),
        Offset(startX, max(startY - gap, 0)),
        paint,
      );
      startY -= 2 * gap;
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) {
    return false;
  }
}

// Added 'dart:math' import for min/max functions.
