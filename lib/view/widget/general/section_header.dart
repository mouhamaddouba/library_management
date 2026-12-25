import 'package:library_management/util/ui/material.dart';
import 'package:easy_localization/easy_localization.dart' as locale;
import '../../../util/motion/pressable.dart';
import '../../../util/theme/app_palette.dart';

/// Section title with an optional "see all" action.
class SectionHeader extends StatelessWidget {
  const SectionHeader({
    super.key,
    required this.title,
    this.onSeeAll,
    this.trailing,
    this.padding = const EdgeInsetsDirectional.fromSTEB(24, 28, 16, 12),
  });

  final String title;
  final VoidCallback? onSeeAll;
  final Widget? trailing;
  final EdgeInsetsGeometry padding;

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    return Padding(
      padding: padding,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Expanded(child: Text(title, style: context.text.headlineSmall)),
          ?trailing,
          if (onSeeAll != null)
            Pressable(
              onTap: onSeeAll,
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
                child: Row(
                  children: [
                    Text(
                      locale.tr('see_all'),
                      style: context.text.labelLarge?.copyWith(
                        color: p.primary,
                      ),
                    ),
                    const SizedBox(width: 2),
                    Icon(
                      Icons.chevron_right_rounded,
                      size: 18,
                      color: p.primary,
                      textDirection: Directionality.of(context),
                    ),
                  ],
                ),
              ),
            ),
        ],
      ),
    );
  }
}
