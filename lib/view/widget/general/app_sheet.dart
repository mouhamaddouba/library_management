import 'package:library_management/util/ui/material.dart';
import 'package:get/get.dart';
import '../../../util/motion/motion.dart';
import '../../../util/theme/app_palette.dart';

/// Opens a bottom sheet that rises on a soft spring, with a rounded
/// paper surface, a grab handle and a dimmed, blurred backdrop.
Future<T?> showAppSheet<T>({
  required Widget Function(BuildContext context) builder,
  bool isDismissible = true,
  bool scrollable = false,
}) {
  final context = Get.context!;
  return Navigator.of(context).push<T>(
    _SheetRoute<T>(
      builder: builder,
      isDismissible: isDismissible,
      scrollable: scrollable,
      barrierLabel: MaterialLocalizations.of(context).modalBarrierDismissLabel,
    ),
  );
}

class _SheetRoute<T> extends PopupRoute<T> {
  _SheetRoute({
    required this.builder,
    required this.isDismissible,
    required this.scrollable,
    required this.barrierLabel,
  });

  final Widget Function(BuildContext context) builder;
  final bool isDismissible;
  final bool scrollable;

  @override
  final String barrierLabel;

  @override
  bool get barrierDismissible => isDismissible;

  @override
  Color get barrierColor => Colors.black.withValues(alpha: 0.32);

  @override
  Duration get transitionDuration => Motion.calm;

  @override
  Duration get reverseTransitionDuration => Motion.standard;

  @override
  Widget buildPage(
    BuildContext context,
    Animation<double> animation,
    Animation<double> secondaryAnimation,
  ) {
    return _SheetFrame(
      animation: animation,
      isDismissible: isDismissible,
      scrollable: scrollable,
      child: Builder(builder: builder),
    );
  }
}

class _SheetFrame extends StatefulWidget {
  const _SheetFrame({
    required this.animation,
    required this.child,
    required this.isDismissible,
    required this.scrollable,
  });

  final Animation<double> animation;
  final Widget child;
  final bool isDismissible;
  final bool scrollable;

  @override
  State<_SheetFrame> createState() => _SheetFrameState();
}

class _SheetFrameState extends State<_SheetFrame> {
  double _drag = 0;

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    final media = MediaQuery.of(context);
    final curve = CurvedAnimation(
      parent: widget.animation,
      curve: Motion.softSpring,
      reverseCurve: Motion.exit,
    );

    final sheet = Material(
      color: p.surface,
      borderRadius: const BorderRadius.vertical(top: Radius.circular(32)),
      clipBehavior: Clip.antiAlias,
      child: Padding(
        padding: EdgeInsets.only(bottom: media.viewInsets.bottom),
        child: ConstrainedBox(
          constraints: BoxConstraints(maxHeight: media.size.height * 0.9),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              GestureDetector(
                behavior: HitTestBehavior.opaque,
                onVerticalDragUpdate: widget.isDismissible
                    ? (d) => setState(
                        () => _drag = (_drag + d.delta.dy).clamp(0, 400),
                      )
                    : null,
                onVerticalDragEnd: widget.isDismissible
                    ? (d) {
                        if (_drag > 90 || (d.primaryVelocity ?? 0) > 700) {
                          Navigator.of(context).maybePop();
                        } else {
                          setState(() => _drag = 0);
                        }
                      }
                    : null,
                child: Padding(
                  padding: const EdgeInsets.only(top: 12, bottom: 8),
                  child: Center(
                    child: Container(
                      width: 40,
                      height: 5,
                      decoration: BoxDecoration(
                        color: p.line,
                        borderRadius: BorderRadius.circular(4),
                      ),
                    ),
                  ),
                ),
              ),
              Flexible(
                child: widget.scrollable
                    ? SingleChildScrollView(
                        physics: const BouncingScrollPhysics(),
                        padding: EdgeInsets.only(bottom: media.padding.bottom),
                        child: widget.child,
                      )
                    : Padding(
                        padding: EdgeInsets.only(bottom: media.padding.bottom),
                        child: widget.child,
                      ),
              ),
            ],
          ),
        ),
      ),
    );

    return Align(
      alignment: Alignment.bottomCenter,
      child: AnimatedBuilder(
        animation: curve,
        builder: (context, child) => FractionalTranslation(
          translation: Offset(0, 1 - curve.value),
          child: Transform.translate(offset: Offset(0, _drag), child: child),
        ),
        child: AnimatedSlide(
          offset: Offset.zero,
          duration: Motion.standard,
          child: sheet,
        ),
      ),
    );
  }
}

/// Title row used at the top of sheets.
class SheetTitle extends StatelessWidget {
  const SheetTitle(this.title, {super.key, this.subtitle});

  final String title;
  final String? subtitle;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(24, 6, 24, 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: context.text.headlineSmall),
          if (subtitle != null) ...[
            const SizedBox(height: 4),
            Text(
              subtitle!,
              style: context.text.bodyMedium?.copyWith(
                color: context.palette.inkSoft,
              ),
            ),
          ],
        ],
      ),
    );
  }
}
