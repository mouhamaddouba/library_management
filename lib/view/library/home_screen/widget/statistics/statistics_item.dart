import 'package:easy_localization/easy_localization.dart' as locale;
import 'package:library_management/util/ui/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import '../../../../../util/constants/const_locales.dart';
import '../../../../../util/motion/count_up.dart';
import '../../../../../util/motion/reveal.dart';
import '../../../../../util/theme/app_palette.dart';

/// Currency unit shown next to prices on the librarian side.
String librarianCurrencyUnit() =>
    Get.locale?.languageCode == kArabicLocale.languageCode ? 'ل.س' : 'SP';

/// `12500` -> `12,500`.
String formatLibrarianNumber(num value) =>
    locale.NumberFormat.decimalPattern('en').format(value.round());

/// `12500` -> `12,500 SP` (or `ل.س` in Arabic).
String formatLibrarianMoney(num value) =>
    '${formatLibrarianNumber(value)} ${librarianCurrencyUnit()}';

/// Locale code used for dates on the librarian side.
String librarianDateLocale() => Get.locale?.languageCode ?? 'en';

/// Formats [date] with [pattern] in the app language, falling back to
/// English if the date symbols of that language are not loaded.
String formatLibrarianDate(String pattern, DateTime date) {
  try {
    return locale.DateFormat(pattern, librarianDateLocale()).format(date);
  } catch (_) {
    return locale.DateFormat(pattern, 'en_US').format(date);
  }
}

/// Paper card used by every librarian screen: soft shadow in light mode,
/// hairline edge at night.
class LibrarianCard extends StatelessWidget {
  const LibrarianCard({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(18),
    this.radius = 24,
    this.color,
  });

  final Widget child;
  final EdgeInsetsGeometry padding;
  final double radius;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    return Container(
      padding: padding,
      decoration: BoxDecoration(
        color: color ?? p.surface,
        borderRadius: BorderRadius.circular(radius),
        boxShadow: p.isDark ? null : p.softShadow,
        border: p.isDark ? Border.all(color: p.line) : null,
      ),
      child: child,
    );
  }
}

/// Small chip that tells a purchase from a borrowing.
class RequestTypeChip extends StatelessWidget {
  const RequestTypeChip({super.key, required this.type, this.dense = false});

  /// 'buy' or 'borrow'
  final String type;
  final bool dense;

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    final isBuy = type == 'buy';
    final color = isBuy ? p.primary : p.accent;
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: dense ? 8 : 10,
        vertical: dense ? 3 : 5,
      ),
      decoration: BoxDecoration(
        color: isBuy ? p.primarySoft : p.accentSoft,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            isBuy ? Icons.shopping_bag_rounded : Icons.schedule_rounded,
            size: dense ? 11 : 13,
            color: color,
          ),
          const SizedBox(width: 4),
          Flexible(
            child: Text(
              locale.tr(isBuy ? 'request_type_buy' : 'request_type_borrow'),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: context.text.labelSmall?.copyWith(
                color: p.isDark ? color : Color.lerp(color, p.ink, 0.25),
                fontSize: dense ? 10 : 11,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// One stat tile of the librarian dashboard: an icon in a soft tinted
/// circle, a number that counts up and a quiet caption.
class StatisticsItem extends StatelessWidget {
  const StatisticsItem({
    super.key,
    required this.title,
    required this.value,
    this.icon,
    this.svgIcon,
    this.tint,
    this.index = 0,
    this.caption,
  });

  final String title;
  final num value;
  final IconData? icon;

  /// full asset path of an svg icon, used instead of [icon] when given
  final String? svgIcon;
  final Color? tint;
  final int index;
  final String? caption;

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    final color = tint ?? p.primary;
    return Reveal(
      index: index,
      child: LibrarianCard(
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: color.withValues(alpha: p.isDark ? 0.18 : 0.12),
              ),
              alignment: Alignment.center,
              child: svgIcon != null
                  ? SvgPicture.asset(
                      svgIcon!,
                      width: 18,
                      height: 18,
                      colorFilter: ColorFilter.mode(color, BlendMode.srcIn),
                    )
                  : Icon(
                      icon ?? Icons.auto_stories_rounded,
                      size: 20,
                      color: color,
                    ),
            ),
            const Spacer(),
            CountUp(
              value: value,
              format: formatLibrarianNumber,
              style: context.text.headlineMedium?.copyWith(height: 1.1),
            ),
            const SizedBox(height: 2),
            Text(
              title,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: context.text.labelMedium,
            ),
            if (caption != null)
              Text(
                caption!,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: context.text.bodySmall?.copyWith(
                  color: p.inkFaint,
                  fontSize: 11,
                ),
              ),
          ],
        ),
      ),
    );
  }
}
