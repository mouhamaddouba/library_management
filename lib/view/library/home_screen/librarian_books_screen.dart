import 'package:flutter/material.dart';
import 'package:easy_localization/easy_localization.dart' as locale;
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:library_management/view/library/home_screen/widget/librarian_books/librarian_books_list.dart';

class LibrarianBooksScreen extends StatelessWidget {
  const LibrarianBooksScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SafeArea(
        child: SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      child: Column(
        children: [
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 10.h),
            child: Row(
              children: [
                Text(
                  locale.tr('my_books'),
                  style: Theme.of(context).textTheme.headline4,
                ),
              ],
            ),
          ),
          const LibrarianBooksList(),
        ],
      ),
    ));
  }
}
