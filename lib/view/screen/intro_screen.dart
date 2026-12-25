import 'dart:math' as math;
import 'package:library_management/util/ui/material.dart';
import 'package:library_management/view/signup_signin/signin_screen.dart';
import 'package:library_management/view/signup_signin/signup_screen.dart';
import 'package:library_management/view/widget/general/general_app_actions_button.dart';
import 'package:easy_localization/easy_localization.dart' as locale;
import '../../util/motion/motion.dart';
import '../../util/motion/page_transition.dart';
import '../../util/motion/reveal.dart';
import '../../util/theme/app_palette.dart';
import '../widget/general/book_image_widget.dart';
import '../widget/general/brand_mark.dart';

class IntroScreen extends StatelessWidget {
  const IntroScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    final size = MediaQuery.sizeOf(context);
    return Scaffold(
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Padding(
              padding: const EdgeInsetsDirectional.fromSTEB(24, 16, 24, 0),
              child: Reveal(
                child: Row(
                  children: [
                    const BrandMark(size: 36),
                    const SizedBox(width: 10),
                    Text(
                      locale.tr('app_name'),
                      style: context.text.headlineSmall,
                    ),
                  ],
                ),
              ),
            ),
            const Expanded(child: _FloatingShelf()),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 28),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Reveal(
                    delay: const Duration(milliseconds: 250),
                    child: Text(
                      locale.tr('intro_title'),
                      style: context.text.displaySmall?.copyWith(height: 1.2),
                    ),
                  ),
                  const SizedBox(height: 10),
                  Reveal(
                    delay: const Duration(milliseconds: 350),
                    child: Text(
                      locale.tr('intro_subtitle'),
                      style: context.text.bodyLarge?.copyWith(color: p.inkSoft),
                    ),
                  ),
                  const SizedBox(height: 28),
                  Reveal(
                    delay: const Duration(milliseconds: 450),
                    child: Hero(
                      tag: 'signInButton',
                      child: GeneralAppActionsButton(
                        title: locale.tr('signIn'),
                        onTap: () => AppNav.to(() => SignInScreen()),
                        width: size.width,
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  Reveal(
                    delay: const Duration(milliseconds: 520),
                    child: GeneralAppActionsButton(
                      title: locale.tr('signUp'),
                      onTap: () => AppNav.to(() => SignUpScreen()),
                      width: size.width,
                      isOutLine: true,
                    ),
                  ),
                  const SizedBox(height: 20),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// A few books floating in the air, drifting slowly as if on water.
class _FloatingShelf extends StatefulWidget {
  const _FloatingShelf();

  @override
  State<_FloatingShelf> createState() => _FloatingShelfState();
}

class _FloatingShelfState extends State<_FloatingShelf>
    with SingleTickerProviderStateMixin {
  late final AnimationController _drift = AnimationController(
    vsync: this,
    duration: const Duration(seconds: 9),
  )..repeat();

  static const _books = [
    // (cover, title, x, y, width, tilt), x and y relative to the centre
    ('cover://0-6', 'زقاق المدق', -0.31, -0.46, 0.25, -0.12),
    ('cover://4-1', 'Pride and Prejudice', 0.31, -0.5, 0.25, 0.1),
    ('cover://1-4', 'The Prophet', -0.33, 0.5, 0.23, 0.09),
    ('cover://3-2', 'رجال في الشمس', 0.33, 0.46, 0.24, -0.08),
    ('cover://7-4', '1984', 0.0, 0.02, 0.36, 0.0),
  ];

  @override
  void dispose() {
    _drift.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    return LayoutBuilder(
      builder: (context, constraints) {
        final w = constraints.maxWidth;
        final h = constraints.maxHeight;
        return Stack(
          clipBehavior: Clip.none,
          children: [
            Positioned.fill(
              child: CustomPaint(
                painter: _GlowPainter(p.accentSoft, p.primarySoft),
              ),
            ),
            for (var i = 0; i < _books.length; i++)
              AnimatedBuilder(
                animation: _drift,
                builder: (context, child) {
                  final b = _books[i];
                  final t = _drift.value * 2 * math.pi + i * 1.3;
                  final bookW = w * b.$5;
                  final x = w / 2 + b.$3 * w - bookW / 2 + math.cos(t) * 4;
                  final y =
                      h / 2 + b.$4 * h * 0.5 - bookW * 0.75 + math.sin(t) * 7;
                  return Positioned(
                    left: x,
                    top: y,
                    width: bookW,
                    child: Transform.rotate(
                      angle: b.$6 + math.sin(t) * 0.02,
                      child: child,
                    ),
                  );
                },
                child: Reveal(
                  index: i,
                  delay: const Duration(milliseconds: 80),
                  offset: 30,
                  duration: Motion.slow,
                  child: BookImageWidget(
                    url: _books[i].$1,
                    title: _books[i].$2,
                    elevated: true,
                    radius: 8,
                  ),
                ),
              ),
          ],
        );
      },
    );
  }
}

class _GlowPainter extends CustomPainter {
  _GlowPainter(this.warm, this.cool);

  final Color warm;
  final Color cool;

  @override
  void paint(Canvas canvas, Size size) {
    void glow(Offset c, double r, Color color) {
      canvas.drawCircle(
        c,
        r,
        Paint()
          ..shader = RadialGradient(
            colors: [color, color.withValues(alpha: 0)],
          ).createShader(Rect.fromCircle(center: c, radius: r)),
      );
    }

    glow(Offset(size.width * 0.3, size.height * 0.35), size.width * 0.55, warm);
    glow(Offset(size.width * 0.75, size.height * 0.7), size.width * 0.5, cool);
  }

  @override
  bool shouldRepaint(covariant _GlowPainter oldDelegate) =>
      oldDelegate.warm != warm || oldDelegate.cool != cool;
}
