import 'package:library_management/util/ui/material.dart';
import 'package:easy_localization/easy_localization.dart' as locale;
import 'package:library_management/model/books_model.dart';
import '../../../../util/motion/page_transition.dart';
import '../../../../util/motion/pressable.dart';
import '../../../../util/theme/app_palette.dart';
import '../../../book_details/book_details_screen.dart';
import '../../../widget/general/book_image_widget.dart';
import '../../../widget/general/price_text.dart';
import '../../../widget/general/star_rating.dart';

/// Book row: cover, title, author, rating and the starting price.
class AuthorBookItem extends StatelessWidget {
  const AuthorBookItem({
    super.key,
    required this.book,
    this.heroTag,
    this.libraryID = '',
    this.trailing,
  });

  final SingleBook book;
  final String? heroTag;
  final String libraryID;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    final tag = heroTag ?? 'item-$libraryID-${book.id}';
    return Pressable(
      scale: 0.98,
      onTap: () => AppNav.to(
        () => BookDetailsScreen(book: book, libraryID: libraryID, heroTag: tag),
      ),
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: p.surface,
          borderRadius: BorderRadius.circular(22),
          boxShadow: p.isDark ? null : p.softShadow,
          border: p.isDark ? Border.all(color: p.line) : null,
        ),
        child: Row(
          children: [
            SizedBox(
              width: 64,
              child: Hero(
                tag: tag,
                child: BookImageWidget(
                  url: book.cover,
                  title: book.title,
                  radius: 8,
                  showText: false,
                ),
              ),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    book.title,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: context.text.titleMedium,
                  ),
                  const SizedBox(height: 2),
                  Text(
                    book.author.name,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: context.text.bodySmall,
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      StarRow(rating: book.rating, size: 14),
                      const SizedBox(width: 6),
                      Flexible(
                        child: Text(
                          book.rating == 0
                              ? '—'
                              : book.rating.toStringAsFixed(1),
                          maxLines: 1,
                          style: context.text.labelSmall,
                        ),
                      ),
                      if (book.ebook) ...[
                        const SizedBox(width: 8),
                        Tooltip(
                          message: locale.tr('ebook'),
                          child: Container(
                            padding: const EdgeInsets.all(4),
                            decoration: BoxDecoration(
                              color: p.primary.withValues(alpha: 0.12),
                              shape: BoxShape.circle,
                            ),
                            child: Icon(
                              Icons.tablet_android_rounded,
                              size: 12,
                              color: p.primary,
                            ),
                          ),
                        ),
                      ],
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(width: 10),
            trailing ??
                ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 96),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text(
                        locale.tr('from_price'),
                        style: context.text.labelSmall,
                      ),
                      Text(
                        formatPrice(book.priceForBorrow),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: context.text.labelLarge?.copyWith(
                          color: p.primary,
                        ),
                      ),
                    ],
                  ),
                ),
          ],
        ),
      ),
    );
  }
}
