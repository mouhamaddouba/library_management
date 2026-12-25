import 'package:library_management/util/ui/material.dart';
import 'package:get/get.dart';
import '../../../util/motion/pressable.dart';
import '../../../util/theme/app_palette.dart';
import 'glass.dart';

/// Round, frosted back button. The arrow follows the reading direction.
class GeneralBackButton extends StatelessWidget {
  const GeneralBackButton({super.key, this.onTap, this.onImage = false});

  final VoidCallback? onTap;

  /// lighter glass for use over covers and photos
  final bool onImage;

  @override
  Widget build(BuildContext context) {
    return Pressable(
      onTap: onTap ?? () => Get.back(),
      semanticLabel: MaterialLocalizations.of(context).backButtonTooltip,
      child: Glass(
        radius: 22,
        tint: onImage ? Colors.black.withValues(alpha: 0.18) : null,
        child: SizedBox(
          width: 44,
          height: 44,
          child: Icon(
            Icons.arrow_back_ios_new_rounded,
            size: 18,
            color: onImage ? Colors.white : context.palette.ink,
            textDirection: Directionality.of(context),
          ),
        ),
      ),
    );
  }
}

/// Round frosted icon button that matches [GeneralBackButton].
class GlassIconButton extends StatelessWidget {
  const GlassIconButton({
    super.key,
    required this.icon,
    required this.onTap,
    this.onImage = false,
    this.tooltip,
  });

  final IconData icon;
  final VoidCallback? onTap;
  final bool onImage;
  final String? tooltip;

  @override
  Widget build(BuildContext context) {
    return Pressable(
      onTap: onTap,
      semanticLabel: tooltip,
      child: Glass(
        radius: 22,
        tint: onImage ? Colors.black.withValues(alpha: 0.18) : null,
        child: SizedBox(
          width: 44,
          height: 44,
          child: Icon(
            icon,
            size: 20,
            color: onImage ? Colors.white : context.palette.ink,
          ),
        ),
      ),
    );
  }
}
