import 'package:flutter/material.dart';
import 'package:easy_localization/easy_localization.dart' as locale;
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../../../control/all_books_controller.dart';
import '../../../util/constants/const_controller_tags.dart';
import '../../screen/about_author/widget/author_book_item.dart';
import '../../widget/general/app_loading_indicator.dart';
import '../../widget/general/loading_error_widget.dart';
import '../../widget/general/no_data_widget.dart';
import 'book_request_respond_button.dart';

class LibrarianCheckListScreen extends StatelessWidget {
  const LibrarianCheckListScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 20.w),
          child: Column(
            children: [
              Row(
                children: [
                  Text(
                    locale.tr('checklist'),
                    style: Theme.of(context).textTheme.headline4,
                  ),
                ],
              ),
              GetBuilder<AllBooksController>(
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
                      int currentIndex =
                          controller.booksList.length - 1 - index;
                      return Padding(
                        padding: EdgeInsets.symmetric(vertical: 12.h),
                        child: Column(
                          children: [
                            AuthorBookItem(
                                book: controller.booksList[currentIndex]),
                            const SizedBox(
                              height: 5,
                            ),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: const [
                                BookRequestRespondButton(isAccept: true),
                                BookRequestRespondButton(isAccept: false),
                              ],
                            )
                          ],
                        ),
                      );
                    },
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
