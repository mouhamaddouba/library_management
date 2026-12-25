import 'package:library_management/util/ui/material.dart';
import '../../../util/motion/motion.dart';
import '../../../util/motion/pressable.dart';
import '../../../util/theme/app_palette.dart';

/// Main button of the app: a soft pill that sinks when pressed.
///
/// [isOutLine] gives the quiet secondary style. While [loading] the label
/// gives way to a small breathing loader without changing the size.
class GeneralAppActionsButton extends StatelessWidget {
  const GeneralAppActionsButton({
    super.key,
    required this.title,
    required this.onTap,
    this.width,
    this.isOutLine = false,
    this.color,
    this.titleColor,
    this.icon,
    this.loading = false,
    this.height = 56,
    this.compact = false,
  });

  final String title;
  final VoidCallback? onTap;
  final double? width;
  final bool isOutLine;
  final Color? color;
  final Color? titleColor;
  final IconData? icon;
  final bool loading;
  final double height;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    final background = isOutLine ? Colors.transparent : (color ?? p.primary);
    final foreground = titleColor ?? (isOutLine ? p.ink : p.onPrimary);
    final h = compact ? 44.0 : height;

    return Pressable(
      onTap: loading ? null : onTap,
      enabled: onTap != null || loading,
      child: AnimatedContainer(
        duration: Motion.standard,
        curve: Motion.ease,
        width: width,
        height: h,
        padding: EdgeInsets.symmetric(horizontal: compact ? 16 : 20),
        decoration: BoxDecoration(
          color: background,
          borderRadius: BorderRadius.circular(h / 2),
          border: isOutLine ? Border.all(color: p.line, width: 1.2) : null,
          boxShadow: isOutLine || p.isDark
              ? null
              : [
                  BoxShadow(
                    color: background.withValues(alpha: 0.28),
                    blurRadius: 22,
                    offset: const Offset(0, 10),
                    spreadRadius: -8,
                  ),
                ],
        ),
        child: Center(
          child: AnimatedSwitcher(
            duration: Motion.standard,
            switchInCurve: Motion.ease,
            child: loading
                ? _DotsLoader(key: const ValueKey('loading'), color: foreground)
                : Row(
                    key: ValueKey(title),
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      if (icon != null) ...[
                        Icon(icon, size: compact ? 18 : 20, color: foreground),
                        const SizedBox(width: 10),
                      ],
                      Flexible(
                        child: Text(
                          title,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style:
                              (compact
                                      ? context.text.labelLarge
                                      : context.text.titleSmall)
                                  ?.copyWith(
                                    color: foreground,
                                    fontSize: compact ? 13 : 15,
                                  ),
                        ),
                      ),
                    ],
                  ),
          ),
        ),
      ),
    );
  }
}

class _DotsLoader extends StatefulWidget {
  const _DotsLoader({super.key, required this.color});

  final Color color;

  @override
  State<_DotsLoader> createState() => _DotsLoaderState();
}

class _DotsLoaderState extends State<_DotsLoader>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1100),
  )..repeat();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, _) => Row(
        mainAxisSize: MainAxisSize.min,
        children: List.generate(3, (i) {
          final t = ((_controller.value - i * 0.16) % 1.0);
          final wave = Curves.easeInOut.transform(
            t < 0.5 ? t * 2 : (1 - t) * 2,
          );
          return Container(
            margin: const EdgeInsets.symmetric(horizontal: 3),
            width: 7,
            height: 7,
            decoration: BoxDecoration(
              color: widget.color.withValues(alpha: 0.35 + 0.65 * wave),
              shape: BoxShape.circle,
            ),
            transform: Matrix4.translationValues(0, -3 * wave, 0),
          );
        }),
      ),
    );
  }
}
