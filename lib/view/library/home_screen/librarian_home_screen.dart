import 'package:library_management/util/ui/material.dart';
import 'package:get/get.dart';
import 'package:library_management/util/constants/const_controller_tags.dart';
import 'package:library_management/view/home/profile_screen.dart';
import 'package:library_management/view/library/home_screen/librarian_statistics_screen.dart';
import 'package:library_management/view/library/home_screen/widget/librarian_bootom_navigation_bar.dart';
import '../../../control/librarian/librarian_home_screen_controller.dart';
import '../../../control/librarian/library_books_controller.dart';
import '../../../control/librarian/library_requests_controller.dart';
import '../../../util/motion/motion.dart';
import '../../../util/motion/smooth_switcher.dart';
import 'librarian_books_screen.dart';
import 'librarian_checklist_screen.dart';

/// Home of the librarian: four tabs under a floating frosted tab bar.
///
/// The library and its requests are loaded once here and shared by the
/// tabs, so switching tabs never reloads them.
class LibrarianHomeScreen extends StatelessWidget {
  const LibrarianHomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return _LibrarianData(
      child: Scaffold(
        extendBody: true,
        body: GetBuilder<LibrarianHomeController>(
          init: LibrarianHomeController(),
          tag: kLibrarianHomeControllerTag,
          builder: (controller) {
            final current = controller.currentHomeScreen;
            return SmoothSwitcher(
              duration: Motion.standard,
              shift: 10,
              child: KeyedSubtree(
                key: ValueKey(current),
                child: switch (current) {
                  LibrarianHomeScreens.statistics =>
                    const LibrarianStatisticsScreen(),
                  LibrarianHomeScreens.myBooks => const LibrarianBooksScreen(),
                  LibrarianHomeScreens.checklist =>
                    const LibrarianCheckListScreen(),
                  LibrarianHomeScreens.profile => ProfileScreen(),
                },
              ),
            );
          },
        ),
        bottomNavigationBar: const LibrarianBottomNavigationBar(),
      ),
    );
  }
}

/// Keeps the librarian data controllers alive for as long as the home
/// screen lives. [child] is passed through untouched, so updates of these
/// controllers do not rebuild the whole scaffold.
class _LibrarianData extends StatelessWidget {
  const _LibrarianData({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return GetBuilder<LibraryBooksController>(
      init: LibraryBooksController(),
      tag: kLibrarianBooksControllerTag,
      builder: (_) => GetBuilder<LibraryRequestsController>(
        init: LibraryRequestsController(),
        tag: kLibraryRequestsControllerTag,
        builder: (_) => child,
      ),
    );
  }
}
