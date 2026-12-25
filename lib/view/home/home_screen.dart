import 'package:library_management/util/ui/material.dart';
import 'package:get/get.dart';
import 'package:library_management/control/home_screens/home_screen_controller.dart';
import 'package:library_management/view/home/bookshelf_screen.dart';
import 'package:library_management/view/home/widget/main_bottom_navigation_bar.dart';
import 'package:library_management/view/home/profile_screen.dart';
import '../../control/all_books_controller.dart';
import '../../control/authors_controller.dart';
import '../../control/home_screens/bookshelf_controller.dart';
import '../../control/home_screens/libraries_controller.dart';
import '../../util/constants/const_controller_tags.dart';
import '../../util/motion/motion.dart';
import '../../util/motion/smooth_switcher.dart';
import 'libraries_screen.dart';
import 'main_home_screen.dart';

/// Reader home: four tabs under a floating frosted tab bar.
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return _ReaderData(
      child: Scaffold(
        extendBody: true,
        body: GetBuilder<HomeScreenController>(
          init: HomeScreenController(),
          tag: kHomeScreenControllerTag,
          builder: (controller) {
            final current = controller.currentHomeScreen;
            return SmoothSwitcher(
              duration: Motion.standard,
              shift: 10,
              child: KeyedSubtree(
                key: ValueKey(current),
                child: switch (current) {
                  HomeScreens.home => const MainHomeScreen(),
                  HomeScreens.bookshelf => const BookshelfScreen(),
                  HomeScreens.libraries => const LibrariesScreen(),
                  HomeScreens.profile => ProfileScreen(),
                },
              ),
            );
          },
        ),
        bottomNavigationBar: const MainBottomNavigationBar(),
      ),
    );
  }
}

/// Loads the reader's data once and keeps it while the home lives, so
/// switching tabs is instant and never shows a loader twice.
class _ReaderData extends StatelessWidget {
  const _ReaderData({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return GetBuilder<AllBooksController>(
      init: AllBooksController(),
      tag: kAllBooksControllerTag,
      builder: (_) => GetBuilder<AuthorsController>(
        init: AuthorsController(),
        tag: kAuthorsControllerTag,
        builder: (_) => GetBuilder<BookshelfController>(
          init: BookshelfController(),
          tag: kBookshelfControllerTag,
          builder: (_) => GetBuilder<LibrariesController>(
            init: LibrariesController(),
            tag: kLibrariesControllerTag,
            builder: (_) => child,
          ),
        ),
      ),
    );
  }
}
