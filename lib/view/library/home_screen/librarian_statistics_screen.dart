import 'package:flutter/material.dart';
import 'package:easy_localization/easy_localization.dart' as locale;
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:library_management/control/all_books_controller.dart';
import 'package:library_management/util/constants/const_controller_tags.dart';
import 'package:library_management/view/book_details/book_details_screen.dart';
import 'package:library_management/view/library/home_screen/widget/statistics/statistics_item.dart';
import 'package:library_management/view/widget/general/app_loading_indicator.dart';
import 'package:library_management/view/widget/general/loading_error_widget.dart';
import 'package:library_management/view/widget/general/no_data_widget.dart';
import '../../../util/constants/const_assets.dart';
import '../../widget/general/book_image_widget.dart';

class LibrarianStatisticsScreen extends StatelessWidget {
  const LibrarianStatisticsScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SafeArea(
        child: SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 20.w),
        child: Column(
          children: [
            const SizedBox(
              height: 10,
            ),
            Row(
              children: [
                Text(
                  locale.tr('statistics'),
                  style: Theme.of(context).textTheme.headline4,
                ),
              ],
            ),
            Padding(
              padding: EdgeInsets.symmetric(vertical: 30.h),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  StatisticsItem(
                    svgIcon: kAppLogoVector,
                    title: locale.tr('books'),
                    value: 250,
                  ),
                  SizedBox(
                    width: 57.w,
                  ),
                  StatisticsItem(
                    svgIcon: kAppLogoVector,
                    title: locale.tr('books'),
                    value: 150,
                  ),
                ],
              ),
            ),
            Row(
              children: [
                Text(
                  locale.tr('latest_sales'),
                  style: Theme.of(context).textTheme.headline4,
                ),
              ],
            ),
            SizedBox(
              height: 20.h,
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

                return GridView.builder(
                    shrinkWrap: true,
                    primary: false,
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 3,
                      mainAxisExtent: MediaQuery.of(context).orientation ==
                              Orientation.portrait
                          ? 152.h
                          : 152,
                      mainAxisSpacing: 20.h,
                    ),
                    itemCount: controller.booksList.length,
                    itemBuilder: (context, index) {
                      return Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 6),
                        child: Hero(
                          tag: controller.booksList[index].id +
                              controller.booksList[index].id,
                          child: InkWell(
                            onTap: () => Get.to(
                              () => BookDetailsScreen(
                                book: controller.booksList[index],
                              ),
                            ),
                            child: BookImageWidget(
                              url: controller.booksList[index].cover,
                            ),
                          ),
                        ),
                      );
                    });
              },
            )
          ],
        ),
      ),
    ));
  }
}
