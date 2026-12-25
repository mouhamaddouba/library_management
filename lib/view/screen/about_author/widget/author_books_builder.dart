import 'package:library_management/util/ui/material.dart';
import 'package:get/get.dart';
import 'package:library_management/view/screen/about_author/widget/author_book_item.dart';
import '../../../../control/author_books_controller.dart';
import '../../../../util/constants/const_controller_tags.dart';
import '../../../../util/motion/reveal.dart';
import '../../../../util/motion/skeleton.dart';
import '../../../../util/motion/smooth_switcher.dart';
import '../../../widget/general/loading_error_widget.dart';
import '../../../widget/general/no_data_widget.dart';

class AuthorBooksBuilder extends StatelessWidget {
  const AuthorBooksBuilder({super.key, required this.authorId});
  final String authorId;

  @override
  Widget build(BuildContext context) {
    return GetBuilder<AuthorBooksController>(
      init: AuthorBooksController(authorId),
      tag: '$kAuthorBooksControllerTag$authorId',
      builder: (controller) {
        Widget child;
        if (controller.loadingData) {
          child = Column(
            key: const ValueKey('loading'),
            children: List.generate(
              3,
              (_) => const Padding(
                padding: EdgeInsets.symmetric(horizontal: 24, vertical: 7),
                child: Skeleton(height: 120, radius: 22),
              ),
            ),
          );
        } else if (controller.hasError) {
          child = LoadingErrorWidget(onTap: controller.getAuthorBooks);
        } else if (controller.authorBooks.isEmpty) {
          child = const NoDataWidget();
        } else {
          child = Column(
            key: const ValueKey('content'),
            children: [
              for (var i = 0; i < controller.authorBooks.length; i++)
                Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 24,
                    vertical: 7,
                  ),
                  child: Reveal(
                    index: i,
                    child: AuthorBookItem(
                      book: controller.authorBooks[i],
                      heroTag: 'author-${controller.authorBooks[i].id}',
                    ),
                  ),
                ),
            ],
          );
        }
        return SmoothSwitcher(child: child);
      },
    );
  }
}
