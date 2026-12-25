import 'dart:math' as math;
import 'package:library_management/util/ui/material.dart';
import '../../../util/theme/app_palette.dart';

/// The app's mark: an open book on a green seal with a brass bookmark.
/// [open] (0..1) unfolds the pages, used by the splash animation.
class BrandMark extends StatelessWidget {
  const BrandMark({super.key, this.size = 64, this.open = 1});

  final double size;
  final double open;

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    return SizedBox(
      width: size,
      height: size,
      child: CustomPaint(
        painter: _BrandPainter(
          seal: p.primary,
          page: p.isDark ? p.paper : p.surface,
          ribbon: p.accent,
          open: open,
        ),
      ),
    );
  }
}

class _BrandPainter extends CustomPainter {
  _BrandPainter({
    required this.seal,
    required this.page,
    required this.ribbon,
    required this.open,
  });

  final Color seal;
  final Color page;
  final Color ribbon;
  final double open;

  @override
  void paint(Canvas canvas, Size size) {
    final s = size.width;
    final rect = RRect.fromRectAndRadius(
      Offset.zero & size,
      Radius.circular(s * 0.3),
    );
    canvas.drawRRect(rect, Paint()..color = seal);

    final center = Offset(s / 2, s * 0.56);
    final pageW = s * 0.3;
    final pageH = s * 0.4;
    final paint = Paint()..color = page;
    for (final side in [-1.0, 1.0]) {
      canvas.save();
      canvas.translate(center.dx, center.dy);
      // pages rotate from closed (standing) to open (spread)
      final angle = side * (math.pi / 2) * (1 - open) * 0.9;
      canvas.transform(
        (Matrix4.identity()
              ..setEntry(3, 2, 0.002)
              ..rotateY(angle))
            .storage,
      );
      final path = Path()
        ..moveTo(0, -pageH / 2)
        ..quadraticBezierTo(
          side * pageW * 0.5,
          -pageH / 2 - s * 0.05,
          side * pageW,
          -pageH / 2 + s * 0.02,
        )
        ..lineTo(side * pageW, pageH / 2)
        ..quadraticBezierTo(
          side * pageW * 0.5,
          pageH / 2 - s * 0.06,
          0,
          pageH / 2,
        )
        ..close();
      canvas.drawPath(path, paint);
      final lines = Paint()
        ..color = seal.withValues(alpha: 0.25)
        ..strokeWidth = s * 0.018
        ..strokeCap = StrokeCap.round;
      for (var i = 0; i < 3; i++) {
        final y = -pageH * 0.2 + i * pageH * 0.18;
        canvas.drawLine(
          Offset(side * pageW * 0.22, y),
          Offset(side * pageW * 0.78, y + s * 0.006),
          lines,
        );
      }
      canvas.restore();
    }
    // bookmark ribbon
    final rw = s * 0.08;
    final top = center.dy - pageH / 2 - s * 0.02;
    final ribbonPath = Path()
      ..moveTo(center.dx + s * 0.1, top)
      ..lineTo(center.dx + s * 0.1 + rw, top)
      ..lineTo(center.dx + s * 0.1 + rw, top + s * 0.22 * open + s * 0.04)
      ..lineTo(center.dx + s * 0.1 + rw / 2, top + s * 0.18 * open + s * 0.02)
      ..lineTo(center.dx + s * 0.1, top + s * 0.22 * open + s * 0.04)
      ..close();
    canvas.drawPath(ribbonPath, Paint()..color = ribbon);
  }

  @override
  bool shouldRepaint(covariant _BrandPainter old) =>
      old.open != open || old.seal != seal || old.page != page;
}
