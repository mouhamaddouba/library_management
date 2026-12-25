import 'package:library_management/util/ui/material.dart';
import 'package:library_management/model/books_model.dart';
import 'package:library_management/view/book_details/book_details_screen.dart';
import '../../../../util/motion/page_transition.dart';
import '../../../../util/motion/pressable.dart';
import '../../../../util/theme/app_palette.dart';
import '../../../widget/general/book_image_widget.dart';
import '../../../widget/general/price_text.dart';

class LibraryBooksList extends StatelessWidget {
  const LibraryBooksList({
    super.key,
    required this.libraryBooks,
    required this.libraryID,
  });
  final List<SingleBook> libraryBooks;
  final String libraryID;

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    return SizedBox(
      height: 196,
      child: ListView.separated(
        itemCount: libraryBooks.length,
        scrollDirection: Axis.horizontal,
        physics: const BouncingScrollPhysics(),
        padding: const EdgeInsets.symmetric(horizontal: 18),
        separatorBuilder: (_, _) => const SizedBox(width: 12),
        itemBuilder: (context, index) {
          final book = libraryBooks[index];
          final tag = libraryID + book.id;
          return Pressable(
            onTap: () => AppNav.to(
              () => BookDetailsScreen(
                book: book,
                libraryID: libraryID,
                heroTag: tag,
              ),
            ),
            child: SizedBox(
              width: 100,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Hero(
                    tag: tag,
                    child: BookImageWidget(
                      url: book.cover,
                      title: book.title,
                      radius: 8,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    formatPrice(book.price),
                    style: context.text.labelMedium?.copyWith(color: p.primary),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
