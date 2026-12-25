import 'dart:math' as math;
import 'package:library_management/util/ui/material.dart';
import '../../../util/theme/app_theme.dart';

/// Colour sets for generated book covers: background, deep tone, light ink
/// for the title and an accent for the motif.
class CoverPalette {
  const CoverPalette(this.base, this.deep, this.ink, this.accent);

  final Color base;
  final Color deep;
  final Color ink;
  final Color accent;
}

const List<CoverPalette> kCoverPalettes = [
  CoverPalette(
    Color(0xFF2E5E4E),
    Color(0xFF1C3D32),
    Color(0xFFF4EBD9),
    Color(0xFFD9A55B),
  ), // library green
  CoverPalette(
    Color(0xFFE9DCC4),
    Color(0xFFCDB894),
    Color(0xFF3B2E20),
    Color(0xFFB0542E),
  ), // parchment
  CoverPalette(
    Color(0xFF7A2E2A),
    Color(0xFF4E1A18),
    Color(0xFFF6E6D3),
    Color(0xFFE7B062),
  ), // oxblood
  CoverPalette(
    Color(0xFF1F3550),
    Color(0xFF13233A),
    Color(0xFFEDE5D6),
    Color(0xFFE0A25A),
  ), // night blue
  CoverPalette(
    Color(0xFFD7A447),
    Color(0xFFB5832C),
    Color(0xFF2A2015),
    Color(0xFF6E2C1D),
  ), // mustard
  CoverPalette(
    Color(0xFF4F3B5C),
    Color(0xFF33253D),
    Color(0xFFF1E6EE),
    Color(0xFFE3A27A),
  ), // plum
  CoverPalette(
    Color(0xFF2F6B73),
    Color(0xFF1E4A50),
    Color(0xFFF0EADC),
    Color(0xFFF2C07A),
  ), // teal
  CoverPalette(
    Color(0xFFB8613F),
    Color(0xFF8E4529),
    Color(0xFFFBEFE3),
    Color(0xFF2E3B33),
  ), // terracotta
  CoverPalette(
    Color(0xFF2B2A28),
    Color(0xFF181715),
    Color(0xFFEDE6DA),
    Color(0xFFC9A15E),
  ), // charcoal
  CoverPalette(
    Color(0xFF8DA58E),
    Color(0xFF6A8370),
    Color(0xFF1F2A22),
    Color(0xFFF4E8CF),
  ), // sage
];

/// Parses `cover://palette-motif`. Unknown values fall back to a hash of
/// [seed] so every book still gets its own stable cover.
({int palette, int motif}) parseCoverSpec(String url, String seed) {
  final match = RegExp(r'^cover://(\d+)-(\d+)').firstMatch(url);
  if (match != null) {
    return (
      palette: int.parse(match.group(1)!) % kCoverPalettes.length,
      motif: int.parse(match.group(2)!) % CoverArtPainter.motifCount,
    );
  }
  final hash = seed.codeUnits.fold<int>(7, (h, c) => (h * 31 + c) & 0x7fffffff);
  return (
    palette: hash % kCoverPalettes.length,
    motif: (hash ~/ 7) % CoverArtPainter.motifCount,
  );
}

/// An illustrated cover drawn in code: a motif, the title set in the book
/// serif, the author's name and a spine shadow on the binding side.
class CoverArt extends StatelessWidget {
  const CoverArt({
    super.key,
    required this.spec,
    this.title = '',
    this.subtitle = '',
    this.showText = true,
  });

  final ({int palette, int motif}) spec;
  final String title;
  final String subtitle;
  final bool showText;

