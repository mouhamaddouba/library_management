import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:library_management/control/author_books_controller.dart';
import 'package:library_management/util/constants/const_controller_tags.dart';
import 'package:library_management/view/screen/about_author/widget/author_book_item.dart';
import 'package:library_management/view/widget/general/app_loading_indicator.dart';
import 'package:library_management/view/widget/general/loading_error_widget.dart';

class AuthorBooksBuilder extends StatelessWidget {
  const AuthorBooksBuilder({Key? key, required this.authorId})
      : super(key: key);
  final String authorId;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 10),
      child: GetBuilder<AuthorBooksController>(
          init: AuthorBooksController(authorId),
          tag: kAuthorBooksControllerTag,
          builder: (controller) {
            if (controller.loadingData) {
              return const AppLoadingIndicator();
            }

            if (controller.hasError) {
              return LoadingErrorWidget(onTap: controller.getAuthorBooks);
            }

            return ListView.builder(
              primary: false,
              shrinkWrap: true,
              itemCount: controller.authorBooks.length,
              itemBuilder: (context, index) {
                return Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: 20.w,
                    vertical: 8.h,
                  ),
                  child: AuthorBookItem(
                    book: controller.authorBooks[index],
                  ),
                );
              },
            );
          }),
    );
  }
}
