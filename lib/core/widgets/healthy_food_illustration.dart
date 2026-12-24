import 'dart:math' as math;

import 'package:flutter/material.dart';

class HealthyFoodIllustration extends StatelessWidget {
  const HealthyFoodIllustration({
    this.size = 240,
    this.animate = false,
    super.key,
  });

  final double size;
  final bool animate;

  @override
  Widget build(BuildContext context) {
    final illustration = CustomPaint(
      size: Size.square(size),
      painter: _HealthyFoodPainter(
        mint: Theme.of(context).colorScheme.primary,
        orange: Theme.of(context).colorScheme.secondary,
        cream: Theme.of(context).colorScheme.tertiaryContainer,
        ink: Theme.of(context).colorScheme.onSurface,
      ),
    );

    if (!animate) {
      return illustration;
    }

    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0.86, end: 1),
      duration: const Duration(milliseconds: 900),
      curve: Curves.elasticOut,
      builder: (_, scale, child) => Transform.scale(scale: scale, child: child),
      child: illustration,
    );
  }
}

class _HealthyFoodPainter extends CustomPainter {
  _HealthyFoodPainter({
    required this.mint,
    required this.orange,
    required this.cream,
    required this.ink,
  });

  final Color mint;
  final Color orange;
  final Color cream;
  final Color ink;

  @override
  void paint(Canvas canvas, Size size) {
    final scale = size.width / 240;
    canvas.scale(scale);

    final shadowPaint = Paint()
      ..color = ink.withValues(alpha: 0.08)
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 10);
    canvas.drawOval(const Rect.fromLTWH(42, 190, 156, 24), shadowPaint);

    final platePaint = Paint()..color = cream;
    canvas.drawCircle(const Offset(120, 118), 78, platePaint);
    canvas.drawCircle(
      const Offset(120, 118),
      58,
      Paint()
        ..color = Colors.white
        ..style = PaintingStyle.stroke
        ..strokeWidth = 3,
    );

    _drawApple(canvas, const Offset(93, 111), 30, mint);
    _drawOrange(canvas, const Offset(148, 108), 27, orange);
    _drawCarrot(canvas, const Offset(121, 151), 29, orange);
    _drawLeaf(canvas, const Offset(80, 72), 15, mint);
    _drawLeaf(canvas, const Offset(168, 75), 13, mint);

    final sparklePaint = Paint()..color = orange;
    for (final point in const [
      Offset(35, 80),
      Offset(202, 136),
      Offset(194, 42),
    ]) {
      canvas.drawCircle(point, 4, sparklePaint);
    }
  }

  void _drawApple(Canvas canvas, Offset center, double radius, Color color) {
    final paint = Paint()..color = color;
    canvas.drawCircle(
      center.translate(-radius * 0.38, 0),
      radius * 0.68,
      paint,
    );
    canvas.drawCircle(center.translate(radius * 0.38, 0), radius * 0.68, paint);
    canvas.drawCircle(center.translate(0, radius * 0.25), radius * 0.72, paint);
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(center.dx - 2, center.dy - radius - 9, 4, 13),
        const Radius.circular(2),
      ),
      Paint()..color = ink,
    );
    canvas.drawOval(
      Rect.fromLTWH(center.dx + 2, center.dy - radius - 8, 13, 7),
      Paint()..color = color,
    );
  }

  void _drawOrange(Canvas canvas, Offset center, double radius, Color color) {
    canvas.drawCircle(center, radius, Paint()..color = color);
    canvas.drawCircle(
      center.translate(-radius * 0.25, -radius * 0.25),
      radius * 0.16,
      Paint()..color = Colors.white.withValues(alpha: 0.45),
    );
    canvas.drawLine(
      center.translate(0, -radius),
      center.translate(0, -radius - 9),
      Paint()
        ..color = ink
        ..strokeWidth = 3
        ..strokeCap = StrokeCap.round,
    );
  }

  void _drawCarrot(Canvas canvas, Offset center, double radius, Color color) {
    final path = Path()
      ..moveTo(center.dx - radius * 0.45, center.dy - radius * 0.15)
      ..quadraticBezierTo(
        center.dx,
        center.dy + radius,
        center.dx + radius * 0.45,
        center.dy - radius * 0.15,
      )
      ..close();
    canvas.drawPath(path, Paint()..color = color);
    canvas.drawLine(
      center.translate(0, -radius * 0.3),
      center.translate(0, -radius - 12),
      Paint()
        ..color = mint
        ..strokeWidth = 4
        ..strokeCap = StrokeCap.round,
    );
  }

  void _drawLeaf(Canvas canvas, Offset center, double radius, Color color) {
    canvas.save();
    canvas.translate(center.dx, center.dy);
    canvas.rotate(math.pi / 4);
    canvas.drawOval(
      Rect.fromLTWH(-radius, -radius * 0.55, radius * 2, radius * 1.1),
      Paint()..color = color,
    );
    canvas.restore();
  }

  @override
  bool shouldRepaint(covariant _HealthyFoodPainter oldDelegate) {
    return oldDelegate.mint != mint ||
        oldDelegate.orange != orange ||
        oldDelegate.cream != cream ||
        oldDelegate.ink != ink;
  }
}
