import 'package:library_management/util/ui/material.dart';
import 'package:easy_localization/easy_localization.dart' as locale;
import '../../../util/motion/reveal.dart';
import '../../../util/theme/app_palette.dart';

/// Empty state: a quiet illustration and a line of text.
class NoDataWidget extends StatelessWidget {
  const NoDataWidget({
    super.key,
    this.message,
    this.icon = Icons.auto_stories_outlined,
    this.action,
  });

  final String? message;
  final IconData icon;
  final Widget? action;

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    return Center(
      child: Reveal(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 32),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 92,
                height: 92,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: p.accentSoft,
                ),
                child: Icon(icon, size: 40, color: p.accent),
              ),
              const SizedBox(height: 18),
              Text(
                message ?? locale.tr('nothing_here_yet'),
                textAlign: TextAlign.center,
                style: context.text.bodyLarge?.copyWith(color: p.inkSoft),
              ),
              if (action != null) ...[const SizedBox(height: 18), action!],
            ],
          ),
        ),
      ),
    );
  }
}
