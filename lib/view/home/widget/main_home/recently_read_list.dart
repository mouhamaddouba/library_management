import 'package:flutter/material.dart';
import 'package:easy_localization/easy_localization.dart' as locale;
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:library_management/view/book_details/book_details_screen.dart';
import '../../../../control/all_books_controller.dart';
import '../../../../util/constants/const_colors.dart';
import 'package:get/get.dart';
import '../../../../util/constants/const_controller_tags.dart';
import '../../../widget/general/app_loading_indicator.dart';
import '../../../widget/general/book_image_widget.dart';
import '../../../widget/general/loading_error_widget.dart';
import '../../../widget/general/no_data_widget.dart';

class RecentlyAddedList extends StatelessWidget {
  const RecentlyAddedList({
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 10.h),
          child: Text(
            locale.tr('recently_added'),
            style: Theme.of(context).textTheme.headline5,
          ),
        ),
        SizedBox(
          height: 200,
          child: GetBuilder<AllBooksController>(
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
                physics: const BouncingScrollPhysics(),
                scrollDirection: Axis.horizontal,
                primary: false,
                shrinkWrap: true,
                itemCount: controller.booksList.length > 4
                    ? 4
                    : controller.booksList.length,
                itemBuilder: (context, index) {
                  int currentIndex = controller.booksList.length - 1 - index;
                  return Padding(
                    padding:
                        EdgeInsets.only(right: 8.w, left: 8.w, bottom: 40.h),
                    child: Container(
                      decoration: BoxDecoration(
                        boxShadow: const [
                          BoxShadow(
                            color: kShadowColor,
                            blurRadius: 15,
                            offset: Offset(10, 20),
                          ),
                        ],
                        borderRadius: BorderRadius.circular(13),
                      ),
                      child: InkWell(
                        borderRadius: BorderRadius.circular(13),
                        onTap: () => Get.to(
                          () => BookDetailsScreen(
                            book: controller.booksList[currentIndex],
                          ),
                        ),
                        child: Hero(
                          tag: controller.booksList[currentIndex].id,
                          child: BookImageWidget(
                            url: controller.booksList[currentIndex].cover,
                          ),
                        ),
                      ),
                    ),
                  );
                },
              );
            },
          ),
        ),
      ],
    );
  }
}
