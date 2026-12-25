import 'package:library_management/util/ui/material.dart';
import 'package:easy_localization/easy_localization.dart' as locale;
import 'package:library_management/model/reviews_model.dart';
import '../../../util/theme/app_palette.dart';
import '../../widget/general/author_avatar.dart';
import '../../widget/general/star_rating.dart';

class ReviewItem extends StatelessWidget {
  const ReviewItem({super.key, required this.review});
  final SingleReview review;

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    final name = review.user?.fullName ?? locale.tr('a_reader');
    final date = review.createdAt == null
        ? ''
        : locale.DateFormat.yMMMd(
            context.locale.languageCode,
          ).format(review.createdAt!);
    return Padding(
      padding: const EdgeInsets.fromLTRB(24, 12, 24, 0),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: p.surface,
          borderRadius: BorderRadius.circular(22),
          border: Border.all(color: p.line),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                AuthorAvatar(
                  url: review.user?.image ?? '',
                  name: name,
                  size: 38,
                  ring: false,
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(name, style: context.text.titleSmall),
                      if (date.isNotEmpty)
                        Text(date, style: context.text.labelSmall),
                    ],
                  ),
                ),
                StarRow(rating: review.rating, size: 15),
              ],
            ),
            if (review.comment.isNotEmpty) ...[
              const SizedBox(height: 10),
              Text(review.comment, style: context.text.bodyMedium),
            ],
          ],
        ),
      ),
    );
  }
}
