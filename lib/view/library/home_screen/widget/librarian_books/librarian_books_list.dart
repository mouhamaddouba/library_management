import 'package:library_management/util/ui/material.dart';
import 'package:easy_localization/easy_localization.dart' as locale;
import 'package:get/get.dart';
import 'package:library_management/control/librarian/library_books_controller.dart';
import 'package:library_management/model/books_model.dart';
import 'package:library_management/util/constants/const_controller_tags.dart';
import 'package:library_management/view/book_details/book_details_screen.dart';
import 'package:library_management/view/widget/general/loading_error_widget.dart';
import 'package:library_management/view/widget/general/no_data_widget.dart';
import '../../../../../util/motion/page_transition.dart';
import '../../../../../util/motion/pressable.dart';
import '../../../../../util/motion/reveal.dart';
import '../../../../../util/motion/skeleton.dart';
import '../../../../../util/motion/smooth_switcher.dart';
import '../../../../../util/theme/app_palette.dart';
import '../../../../widget/general/book_image_widget.dart';

const _gridDelegate = SliverGridDelegateWithFixedCrossAxisCount(
  crossAxisCount: 3,
  mainAxisSpacing: 22,
  crossAxisSpacing: 14,
  childAspectRatio: 0.45,
);

/// Grid of the library's books, newest first, three covers per row.
class LibrarianBooksList extends StatelessWidget {
  const LibrarianBooksList({super.key, this.query = ''});

  /// filters the books by title or author
  final String query;

  @override
  Widget build(BuildContext context) {
    return GetBuilder<LibraryBooksController>(
      init: LibraryBooksController(),
      tag: kLibrarianBooksControllerTag,
      builder: (controller) {
        final Widget child;
        if (controller.loadingData && controller.library == null) {
          child = const _BooksSkeleton(key: ValueKey('loading'));
        } else if (controller.hasError && controller.library == null) {
          child = Padding(
            key: const ValueKey('error'),
            padding: const EdgeInsets.only(top: 40),
            child: LoadingErrorWidget(onTap: controller.getLibrarianBooks),
          );
        } else {
          final all =
              controller.library?.books.reversed.toList() ??
              const <SingleBook>[];
          final q = query.toLowerCase();
          final books = q.isEmpty
              ? all
              : all
                    .where(
                      (b) =>
                          b.title.toLowerCase().contains(q) ||
                          b.author.name.toLowerCase().contains(q),
                    )
                    .toList();
          if (all.isEmpty) {
            child = NoDataWidget(
              key: const ValueKey('empty'),
              message: locale.tr('library_no_books'),
            );
          } else if (books.isEmpty) {
            child = NoDataWidget(
              key: ValueKey('no-match-$q'),
              icon: Icons.search_off_rounded,
              message: locale.tr('no_search_results'),
            );
          } else {
            child = GridView.builder(
              key: ValueKey('grid-$q-${books.length}'),
              shrinkWrap: true,
              primary: false,
              padding: const EdgeInsets.symmetric(horizontal: 24),
              gridDelegate: _gridDelegate,
              itemCount: books.length,
              itemBuilder: (context, index) => Reveal(
                index: index,
                maxStaggered: 12,
                child: _ShelfBook(
                  book: books[index],
                  libraryId: controller.library?.id ?? '',
                ),
              ),
            );
          }
        }
        return SmoothSwitcher(child: child);
      },
    );
  }
}

class _ShelfBook extends StatelessWidget {
  const _ShelfBook({required this.book, required this.libraryId});

  final SingleBook book;
  final String libraryId;

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    return Pressable(
      onTap: () =>
          AppNav.to(() => BookDetailsScreen(book: book, libraryID: libraryId)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          BookImageWidget(
            url: book.cover,
            title: book.title,
            author: book.author.name,
            radius: 12,
            elevated: !p.isDark,
          ),
          const SizedBox(height: 10),
          Text(
            book.title,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: context.text.titleSmall?.copyWith(fontSize: 13, height: 1.3),
          ),
          const SizedBox(height: 2),
          Row(
            children: [
              Icon(Icons.layers_rounded, size: 12, color: p.inkFaint),
              const SizedBox(width: 4),
              Expanded(
                child: Text(
                  locale.tr(
                    'copies_count',
                    namedArgs: {'count': '${book.copies}'},
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: context.text.bodySmall?.copyWith(fontSize: 11),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _BooksSkeleton extends StatelessWidget {
  const _BooksSkeleton({super.key});

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      shrinkWrap: true,
      primary: false,
      padding: const EdgeInsets.symmetric(horizontal: 24),
      gridDelegate: _gridDelegate,
      itemCount: 9,
      itemBuilder: (context, index) => const Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AspectRatio(aspectRatio: 2 / 3, child: Skeleton(radius: 12)),
          SizedBox(height: 10),
          Skeleton(height: 12, radius: 6),
          SizedBox(height: 6),
          Skeleton(width: 48, height: 10, radius: 5),
        ],
      ),
    );
  }
}
