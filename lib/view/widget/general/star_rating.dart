import 'package:library_management/util/ui/material.dart';
import '../../../util/motion/motion.dart';
import '../../../util/motion/pressable.dart';
import '../../../util/theme/app_palette.dart';

/// Read-only stars (supports halves).
class StarRow extends StatelessWidget {
  const StarRow({super.key, required this.rating, this.size = 14, this.color});

  final double rating;
  final double size;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    final c = color ?? p.accent;
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: List.generate(5, (i) {
        final value = rating - i;
        final icon = value >= 0.75
            ? Icons.star_rounded
            : value >= 0.25
            ? Icons.star_half_rounded
            : Icons.star_outline_rounded;
        return Icon(icon, size: size, color: value >= 0.25 ? c : p.inkFaint);
      }),
    );
  }
}

/// Tappable stars; each star pops gently when chosen.
class StarRatingInput extends StatelessWidget {
  const StarRatingInput({
    super.key,
    required this.value,
    required this.onChanged,
    this.size = 40,
  });

  final int value;
  final ValueChanged<int> onChanged;
  final double size;

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(5, (i) {
        final active = i < value;
        return Pressable(
          scale: 0.85,
          onTap: () => onChanged(i + 1),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 4),
            child: AnimatedScale(
              scale: active ? 1.0 : 0.86,
              duration: Motion.calm,
              curve: Motion.spring,
              child: AnimatedSwitcher(
                duration: Motion.standard,
                child: Icon(
                  active ? Icons.star_rounded : Icons.star_outline_rounded,
                  key: ValueKey(active),
                  size: size,
                  color: active ? p.accent : p.inkFaint,
                ),
              ),
            ),
          ),
        );
      }),
    );
  }
}
