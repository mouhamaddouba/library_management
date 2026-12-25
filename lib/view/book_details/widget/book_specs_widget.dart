import 'package:library_management/util/ui/material.dart';
import '../../../util/theme/app_palette.dart';

/// One fact about the book (rating, copies, year) in a small tile.
class BookSpecsWidget extends StatelessWidget {
  const BookSpecsWidget({
    super.key,
    required this.title,
    required this.body,
    this.icon,
  });

  final String title;
  final String body;
  final IconData? icon;

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 8),
      decoration: BoxDecoration(
        color: p.surface.withValues(alpha: 0.9),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: p.line),
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              if (icon != null) ...[
                Icon(icon, size: 16, color: p.accent),
                const SizedBox(width: 4),
              ],
              Text(body, style: context.text.titleMedium),
            ],
          ),
          const SizedBox(height: 2),
          Text(title, style: context.text.labelSmall),
        ],
      ),
    );
  }
}
