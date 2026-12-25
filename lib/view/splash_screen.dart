import 'package:library_management/util/ui/material.dart';
import 'package:easy_localization/easy_localization.dart' as locale;
import 'package:library_management/util/initial_screen_getter.dart';
import '../util/motion/motion.dart';
import '../util/theme/app_palette.dart';
import 'widget/general/brand_mark.dart';

/// Opening screen: the book mark opens softly, the name fades in, then the
/// app moves on to the right home.
class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1500),
  );

  @override
  void initState() {
    super.initState();
    _controller.forward();
    Future.delayed(const Duration(milliseconds: 1700), () {
      if (mounted) initialScreenGetter();
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    final open = CurvedAnimation(
      parent: _controller,
      curve: const Interval(0, 0.7, curve: Motion.ease),
    );
    final words = CurvedAnimation(
      parent: _controller,
      curve: const Interval(0.35, 1, curve: Motion.ease),
    );
    return Scaffold(
      backgroundColor: p.paper,
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            AnimatedBuilder(
              animation: open,
              builder: (context, _) => Opacity(
                opacity: open.value,
                child: Transform.scale(
                  scale: 0.85 + 0.15 * open.value,
                  child: BrandMark(size: 92, open: open.value),
                ),
              ),
            ),
            const SizedBox(height: 22),
            FadeTransition(
              opacity: words,
              child: SlideTransition(
                position: Tween(
                  begin: const Offset(0, 0.4),
                  end: Offset.zero,
                ).animate(words),
                child: Column(
                  children: [
                    Text(
                      locale.tr('app_name'),
                      style: context.text.headlineLarge,
                    ),
                    const SizedBox(height: 6),
                    Text(
                      locale.tr('app_tagline'),
                      style: context.text.bodyMedium?.copyWith(
                        color: p.inkSoft,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
