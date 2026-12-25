import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:library_management/control/all_books_controller.dart';
import 'package:library_management/util/constants/const_controller_tags.dart';
import 'package:library_management/view/screen/about_author/widget/author_book_item.dart';
import 'package:library_management/view/widget/general/app_loading_indicator.dart';
import 'package:library_management/view/widget/general/loading_error_widget.dart';
import 'package:library_management/view/widget/general/no_data_widget.dart';

class LatestAddedBooksList extends StatelessWidget {
  const LatestAddedBooksList({
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GetBuilder<AllBooksController>(
      init: AllBooksController(),
      tag: kAllBooksControllerTag,
      builder: (controller) {
        if (controller.loadingData) {
          return const AppLoadingIndicator();
        }

        if (controller.hasError) {
          return LoadingErrorWidget(onTap: controller.getAuthorBooks);
        }

        if (controller.booksList.isEmpty) {
          return const NoDataWidget();
        }
        return ListView.builder(
          primary: false,
          shrinkWrap: true,
          itemCount: controller.booksList.length > 10
              ? 10
              : controller.booksList.length,
          itemBuilder: (context, index) {
            int currentIndex = controller.booksList.length - 1 - index;
            return Padding(
              padding: EdgeInsets.symmetric(
                horizontal: 20.w,
                vertical: 8.h,
              ),
              child: AuthorBookItem(book: controller.booksList[currentIndex]),
            );
          },
        );
      },
    );
  }
}
