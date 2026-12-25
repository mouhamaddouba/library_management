import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:library_management/model/books_model.dart';
import 'package:library_management/view/book_details/widget/book_details_header.dart';
import 'widget/details_review_view_switch.dart';

class BookDetailsScreen extends StatelessWidget {
  const BookDetailsScreen({
    Key? key,
    required this.book,
    this.libraryID = '',
  }) : super(key: key);

  final SingleBook book;
  final String libraryID;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              child: Column(children: [
                BookDetailsHeader(
                  book: book,
                  libraryID: libraryID,
                ),

                /// second part
                Padding(
                  padding: EdgeInsets.only(
                    left: 20.w,
                    right: 20.w,
                    top: 22.h,
                  ),
                  child: DetailsReviewAndReviewWidget(
                    bookDetails: book,
                  ),
                ),
              ]),
            ),
          ),
        ],
      ),
    );
  }
}
