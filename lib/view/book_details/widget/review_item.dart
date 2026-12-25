import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:library_management/model/reviews_model.dart';
import '../../widget/general/book_image_widget.dart';

class ReviewItem extends StatelessWidget {
  const ReviewItem({Key? key, required this.review}) : super(key: key);
  final SingleReview review;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 20.h, vertical: 7.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  SizedBox(
                    width: 34,
                    height: 34,
                    child: BookImageWidget(
                      url: review.user?.image ?? '',
                    ),
                  ),
                  const SizedBox(
                    width: 10,
                  ),
                  Text(
                    review.user?.firstName ?? '',
                    style: Theme.of(context).textTheme.headline5,
                  )
                ],
              ),
              Row(
                children: [
                  Icon(
                    Icons.star,
                    color: Colors.yellow,
                    size: 14.w,
                  ),
                  const SizedBox(
                    width: 6,
                  ),
                  Text(
                    review.rating.toString(),
                    style: Theme.of(context).textTheme.subtitle2,
                  )
                ],
              ),
            ],
          ),
          SizedBox(
            height: 10.h,
          ),
          Text(
            review.comment,
            style: Theme.of(context).textTheme.caption,
            textAlign: TextAlign.start,
          )
        ],
      ),
    );
  }
}
