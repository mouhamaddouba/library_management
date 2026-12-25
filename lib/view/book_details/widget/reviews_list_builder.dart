import 'package:library_management/util/ui/material.dart';
import 'package:get/get.dart';
import 'package:easy_localization/easy_localization.dart' as locale;
import 'package:library_management/control/reviews_controller.dart';
import 'package:library_management/model/books_model.dart';
import 'package:library_management/view/book_details/widget/add_review_dialog.dart';
import 'package:library_management/view/book_details/widget/review_item.dart';
import '../../../control/global/user_controller.dart';
import '../../../util/constants/const_controller_tags.dart';
import '../../../util/motion/count_up.dart';
import '../../../util/motion/reveal.dart';
import '../../../util/motion/skeleton.dart';
import '../../../util/motion/smooth_switcher.dart';
import '../../../util/theme/app_palette.dart';
import '../../widget/general/general_app_actions_button.dart';
import '../../widget/general/loading_error_widget.dart';
import '../../widget/general/no_data_widget.dart';
import '../../widget/general/star_rating.dart';

class ReviewsListBuilder extends StatelessWidget {
  const ReviewsListBuilder({super.key, required this.book});
  final SingleBook book;

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    final UserController user = Get.find(tag: kUserControllerTag);
    final isReader = !(user.userData?.user.isLibrarian ?? false);
    return GetBuilder<ReviewsController>(
      init: ReviewsController(book.id),
      tag: kReviewsControllerTag + book.id,
      builder: (controller) {
        Widget child;
        if (controller.loadingData && controller.reviews.isEmpty) {
          child = Column(
            key: const ValueKey('loading'),
            children: List.generate(
              3,
              (_) => const Padding(
                padding: EdgeInsets.fromLTRB(24, 12, 24, 0),
                child: Skeleton(height: 96, radius: 20),
              ),
            ),
          );
        } else if (controller.hasError) {
          child = LoadingErrorWidget(onTap: controller.getBookReviews);
        } else {
          child = Column(
            key: const ValueKey('content'),
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(24, 16, 24, 6),
                child: Reveal(
                  child: Container(
                    padding: const EdgeInsets.all(18),
                    decoration: BoxDecoration(
                      color: p.accentSoft.withValues(
                        alpha: p.isDark ? 0.55 : 0.6,
                      ),
                      borderRadius: BorderRadius.circular(24),
                    ),
                    child: Row(
                      children: [
                        CountUp(
                          value: controller.averageRating * 10,
                          format: (v) => (v / 10).toStringAsFixed(1),
                          style: context.text.displaySmall,
                        ),
                        const SizedBox(width: 14),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              StarRow(
                                rating: controller.averageRating,
                                size: 18,
                              ),
                              const SizedBox(height: 4),
                              Text(
                                locale.tr(
                                  'reviews_count',
                                  namedArgs: {
                                    'count': '${controller.reviews.length}',
                                  },
                                ),
                                style: context.text.bodySmall,
                              ),
                            ],
                          ),
                        ),
                        if (isReader)
                          GeneralAppActionsButton(
                            compact: true,
                            title: locale.tr('add_review'),
                            icon: Icons.edit_rounded,
                            onTap: () => addReviewDialog(book.id),
                          ),
                      ],
                    ),
                  ),
                ),
              ),
              if (controller.reviews.isEmpty)
                NoDataWidget(
                  message: locale.tr('no_reviews_yet'),
                  icon: Icons.rate_review_outlined,
                )
              else
                for (var i = 0; i < controller.reviews.length; i++)
                  Reveal(
                    key: ValueKey(controller.reviews[i].id ?? i),
                    index: i,
                    child: ReviewItem(review: controller.reviews[i]),
                  ),
            ],
          );
        }
        return SmoothSwitcher(child: child);
      },
    );
  }
}