  @override
  Widget build(BuildContext context) {
    final palette = kCoverPalettes[spec.palette];
    final rtl = Directionality.of(context) == TextDirection.rtl;
    return LayoutBuilder(
      builder: (context, constraints) {
        final w = constraints.maxWidth.isFinite ? constraints.maxWidth : 120.0;
        final small = w < 70;
        return Stack(
          fit: StackFit.expand,
          children: [
            CustomPaint(
              painter: CoverArtPainter(
                palette: palette,
                motif: spec.motif,
                spineOnRight: rtl,
              ),
            ),
            if (showText && !small && title.isNotEmpty)
              Padding(
                padding: EdgeInsetsDirectional.fromSTEB(
                  w * 0.16,
                  w * 0.12,
                  w * 0.1,
                  w * 0.1,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    if (subtitle.isNotEmpty)
                      Text(
                        subtitle,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontFamily: kBodyFont,
                          fontSize: math.max(7, w * 0.075),
                          fontWeight: FontWeight.w700,
                          letterSpacing: 0.6,
                          color: palette.ink.withValues(alpha: 0.78),
                        ),
                      ),
                    const Spacer(),
                    Text(
                      title,
                      maxLines: 3,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontFamily: kDisplayFont,
                        fontSize: math.max(10, w * 0.14),
                        fontWeight: FontWeight.w700,
                        height: 1.15,
                        color: palette.ink,
                      ),
                    ),
                    SizedBox(height: w * 0.05),
                    Container(
                      width: w * 0.18,
                      height: math.max(1.5, w * 0.012),
                      color: palette.accent,
                    ),
                  ],
                ),
              ),
          ],
        );
      },
    );
  }
}

class CoverArtPainter extends CustomPainter {
  CoverArtPainter({
    required this.palette,
    required this.motif,
    this.spineOnRight = false,
  });

  static const int motifCount = 8;

  final CoverPalette palette;
  final int motif;
  final bool spineOnRight;

  @override
  void paint(Canvas canvas, Size size) {
    final rect = Offset.zero & size;
    canvas.drawRect(
      rect,
      Paint()
        ..shader = LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [palette.base, Color.lerp(palette.base, palette.deep, 0.55)!],
        ).createShader(rect),
    );

    canvas.save();
    canvas.clipRect(rect);
    switch (motif) {
      case 0:
        _arcs(canvas, size);
      case 1:
        _stripes(canvas, size);
      case 2:
        _sun(canvas, size);
      case 3:
        _dots(canvas, size);
      case 4:
        _waves(canvas, size);
      case 5:
        _star(canvas, size);
      case 6:
        _arch(canvas, size);
      default:
        _blocks(canvas, size);
    }
    canvas.restore();

