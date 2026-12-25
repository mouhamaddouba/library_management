import 'package:library_management/util/ui/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../../../util/motion/motion.dart';
import '../../../util/motion/pressable.dart';
import '../../../util/theme/app_palette.dart';
import 'glass.dart';

class FloatingNavItem {
  const FloatingNavItem({required this.label, this.svgAsset, this.icon});

  final String label;
  final String? svgAsset;
  final IconData? icon;
}

/// Floating frosted tab bar. A soft pill glides under the selected tab on
/// a spring and the label unfolds next to its icon.
class FloatingNavBar extends StatelessWidget {
  const FloatingNavBar({
    super.key,
    required this.items,
    required this.currentIndex,
    required this.onTap,
  });

  final List<FloatingNavItem> items;
  final int currentIndex;
  final ValueChanged<int> onTap;

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    final bottom = MediaQuery.of(context).padding.bottom;
    return Padding(
      padding: EdgeInsets.fromLTRB(20, 0, 20, bottom > 0 ? bottom : 16),
      child: DecoratedBox(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(34),
          boxShadow: p.softShadow,
        ),
        child: Glass(
          radius: 34,
          blur: 24,
          padding: const EdgeInsets.all(6),
          child: SizedBox(
            height: 56,
            child: Row(
              children: [
                for (var i = 0; i < items.length; i++)
                  _NavTab(
                    item: items[i],
                    selected: i == currentIndex,
                    onTap: () => onTap(i),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _NavTab extends StatelessWidget {
  const _NavTab({
    required this.item,
    required this.selected,
    required this.onTap,
  });

  final FloatingNavItem item;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    final color = selected ? p.onPrimary : p.inkSoft;
    final icon = item.svgAsset != null
        ? SvgPicture.asset(
            item.svgAsset!,
            width: 22,
            height: 22,
            colorFilter: ColorFilter.mode(color, BlendMode.srcIn),
          )
        : Icon(item.icon, size: 22, color: color);

    return AnimatedExpanded(
      flex: selected ? 5 : 3,
      child: Pressable(
        onTap: onTap,
        scale: 0.94,
        semanticLabel: item.label,
        child: AnimatedContainer(
          duration: Motion.calm,
          curve: Motion.spring,
          margin: const EdgeInsets.symmetric(horizontal: 2),
          decoration: BoxDecoration(
            color: selected ? p.primary : Colors.transparent,
            borderRadius: BorderRadius.circular(28),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              TweenAnimationBuilder<Color?>(
                tween: ColorTween(end: color),
                duration: Motion.standard,
                builder: (context, c, _) => icon,
              ),
              Flexible(
                child: ClipRect(
                  child: AnimatedSize(
                    duration: Motion.calm,
                    curve: Motion.ease,
                    child: selected
                        ? Padding(
                            padding: const EdgeInsetsDirectional.only(start: 8),
                            child: Text(
                              item.label,
                              maxLines: 1,
                              overflow: TextOverflow.fade,
                              softWrap: false,
                              style: context.text.labelLarge?.copyWith(
                                color: p.onPrimary,
                              ),
                            ),
                          )
                        : const SizedBox.shrink(),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Expanded whose flex animates smoothly.
class AnimatedExpanded extends StatelessWidget {
  const AnimatedExpanded({super.key, required this.flex, required this.child});

  final int flex;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return TweenAnimationBuilder<double>(
      tween: Tween(end: flex.toDouble()),
      duration: Motion.calm,
      curve: Motion.spring,
      builder: (context, value, child) =>
          Expanded(flex: (value * 100).round().clamp(1, 100000), child: child!),
      child: child,
    );
  }
}
