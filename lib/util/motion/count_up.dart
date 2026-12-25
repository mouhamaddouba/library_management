import 'package:library_management/util/ui/material.dart';
import 'motion.dart';

/// Number that counts up softly from zero the first time it appears.
class CountUp extends StatelessWidget {
  const CountUp({
    super.key,
    required this.value,
    this.style,
    this.duration = Motion.slow,
    this.format,
  });

  final num value;
  final TextStyle? style;
  final Duration duration;
  final String Function(num value)? format;

  @override
  Widget build(BuildContext context) {
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0, end: value.toDouble()),
      duration: duration,
      curve: Motion.ease,
      builder: (context, current, _) => Text(
        format?.call(current) ?? current.round().toString(),
        style: style,
      ),
    );
  }
}
