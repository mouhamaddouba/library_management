import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:library_management/view/book_details/book_details_screen.dart';
import '../../../../model/books_model.dart';
import '../../../../util/constants/const_colors.dart';
import '../../../widget/general/book_image_widget.dart';

class LibraryBooksList extends StatelessWidget {
  const LibraryBooksList(
      {Key? key, required this.libraryBooks, required this.libraryID})
      : super(key: key);
  final List<SingleBook> libraryBooks;
  final String libraryID;

  @override
  Widget build(BuildContext context) {
    return Container(
      constraints: BoxConstraints(
        maxHeight: MediaQuery.of(context).orientation == Orientation.portrait
            ? 220.h
            : 220,
      ),
      child: ListView.builder(
        itemCount: libraryBooks.length,
        scrollDirection: Axis.horizontal,
        physics: const BouncingScrollPhysics(),
        itemBuilder: (context, booksIndex) {
          return Column(
            children: [
              Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: 9.w,
                ),
                child: Container(
                  decoration: const BoxDecoration(boxShadow: [
                    BoxShadow(
                      color: kShadowColor,
                      offset: Offset(10, 12),
                      blurRadius: 6,
                    )
                  ]),
                  child: InkWell(
                    onTap: () => Get.to(() => BookDetailsScreen(
                          book: libraryBooks[booksIndex],
                          libraryID: libraryID,
                        )),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(4),
                      child: SizedBox(
                        width: 112.w,
                        height: 174.h,
                        child: Hero(
                          tag: libraryID + libraryBooks[booksIndex].id,
                          child: BookImageWidget(
                            url: libraryBooks[booksIndex].cover,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
