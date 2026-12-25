import 'dart:math' as math;
import 'package:library_management/util/ui/material.dart';
import '../../../util/theme/app_palette.dart';

/// A small hand-drawn map (streets, a river, a park and pins), used as a
/// light preview where loading a real map would be too heavy.
class MapPreview extends StatelessWidget {
  const MapPreview({super.key, this.seed = 3, this.pins = 4});

  final int seed;
  final int pins;

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    return CustomPaint(
      painter: _MapPainter(
        land: p.isDark ? const Color(0xFF221F1B) : const Color(0xFFEDE6D8),
        road: p.isDark ? const Color(0xFF34302A) : const Color(0xFFFFFBF4),
        water: p.isDark ? const Color(0xFF1C2B2E) : const Color(0xFFCFE0DE),
        park: p.isDark ? const Color(0xFF1F2E25) : const Color(0xFFD6E5D2),
        pin: p.primary,
        dot: p.accent,
        seed: seed,
        pins: pins,
      ),
    );
  }
}

class _MapPainter extends CustomPainter {
  _MapPainter({
    required this.land,
    required this.road,
    required this.water,
    required this.park,
    required this.pin,
    required this.dot,
    required this.seed,
    required this.pins,
  });

  final Color land, road, water, park, pin, dot;
  final int seed;
  final int pins;

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width, h = size.height;
    canvas.drawRect(Offset.zero & size, Paint()..color = land);
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(w * 0.62, h * 0.08, w * 0.24, h * 0.36),
        const Radius.circular(18),
      ),
      Paint()..color = park,
    );
    final river = Path()..moveTo(-10, h * 0.78);
    for (double x = 0; x <= w + 10; x += 8) {
      river.lineTo(x, h * 0.7 + math.sin(x / w * math.pi * 2.2) * h * 0.08);
    }
    canvas.drawPath(
      river,
      Paint()
        ..color = water
        ..style = PaintingStyle.stroke
        ..strokeWidth = h * 0.12,
    );
    final roads = Paint()
      ..color = road
      ..strokeWidth = 7
      ..strokeCap = StrokeCap.round;
    for (var i = 0; i < 5; i++) {
      final x = w * (0.08 + i * 0.22);
      canvas.drawLine(Offset(x, -5), Offset(x + w * 0.08, h + 5), roads);
    }
    for (var i = 0; i < 3; i++) {
      final y = h * (0.18 + i * 0.3);
      canvas.drawLine(Offset(-5, y), Offset(w + 5, y - h * 0.05), roads);
    }
    final random = math.Random(seed);
    for (var i = 0; i < pins; i++) {
      final c = Offset(
        w * (0.15 + random.nextDouble() * 0.7),
        h * (0.15 + random.nextDouble() * 0.4),
      );
      canvas.drawCircle(
        c + const Offset(0, 2),
        9,
        Paint()..color = Colors.black.withValues(alpha: 0.12),
      );
      canvas.drawCircle(c, 9, Paint()..color = pin);
      canvas.drawCircle(c, 3.5, Paint()..color = dot);
    }
  }

  @override
  bool shouldRepaint(covariant _MapPainter old) =>
      old.land != land || old.seed != seed;
}
