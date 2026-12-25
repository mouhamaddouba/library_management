import 'dart:ui';
import 'package:library_management/util/ui/material.dart';
import '../../../util/theme/app_palette.dart';

/// Frosted surface: blurs what is behind it and adds a hairline edge.
class Glass extends StatelessWidget {
  const Glass({
    super.key,
    required this.child,
    this.radius = 24,
    this.blur = 18,
    this.tint,
    this.padding,
    this.border = true,
  });

  final Widget child;
  final double radius;
  final double blur;
  final Color? tint;
  final EdgeInsetsGeometry? padding;
  final bool border;

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    return ClipRRect(
      borderRadius: BorderRadius.circular(radius),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: blur, sigmaY: blur),
        child: Container(
          padding: padding,
          decoration: BoxDecoration(
            color: tint ?? p.surface.withValues(alpha: p.isDark ? 0.62 : 0.72),
            borderRadius: BorderRadius.circular(radius),
            border: border
                ? Border.all(
                    color: (p.isDark ? Colors.white : Colors.black).withValues(
                      alpha: p.isDark ? 0.08 : 0.05,
                    ),
                  )
                : null,
          ),
          child: child,
        ),
      ),
    );
  }
}
