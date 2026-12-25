import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:library_management/util/constants/const_controller_tags.dart';
import 'package:library_management/view/home/profile_screen.dart';
import 'package:library_management/view/library/home_screen/librarian_statistics_screen.dart';
import 'package:library_management/view/library/home_screen/widget/librarian_bootom_navigation_bar.dart';
import '../../../control/librarian/librarian_home_screen_controller.dart';
import '../add_book/add_book_screen.dart';
import 'librarian_books_screen.dart';
import 'librarian_checklist_screen.dart';

class LibrarianHomeScreen extends StatelessWidget {
  const LibrarianHomeScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: GetBuilder<LibrarianHomeController>(
        init: LibrarianHomeController(),
        tag: kLibrarianHomeControllerTag,
        builder: (controller) {
          if (controller.currentHomeScreen == LibrarianHomeScreens.statistics) {
            return const LibrarianStatisticsScreen();
          }

          if (controller.currentHomeScreen == LibrarianHomeScreens.myBooks) {
            return const LibrarianBooksScreen();
          }

          if (controller.currentHomeScreen == LibrarianHomeScreens.checklist) {
            return const LibrarianCheckListScreen();
          }

          return ProfileScreen();
        },
      ),
      floatingActionButton: GetBuilder<LibrarianHomeController>(
        init: LibrarianHomeController(),
        tag: kLibrarianHomeControllerTag,
        builder: (controller) {
          if (controller.currentHomeScreen == LibrarianHomeScreens.myBooks) {
            return FloatingActionButton(
              child: const Icon(Icons.add),
              onPressed: () => Get.to(() => const LibrarianAddBookScreen()),
            );
          }
          return Container();
        },
      ),
      bottomNavigationBar: const LibrarianBottomNavigationBar(),
    );
  }
}
