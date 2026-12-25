import 'package:library_management/util/ui/material.dart';
import 'motion.dart';

/// Soft entrance: the child fades in while rising a few pixels and
/// settling from a hair smaller than its size.
///
/// Pass [index] inside lists to stagger items one after the other.
class Reveal extends StatefulWidget {
  const Reveal({
    super.key,
    required this.child,
    this.index = 0,
    this.delay = Duration.zero,
    this.offset = 18,
    this.axis = Axis.vertical,
    this.duration = Motion.calm,
    this.maxStaggered = 8,
  });

  final Widget child;
  final int index;
  final Duration delay;
  final double offset;
  final Axis axis;
  final Duration duration;
  final int maxStaggered;

  @override
  State<Reveal> createState() => _RevealState();
}

class _RevealState extends State<Reveal> with SingleTickerProviderStateMixin {
  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: widget.duration,
  );
  late final Animation<double> _curve = CurvedAnimation(
    parent: _controller,
    curve: Motion.ease,
  );

  @override
  void initState() {
    super.initState();
    final step = widget.index.clamp(0, widget.maxStaggered);
    final wait = widget.delay + Motion.stagger * step;
    if (wait == Duration.zero) {
      _controller.forward();
    } else {
      Future.delayed(wait, () {
        if (mounted) _controller.forward();
      });
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _curve,
      builder: (context, child) {
        final t = _curve.value;
        final shift = (1 - t) * widget.offset;
        return Opacity(
          opacity: t.clamp(0.0, 1.0),
          child: Transform.translate(
            offset: widget.axis == Axis.vertical
                ? Offset(0, shift)
                : Offset(shift, 0),
            child: Transform.scale(scale: 0.985 + 0.015 * t, child: child),
          ),
        );
      },
      child: widget.child,
    );
  }
}
