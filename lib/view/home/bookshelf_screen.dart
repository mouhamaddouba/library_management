import 'package:library_management/util/ui/material.dart';
import 'package:get/get.dart';
import 'package:easy_localization/easy_localization.dart' as locale;
import 'package:library_management/control/home_screens/bookshelf_controller.dart';
import 'package:library_management/util/constants/const_controller_tags.dart';
import 'package:library_management/view/book_details/book_details_screen.dart';
import '../../model/bookshelf_model.dart';
import '../../util/motion/motion.dart';
import '../../util/motion/page_transition.dart';
import '../../util/motion/pressable.dart';
import '../../util/motion/reveal.dart';
import '../../util/motion/skeleton.dart';
import '../../util/motion/smooth_switcher.dart';
import '../../util/theme/app_palette.dart';
import '../widget/general/book_image_widget.dart';
import '../widget/general/loading_error_widget.dart';
import '../widget/general/no_data_widget.dart';
import '../widget/general/segmented_switch.dart';

/// The reader's own books, standing on shelves three by three.
class BookshelfScreen extends StatefulWidget {
  const BookshelfScreen({super.key});

  @override
  State<BookshelfScreen> createState() => _BookshelfScreenState();
}

class _BookshelfScreenState extends State<BookshelfScreen> {
  int filter = 0;

  List<SingleBookshelf> _filtered(List<SingleBookshelf> all) =>
      switch (filter) {
        1 => all.where((b) => b.type == 'buy').toList(),
        2 => all.where((b) => b.type == 'borrow').toList(),
        _ => all,
      };

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    return GetBuilder<BookshelfController>(
      init: BookshelfController(),
      tag: kBookshelfControllerTag,
      builder: (controller) {
        final all = controller.bookshelfData?.data ?? [];
        final books = _filtered(all);
        Widget body;
        if (controller.loadingData && all.isEmpty) {
          body = const _ShelfSkeleton(key: ValueKey('loading'));
        } else if (controller.hasError && all.isEmpty) {
          body = LoadingErrorWidget(onTap: controller.getOwnedBooks);
        } else if (books.isEmpty) {
          body = NoDataWidget(
            key: ValueKey('empty$filter'),
            message: locale.tr('no_owned_books_yet'),
            icon: Icons.shelves,
          );
        } else {
          final rows = (books.length / 3).ceil();
          body = Column(
            key: ValueKey('shelf$filter'),
            children: [
              for (var row = 0; row < rows; row++)
                Reveal(
                  index: row,
                  child: _Shelf(books: books.skip(row * 3).take(3).toList()),
                ),
            ],
          );
        }

        return RefreshIndicator(
          color: p.primary,
          backgroundColor: p.surface,
          onRefresh: controller.getOwnedBooks,
          child: ListView(
            physics: const BouncingScrollPhysics(
              parent: AlwaysScrollableScrollPhysics(),
            ),
            padding: EdgeInsets.only(
              top: MediaQuery.paddingOf(context).top + 14,
              bottom: MediaQuery.paddingOf(context).bottom + 24,
            ),
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: Reveal(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        locale.tr('bookshelf'),
                        style: context.text.headlineMedium,
                      ),
                      const SizedBox(height: 2),
                      Text(
                        locale.tr(
                          'shelf_summary',
                          namedArgs: {'count': '${all.length}'},
                        ),
                        style: context.text.bodyMedium?.copyWith(
                          color: p.inkSoft,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(24, 18, 24, 8),
                child: SegmentedSwitch(
                  labels: [
                    locale.tr('filter_all'),
                    locale.tr('filter_bought'),
                    locale.tr('filter_borrowed'),
                  ],
                  selected: filter,
                  onChanged: (i) => setState(() => filter = i),
                ),
              ),
              SmoothSwitcher(child: body),
            ],
          ),
        );
      },
    );
  }
}

class _Shelf extends StatelessWidget {
  const _Shelf({required this.books});

  final List<SingleBookshelf> books;

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 22, 20, 0),
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                for (var i = 0; i < 3; i++)
                  Expanded(
                    child: i < books.length
                        ? Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 7),
                            child: _ShelfBook(item: books[i]),
                          )
                        : const SizedBox.shrink(),
                  ),
              ],
            ),
          ),
          // the shelf board
          Container(
            height: 14,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Color.lerp(p.surfaceAlt, p.accent, 0.18)!,
                  p.surfaceAlt,
                ],
              ),
              borderRadius: BorderRadius.circular(6),
              boxShadow: [
                BoxShadow(
                  color: p.shadow,
                  blurRadius: 16,
                  offset: const Offset(0, 10),
                  spreadRadius: -6,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _ShelfBook extends StatelessWidget {
  const _ShelfBook({required this.item});

  final SingleBookshelf item;

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    final book = item.book;
    final tag = 'shelf-${item.id}';
    return Pressable(
      onTap: () => AppNav.to(() => BookDetailsScreen(book: book, heroTag: tag)),
      child: Column(
        children: [
          Stack(
            clipBehavior: Clip.none,
            children: [
              Hero(
                tag: tag,
                child: BookImageWidget(
                  url: book.cover,
                  title: book.title,
                  author: book.author.name,
                  radius: 6,
                ),
              ),
              if (item.type == 'borrow')
                PositionedDirectional(
                  top: 6,
                  end: 6,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 7,
                      vertical: 3,
                    ),
                    decoration: BoxDecoration(
                      color: p.surface.withValues(alpha: 0.92),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Text(
                      locale.tr('borrowed'),
                      style: context.text.labelSmall?.copyWith(
                        color: p.primary,
                        fontSize: 9,
                      ),
                    ),
                  ),
                ),
              if (book.ebook)
                PositionedDirectional(
                  bottom: -8,
                  end: -6,
                  child: Obx(
                    () => AnimatedScale(
                      scale: book.readPercentage.value > 0 ? 1 : 0,
                      duration: Motion.calm,
                      curve: Motion.spring,
                      child: _ProgressRing(value: book.readPercentage.value),
                    ),
                  ),
                ),
            ],
          ),
          const SizedBox(height: 6),
        ],
      ),
    );
  }
}

class _ProgressRing extends StatelessWidget {
  const _ProgressRing({required this.value});

  final double value;

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    return Container(
      width: 34,
      height: 34,
      padding: const EdgeInsets.all(3),
      decoration: BoxDecoration(
        color: p.surface,
        shape: BoxShape.circle,
        boxShadow: p.softShadow,
      ),
      child: TweenAnimationBuilder<double>(
        tween: Tween(begin: 0, end: value),
        duration: Motion.slow,
        curve: Motion.ease,
        builder: (context, v, _) => Stack(
          alignment: Alignment.center,
          children: [
            CircularProgressIndicator(
              value: v,
              strokeWidth: 2.6,
              color: p.accent,
              backgroundColor: p.surfaceAlt,
            ),
            Text(
              '${(v * 100).round()}',
              style: context.text.labelSmall?.copyWith(fontSize: 9),
            ),
          ],
        ),
      ),
    );
  }
}

class _ShelfSkeleton extends StatelessWidget {
  const _ShelfSkeleton({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: List.generate(
        2,
        (_) => Padding(
          padding: const EdgeInsets.fromLTRB(30, 22, 30, 0),
          child: Row(
            children: List.generate(
              3,
              (_) => const Expanded(
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 7),
                  child: AspectRatio(
                    aspectRatio: 2 / 3,
                    child: Skeleton(radius: 6),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
