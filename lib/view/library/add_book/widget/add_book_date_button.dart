import 'package:library_management/util/ui/material.dart';
import 'package:easy_localization/easy_localization.dart' as locale;
import 'package:get/get.dart';
import 'package:library_management/control/librarian/add_book_controller.dart';
import 'package:library_management/util/constants/const_controller_tags.dart';
import '../../../../util/motion/motion.dart';
import '../../../../util/motion/pressable.dart';
import '../../../../util/motion/smooth_switcher.dart';
import '../../../../util/theme/app_palette.dart';
import '../../home_screen/widget/statistics/statistics_item.dart';

/// Picker row for the release date. Shows the chosen date in words.
class AddBookDateButton extends StatelessWidget {
  const AddBookDateButton({super.key});

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    return GetBuilder<AddBookController>(
      init: AddBookController(),
      tag: kAddBookControllerTag,
      builder: (controller) {
        final date = controller.publishDate;
        return AddBookPickerTile(
          icon: Icons.event_rounded,
          label: locale.tr('book_release_date'),
          value: date == null ? null : formatLibrarianDate('d MMMM y', date),
          onTap: controller.pickPublishDate,
          trailing: Icon(
            Icons.calendar_month_rounded,
            size: 20,
            color: date == null ? p.inkFaint : p.primary,
          ),
        );
      },
    );
  }
}

/// Row in the add book form that opens a picker: an icon, a small label,
/// the chosen value (or a hint) and a trailing glyph.
class AddBookPickerTile extends StatelessWidget {
  const AddBookPickerTile({
    super.key,
    required this.icon,
    required this.label,
    required this.onTap,
    this.value,
    this.leading,
    this.trailing,
  });

  final IconData icon;
  final String label;
  final String? value;
  final VoidCallback onTap;
  final Widget? leading;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    final chosen = value != null;
    return Pressable(
      onTap: onTap,
      scale: 0.98,
      child: AnimatedContainer(
        duration: Motion.standard,
        curve: Motion.ease,
        constraints: const BoxConstraints(minHeight: 60),
        padding: const EdgeInsetsDirectional.fromSTEB(14, 10, 16, 10),
        decoration: BoxDecoration(
          color: p.paper,
          borderRadius: BorderRadius.circular(18),
          border: Border.all(
            color: chosen ? p.primary.withValues(alpha: 0.35) : p.line,
          ),
        ),
        child: Row(
          children: [
            SizedBox(
              width: 30,
              child: AnimatedSwitcher(
                duration: Motion.standard,
                child:
                    leading ??
                    Icon(
                      icon,
                      key: ValueKey(chosen),
                      size: 20,
                      color: chosen ? p.primary : p.inkFaint,
                    ),
              ),
            ),
            const SizedBox(width: 8),
            Expanded(
              child: SmoothSwitcher(
                alignment: AlignmentDirectional.centerStart.resolve(
                  Directionality.of(context),
                ),
                shift: 6,
                child: chosen
                    ? Column(
                        key: ValueKey(value),
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            label,
                            style: context.text.labelSmall?.copyWith(
                              color: p.primary,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            value!,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: context.text.bodyLarge?.copyWith(
                              height: 1.3,
                            ),
                          ),
                        ],
                      )
                    : Align(
                        key: const ValueKey('hint'),
                        alignment: AlignmentDirectional.centerStart,
                        child: Text(
                          label,
                          style: context.text.bodyMedium?.copyWith(
                            color: p.inkSoft,
                          ),
                        ),
                      ),
              ),
            ),
            const SizedBox(width: 8),
            trailing ??
                Icon(Icons.keyboard_arrow_down_rounded, color: p.inkFaint),
          ],
        ),
      ),
    );
  }
}
