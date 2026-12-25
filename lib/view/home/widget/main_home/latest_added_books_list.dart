import 'package:library_management/util/ui/material.dart';
import 'package:get/get.dart';
import 'package:library_management/control/all_books_controller.dart';
import 'package:library_management/view/screen/about_author/widget/author_book_item.dart';
import '../../../../util/constants/const_controller_tags.dart';
import '../../../../util/motion/reveal.dart';
import '../../../../util/motion/skeleton.dart';
import '../../../widget/general/loading_error_widget.dart';
import '../../../widget/general/no_data_widget.dart';

/// Latest books as a sliver list of book rows.
class LatestAddedBooksList extends StatelessWidget {
  const LatestAddedBooksList({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<AllBooksController>(
      init: AllBooksController(),
      tag: kAllBooksControllerTag,
      builder: (controller) {
        if (controller.loadingData && controller.booksList.isEmpty) {
          return SliverList.list(
            children: List.generate(
              3,
              (_) => const Padding(
                padding: EdgeInsets.symmetric(horizontal: 24, vertical: 7),
                child: Skeleton(height: 120, radius: 22),
              ),
            ),
          );
        }
        if (controller.hasError) {
          return SliverToBoxAdapter(
            child: LoadingErrorWidget(onTap: controller.getAuthorBooks),
          );
        }
        if (controller.booksList.isEmpty) {
          return const SliverToBoxAdapter(child: NoDataWidget());
        }
        final books = controller.booksList.reversed.take(10).toList();
        return SliverList.builder(
          itemCount: books.length,
          itemBuilder: (context, index) => Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 7),
            child: Reveal(
              index: index,
              child: AuthorBookItem(
                book: books[index],
                heroTag: 'latest-${books[index].id}',
              ),
            ),
          ),
        );
      },
    );
  }
}
