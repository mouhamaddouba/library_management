import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:library_management/control/librarian/library_books_controller.dart';
import 'package:library_management/util/constants/const_controller_tags.dart';
import 'package:library_management/view/screen/about_author/widget/author_book_item.dart';
import 'package:library_management/view/widget/general/app_loading_indicator.dart';
import 'package:library_management/view/widget/general/loading_error_widget.dart';
import 'package:library_management/view/widget/general/no_data_widget.dart';

class LibrarianBooksList extends StatelessWidget {
  const LibrarianBooksList({
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GetBuilder<LibraryBooksController>(
      init: LibraryBooksController(),
      tag: kLibrarianBooksControllerTag,
      builder: (controller) {
        if (controller.loadingData) {
          return const AppLoadingIndicator();
        }

        if (controller.hasError) {
          return LoadingErrorWidget(onTap: controller.getLibrarianBooks);
        }

        if (controller.library!.books.isEmpty) {
          return const NoDataWidget();
        }

        return ListView.builder(
          primary: false,
          shrinkWrap: true,
          itemCount: controller.library!.books.length > 10
              ? 10
              : controller.library!.books.length,
          itemBuilder: (context, index) {
            int currentIndex = controller.library!.books.length - 1 - index;
            return Padding(
              padding: EdgeInsets.symmetric(
                horizontal: 20.w,
                vertical: 8.h,
              ),
              child: AuthorBookItem(
                book: controller.library!.books[currentIndex],
              ),
            );
          },
        );
      },
    );
  }
}
