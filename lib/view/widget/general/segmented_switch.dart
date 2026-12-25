import 'package:library_management/util/ui/material.dart';
import '../../../util/motion/motion.dart';
import '../../../util/motion/pressable.dart';
import '../../../util/theme/app_palette.dart';

/// Segmented control with a pill that glides between options on a spring.
class SegmentedSwitch extends StatelessWidget {
  const SegmentedSwitch({
    super.key,
    required this.labels,
    required this.selected,
    required this.onChanged,
    this.height = 48,
  });

  final List<String> labels;
  final int selected;
  final ValueChanged<int> onChanged;
  final double height;

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    final rtl = Directionality.of(context) == TextDirection.rtl;
    return Container(
      height: height,
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: p.surfaceAlt,
        borderRadius: BorderRadius.circular(height / 2),
      ),
      child: LayoutBuilder(
        builder: (context, constraints) {
          final itemWidth = constraints.maxWidth / labels.length;
          final position = rtl ? labels.length - 1 - selected : selected;
          return Stack(
            children: [
              AnimatedPositioned(
                duration: Motion.calm,
                curve: Motion.spring,
                left: itemWidth * position,
                top: 0,
                bottom: 0,
                width: itemWidth,
                child: Container(
                  decoration: BoxDecoration(
                    color: p.surface,
                    borderRadius: BorderRadius.circular(height / 2),
                    boxShadow: p.softShadow,
                  ),
                ),
              ),
              Row(
                children: [
                  for (var i = 0; i < labels.length; i++)
                    Expanded(
                      child: Pressable(
                        scale: 0.97,
                        onTap: () => onChanged(i),
                        child: Center(
                          child: AnimatedDefaultTextStyle(
                            duration: Motion.standard,
                            style: context.text.labelLarge!.copyWith(
                              color: i == selected ? p.ink : p.inkSoft,
                            ),
                            child: Text(labels[i]),
                          ),
                        ),
                      ),
                    ),
                ],
              ),
            ],
          );
        },
      ),
    );
  }
}
