import 'package:library_management/util/ui/material.dart';
import 'package:easy_localization/easy_localization.dart' as locale;
import '../../../util/motion/motion.dart';
import '../../../util/motion/pressable.dart';
import '../../../util/theme/app_palette.dart';

/// Accept (filled, green) or decline (quiet outline, rose) button of a
/// purchase or borrowing request.
class BookRequestRespondButton extends StatelessWidget {
  const BookRequestRespondButton({
    super.key,
    required this.isAccept,
    this.onTap,
  });

  final bool isAccept;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    final foreground = isAccept ? p.onPrimary : p.rose;
    return Pressable(
      onTap: onTap,
      scale: 0.95,
      child: AnimatedContainer(
        duration: Motion.standard,
        curve: Motion.ease,
        height: 46,
        decoration: BoxDecoration(
          color: isAccept ? p.primary : p.roseSoft.withValues(alpha: 0.55),
          borderRadius: BorderRadius.circular(23),
          border: isAccept
              ? null
              : Border.all(color: p.rose.withValues(alpha: 0.22)),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              isAccept ? Icons.check_rounded : Icons.close_rounded,
              size: 18,
              color: foreground,
            ),
            const SizedBox(width: 8),
            Flexible(
              child: Text(
                locale.tr(isAccept ? 'accept' : 'decline'),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: context.text.labelLarge?.copyWith(color: foreground),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
