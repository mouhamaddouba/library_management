import 'dart:ui';
import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:library_management/view/book_details/widget/book_read_progress.dart';
import 'package:library_management/view/screen/about_author/about_author_screen.dart';
import 'package:library_management/view/widget/general/book_image_widget.dart';
import '../../../model/books_model.dart';
import '../../../util/constants/const_colors.dart';
import 'package:easy_localization/easy_localization.dart' as locale;

import '../../widget/general/general_back_button.dart';
import 'book_specs_widget.dart';

class BookDetailsHeader extends StatelessWidget {
  const BookDetailsHeader({
    Key? key,
    required this.book,
    this.libraryID = '',
  }) : super(key: key);
  final SingleBook book;
  final String libraryID;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 506.h,
      width: 375.w,
      child: Stack(
        alignment: Alignment.center,
        children: [
          ClipRRect(
            borderRadius: const BorderRadius.vertical(
              bottom: Radius.circular(19),
            ),
            child: ImageFiltered(
              imageFilter: ImageFilter.blur(
                sigmaX: 12,
                sigmaY: 12,
              ),
              child: SizedBox(
                width: 375.w,
                child: BookImageWidget(
                  url: book.cover,
                ),
              ),
            ),
          ),
          const GeneralBackButton(),

          ///
          SafeArea(
            child: Column(
              children: [
                /// book image
                Padding(
                  padding: EdgeInsets.only(top: 40.h, bottom: 9.h),
                  child: SizedBox(
                    width: 144.w,
                    height: 225.h,
                    child: Container(
                        decoration: const BoxDecoration(boxShadow: [
                          BoxShadow(
                            color: kShadowColor,
                            blurRadius: 30,
                            offset: Offset(0, 10),
                          )
                        ]),
                        child: Hero(
                          tag: libraryID + book.id,
                          child: BookImageWidget(
                            url: book.cover,
                          ),
                        )),
                  ),
                ),

                /// name
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20.0),
                  child: Text(
                    book.title,
                    style: Theme.of(context).textTheme.headline4?.copyWith(
                          color: kWhiteColor,
                        ),
                    textAlign: TextAlign.center,
                  ),
                ),

                /// author
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20.0),
                  child: InkWell(
                    onTap: () => Get.to(() => AboutAuthorScreen(
                          author: book.author,
                        )),
                    child: Text(
                      "${locale.tr('by')} ${book.author.name}",
                      style: Theme.of(context).textTheme.bodyText1?.copyWith(
                            color: kWhiteColor,
                          ),
                      textAlign: TextAlign.center,
                    ),
                  ),
                ),

                /// book spec
                Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: 55.w,
                    vertical: 15.h,
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      BookSpecsWidget(
                        title: locale.tr('copies'),
                        body: book.copies.toString(),
                      ),
                      const VerticalDivider(),
                      BookSpecsWidget(
                        title: locale.tr('published'),
                        body: locale.DateFormat('yyyy-MM-dd')
                            .format(book.publishedDate),
                      ),
                      const VerticalDivider(),
                      BookSpecsWidget(
                        title: locale.tr('rate'),
                        body: book.rating.toString(),
                      ),
                    ],
                  ),
                ),

                if (book.isOwned!.value && book.ebook)
                  BookReadProgress(
                    book: book,
                  ),
              ],
            ),
          )
        ],
      ),
    );
  }
}
