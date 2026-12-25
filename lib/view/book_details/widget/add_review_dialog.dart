import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:easy_localization/easy_localization.dart' as locale;
import 'package:library_management/util/constants/const_controller_tags.dart';
import 'package:library_management/view/widget/general/app_loading_indicator.dart';

import '../../../control/reviews_controller.dart';
import '../../widget/general/general_app_actions_button.dart';

addReviewDialog(String bookId) async {
  String comment = '';
  int rating = 3;
  bool addingReview = false;
  Get.defaultDialog(
      title: locale.tr('add_review'),
      content: StatefulBuilder(
        builder:
            (BuildContext context, void Function(void Function()) setState) {
          return SizedBox(
            height: 200,
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: Column(
                children: [
                  RatingBar.builder(
                    initialRating: 3,
                    minRating: 1,
                    direction: Axis.horizontal,
                    itemCount: 5,
                    itemPadding: const EdgeInsets.symmetric(horizontal: 4.0),
                    itemBuilder: (context, _) => const Icon(
                      Icons.star,
                      color: Colors.amber,
                    ),
                    onRatingUpdate: (selectedRating) {
                      rating = selectedRating.floor();
                    },
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8.0,
                      vertical: 10,
                    ),
                    child: TextField(
                      decoration: InputDecoration(
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(6),
                        ),
                        hintText: locale.tr('your_review'),
                      ),
                      onChanged: (text) => comment = text,
                    ),
                  ),
                  const Spacer(),
                  !addingReview
                      ? GeneralAppActionsButton(
                          title: locale.tr('add_review'),
                          onTap: () {
                            setState(() {
                              addingReview = true;
                            });
                            final ReviewsController reviewsController =
                                Get.find(tag: kReviewsControllerTag);
                            reviewsController.addReview(
                                bookId: bookId,
                                comment: comment,
                                rating: rating);
                            if (Get.isDialogOpen ?? false) {
                              Get.back();
                            }
                            setState(() {
                              addingReview = true;
                            });
                          },
                        )
                      : const AppLoadingIndicator(),
                ],
              ),
            ),
          );
        },
      ));
}
