import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:library_management/model/books_model.dart';
import 'package:get/get.dart';
import '../../../../util/constants/const_colors.dart';
import '../../../book_details/book_details_screen.dart';
import '../../../widget/general/book_image_widget.dart';

class AuthorBookItem extends StatelessWidget {
  const AuthorBookItem({Key? key, required this.book}) : super(key: key);
  final SingleBook book;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Theme.of(context).hintColor),
      ),
      constraints: BoxConstraints(maxHeight: 126.h),
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: () => Get.to(() => BookDetailsScreen(
              book: book,
            )),
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: 16.w,
            vertical: 10.h,
          ),
          child: Row(
            children: [
              SizedBox(
                width: 64.w,
                height: 104.h,
                child: BookImageWidget(
                  url: book.cover,
                ),
              ),
              SizedBox(
                width: 25.w,
              ),
              Expanded(
                  child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.max,
                children: [
                  Text(
                    book.title,
                    style: Theme.of(context).textTheme.subtitle1,
                  ),
                  const SizedBox(
                    height: 3,
                  ),
                  Text(
                    'by ${book.author.name}',
                    style: Theme.of(context).textTheme.caption?.copyWith(
                          color: kDarkerGray,
                        ),
                  ),
                  const Spacer(),
                  Row(
                    children: [
                      const Icon(
                        Icons.star,
                        color: Colors.yellow,
                        size: 12,
                      ),
                      const SizedBox(
                        width: 3,
                      ),
                      Text(
                        book.rating.toString(),
                        style: Theme.of(context).textTheme.caption?.copyWith(
                              color: kDarkerGray,
                            ),
                      ),
                    ],
                  ),
                ],
              ))
            ],
          ),
        ),
      ),
    );
  }
}
