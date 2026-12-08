import 'dart:math' as math;
import 'package:material_ui/material_ui.dart';

class FanIcon extends StatelessWidget {
  const FanIcon({
    super.key,
    required this.size,
    required this.color,
  });

  final double size;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: size,
      height: size,
      child: CustomPaint(
        painter: _FanIconPainter(color: color),
      ),
    );
  }
}

class _FanIconPainter extends CustomPainter {
  final Color color;

  _FanIconPainter({required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.fill
      ..isAntiAlias = true;

    final center = Offset(size.width / 2, size.height / 2);
    final r = size.width / 2;

    // Draw 4 blades
    for (int i = 0; i < 4; i++) {
      canvas.save();
      canvas.translate(center.dx, center.dy);
      canvas.rotate(i * (math.pi / 2));

      final path = Path();
      path.moveTo(0, 0);
      path.cubicTo(
        r * 0.45, -r * 0.15,
        r * 0.85, -r * 0.55,
        r * 0.5, -r * 0.9,
      );
      path.cubicTo(
        r * 0.1, -r * 0.85,
        0, -r * 0.45,
        0, 0,
      );
      canvas.drawPath(path, paint);
      canvas.restore();
    }

    // Draw center circle hub
    canvas.drawCircle(center, r * 0.22, paint);
  }

  @override
  bool shouldRepaint(covariant _FanIconPainter oldDelegate) {
    return oldDelegate.color != color;
  }
}
