import 'dart:math' as math;
import 'package:library_management/util/ui/material.dart';
import 'package:get/get.dart';
import 'package:library_management/control/all_books_controller.dart';
import 'package:library_management/view/book_details/book_details_screen.dart';
import '../../../../util/constants/const_controller_tags.dart';
import '../../../../util/motion/page_transition.dart';
import '../../../../util/motion/pressable.dart';
import '../../../../util/motion/skeleton.dart';
import '../../../../util/motion/smooth_switcher.dart';
import '../../../../util/theme/app_palette.dart';
import '../../../widget/general/book_image_widget.dart';
import '../../../widget/general/loading_error_widget.dart';
import '../../../widget/general/no_data_widget.dart';

/// Newest books as a carousel: the centred cover stands tall and the ones
/// beside it lean back and shrink a little as they slide away.
class RecentlyAddedList extends StatefulWidget {
  const RecentlyAddedList({super.key});

  @override
  State<RecentlyAddedList> createState() => _RecentlyAddedListState();
}

class _RecentlyAddedListState extends State<RecentlyAddedList> {
  final PageController _pages = PageController(
    viewportFraction: 0.46,
    initialPage: 1,
  );

  @override
  void dispose() {
    _pages.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    return SizedBox(
      height: 300,
      child: GetBuilder<AllBooksController>(
        init: AllBooksController(),
        tag: kAllBooksControllerTag,
        builder: (controller) {
          Widget child;
          if (controller.loadingData && controller.booksList.isEmpty) {
            child = Row(
              key: const ValueKey('loading'),
              mainAxisAlignment: MainAxisAlignment.center,
              children: const [
                Skeleton(width: 92, height: 140, radius: 12),
                SizedBox(width: 16),
                Skeleton(width: 140, height: 210, radius: 12),
                SizedBox(width: 16),
                Skeleton(width: 92, height: 140, radius: 12),
              ],
            );
          } else if (controller.hasError) {
            child = LoadingErrorWidget(onTap: controller.getAuthorBooks);
          } else if (controller.booksList.isEmpty) {
            child = const NoDataWidget();
          } else {
            final books = controller.booksList.reversed.take(8).toList();
            child = PageView.builder(
              key: const ValueKey('content'),
              controller: _pages,
              itemCount: books.length,
              physics: const BouncingScrollPhysics(),
              padEnds: true,
              itemBuilder: (context, index) {
                final book = books[index];
                return AnimatedBuilder(
                  animation: _pages,
                  builder: (context, child) {
                    double page = 1;
                    if (_pages.hasClients && _pages.position.haveDimensions) {
                      page = _pages.page ?? 1;
                    }
                    final distance = (page - index).clamp(-1.5, 1.5);
                    final focus = 1 - math.min(distance.abs(), 1.0);
                    return Transform(
                      alignment: Alignment.center,
                      transform: Matrix4.identity()
                        ..setEntry(3, 2, 0.0012)
                        ..rotateY(distance * 0.32)
                        ..scaleByDouble(
                          0.82 + 0.18 * focus,
                          0.82 + 0.18 * focus,
                          1,
                          1,
                        ),
                      child: Opacity(
                        opacity: 0.55 + 0.45 * focus,
                        child: child,
                      ),
                    );
                  },
                  child: Pressable(
                    onTap: () => AppNav.to(
                      () => BookDetailsScreen(
                        book: book,
                        heroTag: 'recent-${book.id}',
                      ),
                    ),
                    child: Column(
                      children: [
                        Expanded(
                          child: Padding(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 8,
                              vertical: 4,
                            ),
                            child: Hero(
                              tag: 'recent-${book.id}',
                              child: BookImageWidget(
                                url: book.cover,
                                title: book.title,
                                author: book.author.name,
                                elevated: true,
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(height: 10),
                        Text(
                          book.title,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          textAlign: TextAlign.center,
                          style: context.text.titleSmall,
                        ),
                        Text(
                          book.author.name,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: context.text.bodySmall?.copyWith(
                            color: p.inkSoft,
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            );
          }
          return SmoothSwitcher(child: child);
        },
      ),
    );
  }
}
