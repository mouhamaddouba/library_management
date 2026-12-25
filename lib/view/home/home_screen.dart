import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:library_management/control/home_screens/home_screen_controller.dart';
import 'package:library_management/view/home/bookshelf_screen.dart';
import 'package:library_management/view/home/widget/main_bottom_navigation_bar.dart';
import 'package:library_management/view/home/profile_screen.dart';

import '../../util/constants/const_controller_tags.dart';
import 'libraries_screen.dart';
import 'main_home_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: GetBuilder<HomeScreenController>(
        init: HomeScreenController(),
        tag: kHomeScreenControllerTag,
        builder: (controller) {
          if (controller.currentHomeScreen == HomeScreens.home) {
            return const MainHomeScreen();
          }
          if (controller.currentHomeScreen == HomeScreens.bookshelf) {
            return const BookshelfScreen();
          }

          if (controller.currentHomeScreen == HomeScreens.libraries) {
            return const LibrariesScreen();
          }

          if (controller.currentHomeScreen == HomeScreens.profile) {
            return ProfileScreen();
          }

          return Container();
        },
      ),
      bottomNavigationBar: const MainBottomNavigationBar(),
      // floatingActionButton: GetBuilder<HomeScreenController>(
      //   init: HomeScreenController(),
      //   tag: kHomeScreenControllerTag,
      //   builder: (controller) {
      //     if (controller.currentHomeScreen == HomeScreens.home) {
      //       return FloatingActionButton(
      //         onPressed: () {},
      //         child: Icon(Icons.menu_book_rounded),
      //       );
      //     }
      //     return Container();
      //   },
      // ),
    );
  }
}
