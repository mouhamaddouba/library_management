import 'package:library_management/util/ui/material.dart';
import 'package:get/get.dart';
import 'package:library_management/util/constants/const_assets.dart';
import '../../../control/home_screens/home_screen_controller.dart';
import '../../../util/constants/const_controller_tags.dart';
import 'package:easy_localization/easy_localization.dart' as locale;
import '../../widget/general/floating_nav_bar.dart';

class MainBottomNavigationBar extends StatelessWidget {
  const MainBottomNavigationBar({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<HomeScreenController>(
      init: HomeScreenController(),
      tag: kHomeScreenControllerTag,
      builder: (controller) {
        return FloatingNavBar(
          currentIndex: controller.currentHomeScreen.index,
          onTap: (index) {
            final next = HomeScreens.values[index];
            if (next != controller.currentHomeScreen) {
              controller.changeHomeScreen(next);
            }
          },
          items: [
            FloatingNavItem(
              label: locale.tr('home'),
              svgAsset: kSVGIconsPath + kHomeIcon,
            ),
            FloatingNavItem(
              label: locale.tr('bookshelf'),
              svgAsset: kSVGIconsPath + kBookIcon,
            ),
            FloatingNavItem(
              label: locale.tr('libraries'),
              svgAsset: kSVGIconsPath + kLibraryIcon,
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
