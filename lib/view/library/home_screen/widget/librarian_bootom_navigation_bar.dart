import 'package:library_management/util/ui/material.dart';
import 'package:get/get.dart';
import 'package:easy_localization/easy_localization.dart' as locale;
import 'package:library_management/control/librarian/librarian_home_screen_controller.dart';
import 'package:library_management/util/constants/const_assets.dart';
import 'package:library_management/util/constants/const_controller_tags.dart';
import '../../../widget/general/floating_nav_bar.dart';

/// Floating tab bar of the librarian home.
class LibrarianBottomNavigationBar extends StatelessWidget {
  const LibrarianBottomNavigationBar({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<LibrarianHomeController>(
      init: LibrarianHomeController(),
      tag: kLibrarianHomeControllerTag,
      builder: (controller) {
        return FloatingNavBar(
          currentIndex: controller.currentHomeScreen.index,
          onTap: (index) {
            final next = LibrarianHomeScreens.values[index];
            if (next != controller.currentHomeScreen) {
              controller.changeHomeScreen(next);
            }
          },
          items: [
            FloatingNavItem(
              label: locale.tr('statistics'),
              icon: Icons.insights_rounded,
            ),
            FloatingNavItem(
              label: locale.tr('my_books'),
              svgAsset: kSVGIconsPath + kBookIcon,
            ),
            FloatingNavItem(
              label: locale.tr('checklist'),
              icon: Icons.fact_check_rounded,
            ),
            FloatingNavItem(
              label: locale.tr('profile'),
              svgAsset: kSVGIconsPath + kUserIcon,
            ),
          ],
        );
      },
    );
  }
}
