import 'package:flutter/animation.dart';
import 'package:flutter/physics.dart';

/// Motion language of the app: calm, soft and unhurried.
///
/// Everything settles with long decelerating curves or gently damped
/// springs, so nothing snaps or bounces hard. Screens use these values
/// instead of inventing their own durations.
class Motion {
  Motion._();

  /// tiny state changes (press, toggles)
  static const Duration quick = Duration(milliseconds: 180);

  /// most UI changes (switching content, expanding cards)
  static const Duration standard = Duration(milliseconds: 340);

  /// entrances and larger layout moves
  static const Duration calm = Duration(milliseconds: 520);

  /// hero moments (splash, success)
  static const Duration slow = Duration(milliseconds: 820);

  /// page push / pop
  static const Duration page = Duration(milliseconds: 480);

  /// delay between items of a staggered list
  static const Duration stagger = Duration(milliseconds: 55);

  /// long, soft deceleration. The default curve.
  static const Curve ease = Cubic(0.22, 1.0, 0.36, 1.0);

  /// symmetric ease for things that move in place
  static const Curve inOut = Cubic(0.65, 0.0, 0.35, 1.0);

  /// for content leaving the screen
  static const Curve exit = Cubic(0.4, 0.0, 1.0, 1.0);

  /// gently damped spring, the slightest overshoot
  static const Curve spring = SpringCurve(damping: 0.82, stiffness: 180);

  /// softer spring for large surfaces (sheets, nav pill)
  static const Curve softSpring = SpringCurve(damping: 0.9, stiffness: 120);

  static SpringDescription springDescription({
    double damping = 0.82,
    double stiffness = 180,
  }) => SpringDescription.withDampingRatio(
    mass: 1,
    stiffness: stiffness,
    ratio: damping,
  );
}

/// A curve that follows a damped spring from 0 to 1.
///
/// The simulation is normalised so that the curve always ends at exactly 1,
/// which lets springs drive any implicit animation (AnimatedAlign, etc).
class SpringCurve extends Curve {
  const SpringCurve({this.damping = 0.82, this.stiffness = 180});

  final double damping;
  final double stiffness;

  @override
  double transformInternal(double t) {
    final simulation = SpringSimulation(
      Motion.springDescription(damping: damping, stiffness: stiffness),
      0,
      1,
      0,
    );
    // run the spring over a fixed time window, then pin the end to 1.
    const window = 1.25;
    final value = simulation.x(t * window);
    final end = simulation.x(window);
    return value / end;
  }
}
