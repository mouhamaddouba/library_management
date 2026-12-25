import 'package:library_management/util/ui/material.dart';
import 'motion.dart';

/// Cross-fade between two pieces of content with a small shift, so state
/// changes (loading to content, tab to tab) never cut.
class SmoothSwitcher extends StatelessWidget {
  const SmoothSwitcher({
    super.key,
    required this.child,
    this.duration = Motion.standard,
    this.shift = 12,
    this.alignment = Alignment.topCenter,
  });

  final Widget child;
  final Duration duration;
  final double shift;
  final Alignment alignment;

  @override
  Widget build(BuildContext context) {
    return AnimatedSwitcher(
      duration: duration,
      reverseDuration: duration * 0.7,
      switchInCurve: Motion.ease,
      switchOutCurve: Motion.exit,
      layoutBuilder: (current, previous) =>
          Stack(alignment: alignment, children: [...previous, ?current]),
      transitionBuilder: (child, animation) {
        final slide = Tween<Offset>(
          begin: Offset(0, shift / 400),
          end: Offset.zero,
        ).animate(animation);
        return FadeTransition(
          opacity: animation,
          child: SlideTransition(position: slide, child: child),
        );
      },
      child: child,
    );
  }
}
