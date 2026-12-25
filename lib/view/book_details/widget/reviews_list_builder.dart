import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:library_management/model/books_model.dart';
import 'package:library_management/util/constants/const_controller_tags.dart';
import 'package:library_management/view/book_details/widget/add_review_dialog.dart';
import 'package:library_management/view/book_details/widget/review_item.dart';
import 'package:easy_localization/easy_localization.dart' as locale;
import 'package:library_management/view/widget/general/app_loading_indicator.dart';
import 'package:library_management/view/widget/general/loading_error_widget.dart';
import '../../../control/reviews_controller.dart';
import '../../widget/general/general_app_actions_button.dart';

class ReviewsListBuilder extends StatelessWidget {
  const ReviewsListBuilder({Key? key, required this.book}) : super(key: key);
  final SingleBook book;

  @override
  Widget build(BuildContext context) {
    return GetBuilder<ReviewsController>(
      init: ReviewsController(book.id),
      tag: kReviewsControllerTag,
      builder: (controller) {
        if (controller.loadingData) {
          return const AppLoadingIndicator();
        }

        if (controller.hasError) {
          return LoadingErrorWidget(onTap: controller.getBookReviews);
        }

        return Column(
          children: [
            ListView.builder(
                primary: false,
                shrinkWrap: true,
                itemCount: controller.reviews.length,
                itemBuilder: (context, index) {
                  return ReviewItem(review: controller.reviews[index]);
                }),
            Padding(
              padding: EdgeInsets.only(
                top: 30.h,
                bottom: 45.h,
              ),
              child: GeneralAppActionsButton(
                onTap: () => addReviewDialog(book.id),
                title: locale.tr('add_review'),
                width: MediaQuery.of(context).size.width,
              ),
            ),
          ],
        );
      },
    );
  }
}
