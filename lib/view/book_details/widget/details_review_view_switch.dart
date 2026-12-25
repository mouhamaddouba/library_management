import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:easy_localization/easy_localization.dart' as locale;
import 'package:library_management/model/books_model.dart';
import 'package:library_management/view/book_details/widget/reviews_list_builder.dart';
import 'book_purchase_buttons.dart';
import 'change_view_type_button.dart';

enum BookDetailsViewType { details, review }

class DetailsReviewAndReviewWidget extends StatefulWidget {
  const DetailsReviewAndReviewWidget({Key? key, required this.bookDetails})
      : super(key: key);
  final SingleBook bookDetails;

  @override
  State<DetailsReviewAndReviewWidget> createState() =>
      _DetailsReviewAndReviewWidgetState();
}

class _DetailsReviewAndReviewWidgetState
    extends State<DetailsReviewAndReviewWidget> {
  BookDetailsViewType detailsViewType = BookDetailsViewType.details;

  changeView() {
    setState(() {
      if (detailsViewType == BookDetailsViewType.details) {
        detailsViewType = BookDetailsViewType.review;
      } else {
        detailsViewType = BookDetailsViewType.details;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(19),
            color: Theme.of(context).cardColor,
            border: Border.all(
              color: Theme.of(context).primaryColor,
            ),
          ),
          child: Stack(
            alignment: Alignment.center,
            children: [
              AnimatedAlign(
                alignment: detailsViewType == BookDetailsViewType.details
                    ? Alignment.centerLeft
                    : Alignment.centerRight,
                duration: const Duration(milliseconds: 200),
                child: Padding(
                  padding: const EdgeInsets.all(4.0),
                  child: Container(
                    width: 160.w,
                    height: 44.h,
                    decoration: BoxDecoration(
                      color: Theme.of(context).primaryColor,
                      borderRadius: BorderRadius.circular(15),
                    ),
                  ),
                ),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  ChangeViewTypeButton(
                    onTap: changeView,
                    buttonType: BookDetailsViewType.details,
                    selectedDetailsViewType: detailsViewType,
                    title: locale.tr('details'),
                  ),
                  ChangeViewTypeButton(
                    onTap: changeView,
                    buttonType: BookDetailsViewType.review,
                    selectedDetailsViewType: detailsViewType,
                    title: locale.tr('reviews'),
                  ),
                ],
              ),
            ],
          ),
        ),

        /// viewed data
        if (detailsViewType == BookDetailsViewType.details)
          Column(
            children: [
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 35.w, vertical: 22),
                child: Text(
                  widget.bookDetails.description,
                  style: Theme.of(context).textTheme.bodyText2,
                ),
              ),
              BookPurchaseButtons(book: widget.bookDetails),
            ],
          )
        else
          ReviewsListBuilder(book: widget.bookDetails),
      ],
    );
  }
}
