import 'package:library_management/util/ui/material.dart';
import '../../../util/theme/app_palette.dart';

/// Calm loader: three book spines that lean and straighten in turn.
class AppLoadingIndicator extends StatefulWidget {
  const AppLoadingIndicator({super.key, this.size = 34, this.color});

  final double size;
  final Color? color;

  @override
  State<AppLoadingIndicator> createState() => _AppLoadingIndicatorState();
}

class _AppLoadingIndicatorState extends State<AppLoadingIndicator>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1500),
  )..repeat();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    final colors = [widget.color ?? p.primary, p.accent, p.inkFaint];
    final s = widget.size;
    return Center(
      child: SizedBox(
        width: s * 1.2,
        height: s,
        child: AnimatedBuilder(
          animation: _controller,
          builder: (context, _) => Row(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.end,
            children: List.generate(3, (i) {
              final t = (_controller.value - i * 0.18) % 1.0;
              final lean = Curves.easeInOutCubic.transform(
                t < 0.5 ? t * 2 : (1 - t) * 2,
              );
              return Padding(
                padding: EdgeInsets.symmetric(horizontal: s * 0.04),
                child: Transform.rotate(
                  angle: -0.32 * lean,
                  alignment: Alignment.bottomCenter,
                  child: Container(
                    width: s * 0.2,
                    height: s * (0.72 + 0.12 * (i % 2)),
                    decoration: BoxDecoration(
                      color: colors[i],
                      borderRadius: BorderRadius.circular(s * 0.05),
                    ),
                  ),
                ),
              );
            }),
          ),
        ),
      ),
    );
  }
}
