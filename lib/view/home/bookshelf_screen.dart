import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:library_management/control/home_screens/bookshelf_controller.dart';
import 'package:library_management/view/widget/general/app_loading_indicator.dart';
import 'package:library_management/view/widget/general/book_image_widget.dart';
import 'package:library_management/view/widget/general/loading_error_widget.dart';
import 'package:library_management/view/widget/general/no_data_widget.dart';
import '../../util/constants/const_colors.dart';
import '../../util/constants/const_controller_tags.dart';
import '../book_details/book_details_screen.dart';
import 'package:easy_localization/easy_localization.dart' as locale;

class BookshelfScreen extends StatelessWidget {
  const BookshelfScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Column(
        children: [
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 10.h),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  locale.tr('bookshelf'),
                  style: Theme.of(context).textTheme.headline4,
                ),
              ],
            ),
          ),
          Expanded(
            child: GetBuilder<BookshelfController>(
              init: BookshelfController(),
              tag: kBookshelfControllerTag,
              builder: (controller) {
                if (controller.loadingData) {
                  return const AppLoadingIndicator();
                }

                if (controller.hasError) {
                  return LoadingErrorWidget(onTap: controller.getOwnedBooks);
                }

                if (controller.bookshelfData!.data.isEmpty) {
                  return NoDataWidget(
                    message: locale.tr('no_owned_books_yet'),
                  );
                }

                return ListView.builder(
                  itemCount: (controller.bookshelfData!.data.length / 3).ceil(),
                  physics: const BouncingScrollPhysics(),
                  itemBuilder: (context, index) {
                    return Padding(
                      padding: EdgeInsets.symmetric(horizontal: 20.w),
                      child: Column(
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              for (int i = 0; i <= 2; i++)
                                if (((index * 3) + i) <
                                    controller.bookshelfData!.data.length)
                                  InkWell(
                                    onTap: () => Get.to(() => BookDetailsScreen(
                                          book: controller.bookshelfData!
                                              .data[(index * 3) + i].book,
                                        )),
                                    child: FittedBox(
                                      child: ClipRRect(
                                        borderRadius: BorderRadius.circular(4),
                                        child: SizedBox(
                                          height: 152.h,
                                          width: 104.w,
                                          child: Hero(
                                            tag: controller.bookshelfData!
                                                .data[(index * 3) + i].book.id,
                                            child: BookImageWidget(
                                              url: controller
                                                  .bookshelfData!
                                                  .data[(index * 3) + i]
                                                  .book
                                                  .cover,
                                            ),
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                            ],
                          ),
                          Container(
                            width: MediaQuery.of(context).size.width,
                            height: 14.h,
                            decoration: BoxDecoration(
                              color: Theme.of(context).cardColor,
                              borderRadius: BorderRadius.circular(4),
                              boxShadow: const [
                                BoxShadow(
                                  blurRadius: 20,
                                  offset: Offset(0, 12),
                                  color: kShadowColor,
                                )
                              ],
                            ),
                          ),
                          SizedBox(
                            height: 37.h,
                          ),
                        ],
                      ),
                    );
                  },
                );
              },
            ),
          )
        ],
      ),
    );
  }
}
