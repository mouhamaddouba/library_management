import 'package:library_management/util/ui/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:library_management/util/constants/const_assets.dart';
import '../../../../util/motion/pressable.dart';
import '../../../../util/theme/app_palette.dart';

/// Row of the profile menu: tinted icon, title and a chevron.
class ProfileItem extends StatelessWidget {
  const ProfileItem({
    super.key,
    required this.title,
    required this.onTap,
    this.svgIcon,
    this.icon,
    this.subtitle,
    this.danger = false,
    this.trailing,
  });

  final String title;
  final String? subtitle;
  final String? svgIcon;
  final IconData? icon;
  final VoidCallback? onTap;
  final bool danger;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    final tint = danger ? p.rose : p.primary;
    return Pressable(
      onTap: onTap,
      scale: 0.98,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        child: Row(
          children: [
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: danger ? p.roseSoft : p.primarySoft,
                borderRadius: BorderRadius.circular(14),
              ),
              alignment: Alignment.center,
              child: svgIcon != null
                  ? SvgPicture.asset(
                      kSVGIconsPath + svgIcon!,
                      width: 20,
                      height: 20,
                      colorFilter: ColorFilter.mode(tint, BlendMode.srcIn),
                    )
                  : Icon(icon, size: 20, color: tint),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: context.text.titleSmall?.copyWith(
                      color: danger ? p.rose : p.ink,
                    ),
                  ),
                  if (subtitle != null)
                    Text(subtitle!, style: context.text.bodySmall),
                ],
              ),
            ),
            trailing ??
                (danger
                    ? const SizedBox.shrink()
                    : Icon(
                        Icons.chevron_right_rounded,
                        color: p.inkFaint,
                        textDirection: Directionality.of(context),
                      )),
          ],
        ),
      ),
    );
  }
}

/// Rounded card that groups menu rows with fine dividers.
class ProfileGroup extends StatelessWidget {
  const ProfileGroup({super.key, required this.children});

  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    return Container(
      decoration: BoxDecoration(
        color: p.surface,
        borderRadius: BorderRadius.circular(24),
        boxShadow: p.isDark ? null : p.softShadow,
        border: p.isDark ? Border.all(color: p.line) : null,
      ),
      child: Column(
        children: [
          for (var i = 0; i < children.length; i++) ...[
            if (i > 0)
              Divider(indent: 70, endIndent: 16, color: p.line, height: 1),
            children[i],
          ],
        ],
      ),
    );
  }
}