    // paper grain: two faint diagonal sheens
    canvas.drawRect(
      rect,
      Paint()
        ..shader = LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            Colors.white.withValues(alpha: 0.08),
            Colors.transparent,
            Colors.black.withValues(alpha: 0.12),
          ],
          stops: const [0, 0.5, 1],
        ).createShader(rect),
    );

    // spine
    final spineWidth = size.width * 0.07;
    final spineRect = spineOnRight
        ? Rect.fromLTWH(size.width - spineWidth, 0, spineWidth, size.height)
        : Rect.fromLTWH(0, 0, spineWidth, size.height);
    canvas.drawRect(
      spineRect,
      Paint()
        ..shader = LinearGradient(
          begin: spineOnRight ? Alignment.centerRight : Alignment.centerLeft,
          end: spineOnRight ? Alignment.centerLeft : Alignment.centerRight,
          colors: [
            Colors.black.withValues(alpha: 0.28),
            Colors.white.withValues(alpha: 0.10),
            Colors.black.withValues(alpha: 0.06),
          ],
          stops: const [0, 0.55, 1],
        ).createShader(spineRect),
    );
  }

  Paint get _accent => Paint()..color = palette.accent;

  Paint _line(double width, [double alpha = 1]) => Paint()
    ..style = PaintingStyle.stroke
    ..strokeWidth = width
    ..color = palette.accent.withValues(alpha: alpha);

  void _arcs(Canvas canvas, Size s) {
    final center = Offset(s.width * 1.05, s.height * -0.05);
    for (var i = 1; i <= 9; i++) {
      canvas.drawCircle(
        center,
        s.width * 0.16 * i,
        _line(s.width * 0.018, 0.55 + 0.05 * (i % 3)),
      );
    }
  }

  void _stripes(Canvas canvas, Size s) {
    final band = Rect.fromLTWH(0, s.height * 0.12, s.width, s.height * 0.34);
    canvas.drawRect(
      band,
      Paint()..color = palette.deep.withValues(alpha: 0.65),
    );
    for (var i = 0; i < 7; i++) {
      final x = s.width * (0.18 + i * 0.12);
      canvas.drawLine(
        Offset(x, band.top),
        Offset(x, band.bottom),
        _line(s.width * 0.035, i.isEven ? 0.9 : 0.45),
      );
    }
  }

  void _sun(Canvas canvas, Size s) {
    final c = Offset(s.width * 0.62, s.height * 0.32);
    canvas.drawCircle(c, s.width * 0.26, _accent);
    for (var i = 0; i < 6; i++) {
      final y = s.height * (0.36 + i * 0.045);
      canvas.drawLine(
        Offset(0, y),
        Offset(s.width, y),
        Paint()
          ..color = palette.base
          ..strokeWidth = s.height * 0.012,
      );
    }
  }

  void _dots(Canvas canvas, Size s) {
    final step = s.width / 7;
    for (var y = step * 0.8; y < s.height * 0.6; y += step) {
      for (var x = step * 0.8; x < s.width; x += step) {
        final r = step * (0.08 + 0.1 * ((x + y) / (s.width + s.height)));
        canvas.drawCircle(Offset(x, y), r, _accent);
      }
    }
  }

  void _waves(Canvas canvas, Size s) {
    for (var i = 0; i < 6; i++) {
      final path = Path();
      final baseY = s.height * (0.12 + i * 0.075);
      path.moveTo(0, baseY);
      for (double x = 0; x <= s.width; x += 2) {
        path.lineTo(
          x,
          baseY + math.sin(x / s.width * math.pi * 3 + i) * s.height * 0.018,
        );
      }
      canvas.drawPath(path, _line(s.width * 0.02, 0.4 + 0.1 * (i % 4)));
    }
  }

  void _star(Canvas canvas, Size s) {
    // eight-pointed star, a classic geometric ornament
    final c = Offset(s.width * 0.55, s.height * 0.3);
    final r = s.width * 0.3;
    final path = Path();
    for (var i = 0; i < 16; i++) {
      final angle = i * math.pi / 8 - math.pi / 2;
      final radius = i.isEven ? r : r * 0.62;
      final p = c + Offset(math.cos(angle), math.sin(angle)) * radius;
      if (i == 0) {
        path.moveTo(p.dx, p.dy);
      } else {
        path.lineTo(p.dx, p.dy);
      }
    }
    path.close();
    canvas.drawPath(path, _line(s.width * 0.022));
    canvas.drawCircle(c, r * 0.32, _accent);
    canvas.drawCircle(c, r * 1.18, _line(s.width * 0.01, 0.5));
  }

  void _arch(Canvas canvas, Size s) {
    final w = s.width * 0.5;
    final left = s.width * 0.3;
    final top = s.height * 0.1;
    final h = s.height * 0.42;
    final path = Path()
      ..moveTo(left, top + h)
      ..lineTo(left, top + w / 2)
      ..arcToPoint(
        Offset(left + w, top + w / 2),
        radius: Radius.circular(w / 2),
      )
      ..lineTo(left + w, top + h)
      ..close();
    canvas.drawPath(path, Paint()..color = palette.deep.withValues(alpha: 0.7));
    canvas.drawPath(path, _line(s.width * 0.02));
    canvas.drawCircle(Offset(left + w / 2, top + w * 0.55), w * 0.12, _accent);
  }

  void _blocks(Canvas canvas, Size s) {
    final colors = [
      palette.accent,
      palette.deep,
      palette.ink.withValues(alpha: 0.35),
    ];
    for (var i = 0; i < 4; i++) {
      canvas.drawRect(
        Rect.fromLTWH(
          s.width * (0.2 + i * 0.06),
          s.height * (0.1 + i * 0.07),
          s.width * (0.62 - i * 0.08),
          s.height * 0.08,
        ),
        Paint()..color = colors[i % colors.length],
      );
    }
  }

  @override
  bool shouldRepaint(covariant CoverArtPainter old) =>
      old.motif != motif ||
      old.palette != palette ||
      old.spineOnRight != spineOnRight;
}
