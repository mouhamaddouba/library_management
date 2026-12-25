import 'dart:async';
import 'package:library_management/util/ui/material.dart';
import 'package:get/get.dart';
import 'motion/motion.dart';
import 'theme/app_palette.dart';

enum ToastTone { neutral, success, error }

OverlayEntry? _currentToast;
Timer? _toastTimer;

/// Small pill that floats up from the bottom, stays a moment and drifts
/// away. Replaces the platform toast so it matches the app on every device.
void showAppToast(
  String message, {
  ToastTone tone = ToastTone.neutral,
  IconData? icon,
  Duration duration = const Duration(milliseconds: 2600),
}) {
  final overlay = Get.key.currentState?.overlay;
  if (overlay == null) return;
  _toastTimer?.cancel();
  _currentToast?.remove();
  final key = GlobalKey<_ToastState>();
  final entry = OverlayEntry(
    builder: (context) =>
        _Toast(key: key, message: message, tone: tone, icon: icon),
  );
  _currentToast = entry;
  overlay.insert(entry);
  _toastTimer = Timer(duration, () async {
    await key.currentState?.dismiss();
    if (_currentToast == entry) {
      entry.remove();
      _currentToast = null;
    }
  });
}

class _Toast extends StatefulWidget {
  const _Toast({
    super.key,
    required this.message,
    required this.tone,
    this.icon,
  });

  final String message;
  final ToastTone tone;
  final IconData? icon;

  @override
  State<_Toast> createState() => _ToastState();
}

class _ToastState extends State<_Toast> with SingleTickerProviderStateMixin {
  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: Motion.calm,
    reverseDuration: Motion.standard,
  )..forward();

  Future<void> dismiss() async {
    if (mounted) await _controller.reverse();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    final color = switch (widget.tone) {
      ToastTone.success => p.primary,
      ToastTone.error => p.rose,
      ToastTone.neutral => p.ink,
    };
    final icon =
        widget.icon ??
        switch (widget.tone) {
          ToastTone.success => Icons.check_circle_rounded,
          ToastTone.error => Icons.error_outline_rounded,
          ToastTone.neutral => Icons.auto_stories_rounded,
        };
    final curve = CurvedAnimation(
      parent: _controller,
      curve: Motion.spring,
      reverseCurve: Motion.exit,
    );
    final bottom = MediaQuery.of(context).padding.bottom + 96;
    return Positioned(
      left: 24,
      right: 24,
      bottom: bottom,
      child: IgnorePointer(
        child: AnimatedBuilder(
          animation: curve,
          builder: (context, child) => Opacity(
            opacity: _controller.value,
            child: Transform.translate(
              offset: Offset(0, (1 - curve.value) * 24),
              child: Transform.scale(
                scale: 0.94 + 0.06 * curve.value,
                child: child,
              ),
            ),
          ),
          child: Center(
            child: Material(
              color: Colors.transparent,
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 18,
                  vertical: 13,
                ),
                decoration: BoxDecoration(
                  color: p.isDark ? p.surfaceAlt : p.ink,
                  borderRadius: BorderRadius.circular(40),
                  boxShadow: p.softShadow,
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      icon,
                      size: 18,
                      color: widget.tone == ToastTone.neutral
                          ? p.accent
                          : Color.lerp(color, Colors.white, 0.35),
                    ),
                    const SizedBox(width: 10),
                    Flexible(
                      child: Text(
                        widget.message,
                        style: context.text.labelLarge?.copyWith(
                          color: p.isDark ? p.ink : p.paper,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
