import 'package:flutter/material.dart';

import '../theme/app_theme.dart';

/// Crisp vector automotive coupe/sedan illustration rendered with CustomPainter.
class CarIllustration extends StatelessWidget {
  final double width;
  final double height;
  final Color bodyColor;
  final Color accentColor;

  const CarIllustration({
    super.key,
    this.width = 180,
    this.height = 84,
    this.bodyColor = AppTheme.automotiveBlue,
    this.accentColor = AppTheme.performanceOrange,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width,
      height: height,
      child: CustomPaint(
        painter: _CarSilhouettePainter(
          bodyColor: bodyColor,
          accentColor: accentColor,
        ),
      ),
    );
  }
}

class _CarSilhouettePainter extends CustomPainter {
  final Color bodyColor;
  final Color accentColor;

  _CarSilhouettePainter({
    required this.bodyColor,
    required this.accentColor,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;

    // Ground shadow line
    final groundPaint = Paint()
      ..color = Colors.white.withValues(alpha: 0.18)
      ..strokeWidth = 2
      ..strokeCap = StrokeCap.round;
    canvas.drawLine(
      Offset(w * 0.08, h * 0.86),
      Offset(w * 0.92, h * 0.86),
      groundPaint,
    );

    // Car body silhouette
    final bodyPath = Path()
      ..moveTo(w * 0.10, h * 0.68)
      ..lineTo(w * 0.13, h * 0.50)
      ..quadraticBezierTo(w * 0.22, h * 0.44, w * 0.30, h * 0.42)
      ..lineTo(w * 0.41, h * 0.22)
      ..quadraticBezierTo(w * 0.54, h * 0.18, w * 0.67, h * 0.24)
      ..lineTo(w * 0.78, h * 0.43)
      ..quadraticBezierTo(w * 0.88, h * 0.46, w * 0.91, h * 0.58)
      ..lineTo(w * 0.90, h * 0.70)
      ..close();

    final bodyPaint = Paint()
      ..shader = LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: [bodyColor, bodyColor.withValues(alpha: 0.78)],
      ).createShader(Rect.fromLTWH(0, 0, w, h));
    canvas.drawPath(bodyPath, bodyPaint);

    // Cabin glass
    final windowPath = Path()
      ..moveTo(w * 0.34, h * 0.42)
      ..lineTo(w * 0.43, h * 0.26)
      ..quadraticBezierTo(w * 0.54, h * 0.23, w * 0.64, h * 0.28)
      ..lineTo(w * 0.73, h * 0.42)
      ..close();
    final windowPaint = Paint()
      ..color = AppTheme.darkNavy.withValues(alpha: 0.75);
    canvas.drawPath(windowPath, windowPaint);

    // Orange racing accent stripe
    final stripePaint = Paint()
      ..color = accentColor
      ..strokeWidth = 3
      ..strokeCap = StrokeCap.round;
    canvas.drawLine(
      Offset(w * 0.17, h * 0.58),
      Offset(w * 0.84, h * 0.58),
      stripePaint,
    );

    // Headlight glow
    final headlightPaint = Paint()..color = accentColor;
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(w * 0.84, h * 0.50, w * 0.055, h * 0.06),
        const Radius.circular(3),
      ),
      headlightPaint,
    );

    // Wheels
    _drawWheel(canvas, Offset(w * 0.27, h * 0.72), h * 0.14);
    _drawWheel(canvas, Offset(w * 0.74, h * 0.72), h * 0.14);
  }

  void _drawWheel(Canvas canvas, Offset center, double radius) {
    final tirePaint = Paint()..color = AppTheme.darkNavy;
    final rimPaint = Paint()..color = AppTheme.crispWhite;
    final hubPaint = Paint()..color = accentColor;

    canvas.drawCircle(center, radius, tirePaint);
    canvas.drawCircle(center, radius * 0.62, rimPaint);
    canvas.drawCircle(center, radius * 0.24, hubPaint);
  }

  @override
  bool shouldRepaint(covariant _CarSilhouettePainter oldDelegate) {
    return oldDelegate.bodyColor != bodyColor ||
        oldDelegate.accentColor != accentColor;
  }
}
