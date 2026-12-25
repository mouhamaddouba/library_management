import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get_state_manager/src/simple/get_state.dart';
import 'package:library_management/control/librarian/librarian_home_screen_controller.dart';
import 'package:library_management/util/constants/const_assets.dart';
import 'package:library_management/util/constants/const_controller_tags.dart';
import 'package:salomon_bottom_bar/salomon_bottom_bar.dart';
import 'package:easy_localization/easy_localization.dart' as locale;

class LibrarianBottomNavigationBar extends StatelessWidget {
  const LibrarianBottomNavigationBar({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GetBuilder<LibrarianHomeController>(
      init: LibrarianHomeController(),
      tag: kLibrarianHomeControllerTag,
      builder: (controller) {
        return SalomonBottomBar(
          currentIndex: controller.currentHomeScreen.index,
          onTap: (index) {
            controller.changeHomeScreen(
              LibrarianHomeScreens.values[index],
            );
          },
          items: [
            SalomonBottomBarItem(
              icon: SvgPicture.asset(kSVGIconsPath + kHomeIcon,
                  width: 24.w,
                  height: 24.w,
                  color: controller.currentHomeScreen ==
                          LibrarianHomeScreens.statistics
                      ? Theme.of(context).primaryColor
                      : Theme.of(context).textTheme.headline4!.color),
              title: Text(locale.tr('statistics')),
            ),
            SalomonBottomBarItem(
              icon: SvgPicture.asset(kSVGIconsPath + kBookIcon,
                  width: 24.w,
                  height: 24.w,
                  color: controller.currentHomeScreen ==
                          LibrarianHomeScreens.myBooks
                      ? Theme.of(context).primaryColor
                      : Theme.of(context).textTheme.headline4!.color),
              title: Text(locale.tr('my_books')),
            ),
            SalomonBottomBarItem(
              icon: SvgPicture.asset(kSVGIconsPath + kLibraryIcon,
                  width: 24.w,
                  height: 24.w,
                  color: controller.currentHomeScreen ==
                          LibrarianHomeScreens.checklist
                      ? Theme.of(context).primaryColor
                      : Theme.of(context).textTheme.headline4!.color),
              title: Text(locale.tr('checklist')),
            ),
            SalomonBottomBarItem(
              icon: SvgPicture.asset(kSVGIconsPath + kUserIcon,
                  width: 24.w,
                  height: 24.w,
                  color: controller.currentHomeScreen ==
                          LibrarianHomeScreens.profile
                      ? Theme.of(context).primaryColor
                      : Theme.of(context).textTheme.headline4!.color),
              title: Text(locale.tr('profile')),
            ),
          ],
        );
      },
    );
  }
}
