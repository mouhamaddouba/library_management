import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:library_management/view/home/widget/main_home/continue_read_header.dart';
import 'package:library_management/view/home/widget/main_home/latest_added_books_list.dart';
import 'package:library_management/view/home/widget/main_home/recently_read_list.dart';
import 'package:library_management/view/home/widget/main_home/top_authors_list.dart';

class MainHomeScreen extends StatelessWidget {
  const MainHomeScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      primary: true,
      child: Column(
        children: [
          const ContinueReadScreenHeader(),
          const RecentlyAddedList(),

          /// authors list
          const TopAuthorsList(),
          SizedBox(
            height: 22.h,
          ),

          const LatestAddedBooksList(),
        ],
      ),
    );
  }
}
