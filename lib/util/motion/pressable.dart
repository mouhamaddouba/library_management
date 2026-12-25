import 'package:library_management/util/ui/material.dart';
import 'package:flutter/physics.dart';
import 'package:flutter/services.dart';
import 'motion.dart';

/// Wraps any child with a soft press: it sinks a little while held and
/// springs back on release. Used for every tappable surface in the app.
class Pressable extends StatefulWidget {
  const Pressable({
    super.key,
    required this.child,
    this.onTap,
    this.onLongPress,
    this.scale = 0.965,
    this.haptic = true,
    this.enabled = true,
    this.behavior = HitTestBehavior.opaque,
    this.semanticLabel,
  });

  final Widget child;
  final VoidCallback? onTap;
  final VoidCallback? onLongPress;
  final double scale;
  final bool haptic;
  final bool enabled;
  final HitTestBehavior behavior;
  final String? semanticLabel;

  @override
  State<Pressable> createState() => _PressableState();
}

class _PressableState extends State<Pressable>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller = AnimationController.unbounded(
    vsync: this,
    value: 1,
  );

  void _animateTo(double target, {double velocity = 0}) {
    _controller.animateWith(
      SpringSimulation(
        Motion.springDescription(damping: 0.72, stiffness: 420),
        _controller.value,
        target,
        velocity,
      ),
    );
  }

  bool get _active =>
      widget.enabled && (widget.onTap != null || widget.onLongPress != null);

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      enabled: _active,
      label: widget.semanticLabel,
      child: GestureDetector(
        behavior: widget.behavior,
        onTapDown: _active ? (_) => _animateTo(widget.scale) : null,
        onTapCancel: _active ? () => _animateTo(1) : null,
        onTapUp: _active ? (_) => _animateTo(1, velocity: 2) : null,
        onTap: _active
            ? () {
                if (widget.haptic) HapticFeedback.selectionClick();
                widget.onTap?.call();
              }
            : null,
        onLongPress: widget.enabled ? widget.onLongPress : null,
        child: AnimatedBuilder(
          animation: _controller,
          builder: (context, child) =>
              Transform.scale(scale: _controller.value, child: child),
          child: AnimatedOpacity(
            duration: Motion.standard,
            opacity: widget.enabled ? 1 : 0.45,
            child: widget.child,
          ),
        ),
      ),
    );
  }
}
