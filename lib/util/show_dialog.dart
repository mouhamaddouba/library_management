import 'dart:ui';
import 'package:library_management/util/ui/material.dart';
import 'package:get/get.dart';
import 'package:easy_localization/easy_localization.dart' as locale;
import '../view/widget/general/general_app_actions_button.dart';
import 'motion/motion.dart';
import 'theme/app_palette.dart';

/// General themed message dialog used in the app.
///
/// It settles in from slightly smaller with a fade, over a soft blur.
Future<T?> showAppDialog<T>(
  String message, {
  String? caption,
  bool canBePopped = true,
  Function? acceptFunction,
  Widget? optionalWidget,
  String? acceptMessage,
  IconData? icon,
  String? cancelMessage,
}) {
  return Get.generalDialog<T>(
    barrierDismissible: false,
    barrierColor: Colors.black.withValues(alpha: 0.28),
    transitionDuration: Motion.calm,
    pageBuilder: (context, _, _) => PopScope(
      canPop: canBePopped,
      child: _AppDialog(
        message: message,
        caption: caption,
        canBePopped: canBePopped,
        acceptFunction: acceptFunction,
        optionalWidget: optionalWidget,
        acceptMessage: acceptMessage,
        cancelMessage: cancelMessage,
        icon: icon,
      ),
    ),
    transitionBuilder: (context, animation, _, child) {
      final curve = CurvedAnimation(
        parent: animation,
        curve: Motion.spring,
        reverseCurve: Motion.exit,
      );
      return BackdropFilter(
        filter: ImageFilter.blur(
          sigmaX: 6 * animation.value,
          sigmaY: 6 * animation.value,
        ),
        child: FadeTransition(
          opacity: animation,
          child: ScaleTransition(
            scale: Tween(begin: 0.92, end: 1.0).animate(curve),
            child: child,
          ),
        ),
      );
    },
  );
}

class _AppDialog extends StatelessWidget {
  const _AppDialog({
    required this.message,
    required this.canBePopped,
    this.caption,
    this.acceptFunction,
    this.optionalWidget,
    this.acceptMessage,
    this.cancelMessage,
    this.icon,
  });

  final String message;
  final String? caption;
  final bool canBePopped;
  final Function? acceptFunction;
  final Widget? optionalWidget;
  final String? acceptMessage;
  final String? cancelMessage;
  final IconData? icon;

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(28),
        child: Material(
          color: p.surface,
          borderRadius: BorderRadius.circular(30),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 380),
            child: Padding(
              padding: const EdgeInsets.fromLTRB(24, 28, 24, 20),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    width: 60,
                    height: 60,
                    decoration: BoxDecoration(
                      color: p.accentSoft,
                      shape: BoxShape.circle,
                    ),
                    child: Icon(
                      icon ?? Icons.auto_stories_rounded,
                      color: p.accent,
                      size: 28,
                    ),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    message,
                    textAlign: TextAlign.center,
                    style: context.text.headlineSmall?.copyWith(fontSize: 21),
                  ),
                  if (caption != null) ...[
                    const SizedBox(height: 8),
                    Text(
                      caption!,
                      textAlign: TextAlign.center,
                      style: context.text.bodyMedium?.copyWith(
                        color: p.inkSoft,
                      ),
                    ),
                  ],
                  ?optionalWidget,
                  const SizedBox(height: 22),
                  GeneralAppActionsButton(
                    width: double.infinity,
                    onTap: () {
                      if (acceptFunction == null) {
                        if (canBePopped) Get.back();
                      } else {
                        acceptFunction!();
                      }
                    },
                    title: acceptMessage ?? locale.tr('ok'),
                  ),
                  if (cancelMessage != null) ...[
                    const SizedBox(height: 8),
                    TextButton(
                      onPressed: () => Get.back(),
                      child: Text(
                        cancelMessage!,
                        style: context.text.labelLarge?.copyWith(
                          color: p.inkSoft,
                        ),
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
