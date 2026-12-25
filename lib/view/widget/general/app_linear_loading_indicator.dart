import 'package:library_management/util/ui/material.dart';
import '../../../util/motion/motion.dart';
import '../../../util/theme/app_palette.dart';

/// Reading progress bar that fills softly to [value].
class AppLinearLoadingIndicator extends StatelessWidget {
  const AppLinearLoadingIndicator({
    super.key,
    required this.value,
    this.height = 6,
    this.color,
    this.trackColor,
  });

  final double value;
  final double height;
  final Color? color;
  final Color? trackColor;

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    return ClipRRect(
      borderRadius: BorderRadius.circular(height),
      child: SizedBox(
        height: height,
        child: Stack(
          children: [
            Positioned.fill(
              child: ColoredBox(color: trackColor ?? p.surfaceAlt),
            ),
            TweenAnimationBuilder<double>(
              tween: Tween(begin: 0, end: value.clamp(0.0, 1.0)),
              duration: Motion.slow,
              curve: Motion.ease,
              builder: (context, v, _) => FractionallySizedBox(
                alignment: AlignmentDirectional.centerStart,
                widthFactor: v,
                child: Container(
                  decoration: BoxDecoration(
                    color: color ?? p.accent,
                    borderRadius: BorderRadius.circular(height),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
