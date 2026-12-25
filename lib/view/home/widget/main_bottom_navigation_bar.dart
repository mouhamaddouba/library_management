import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get_state_manager/src/simple/get_state.dart';
import 'package:library_management/util/constants/const_assets.dart';
import '../../../control/home_screens/home_screen_controller.dart';
import '../../../util/constants/const_controller_tags.dart';
import 'package:salomon_bottom_bar/salomon_bottom_bar.dart';
import 'package:easy_localization/easy_localization.dart' as locale;

class MainBottomNavigationBar extends StatelessWidget {
  const MainBottomNavigationBar({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GetBuilder<HomeScreenController>(
      init: HomeScreenController(),
      tag: kHomeScreenControllerTag,
      builder: (controller) {
        return SalomonBottomBar(
          currentIndex: controller.currentHomeScreen.index,
          onTap: (index) {
            controller.changeHomeScreen(
              HomeScreens.values[index],
            );
          },
          items: [
            SalomonBottomBarItem(
              icon: SvgPicture.asset(kSVGIconsPath + kHomeIcon,
                  width: 24.w,
                  height: 24.w,
                  color: controller.currentHomeScreen == HomeScreens.home
                      ? Theme.of(context).primaryColor
                      : Theme.of(context).textTheme.headline4!.color),
              title: Text(locale.tr('home')),
            ),
            SalomonBottomBarItem(
              icon: SvgPicture.asset(kSVGIconsPath + kBookIcon,
                  width: 24.w,
                  height: 24.w,
                  color: controller.currentHomeScreen == HomeScreens.bookshelf
                      ? Theme.of(context).primaryColor
                      : Theme.of(context).textTheme.headline4!.color),
              title: Text(locale.tr('bookshelf')),
            ),
            SalomonBottomBarItem(
              icon: SvgPicture.asset(kSVGIconsPath + kLibraryIcon,
                  width: 24.w,
                  height: 24.w,
                  color: controller.currentHomeScreen == HomeScreens.libraries
                      ? Theme.of(context).primaryColor
                      : Theme.of(context).textTheme.headline4!.color),
              title: Text(locale.tr('library')),
            ),
            SalomonBottomBarItem(
              icon: SvgPicture.asset(kSVGIconsPath + kUserIcon,
                  width: 24.w,
                  height: 24.w,
                  color: controller.currentHomeScreen == HomeScreens.profile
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
