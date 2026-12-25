import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:library_management/util/constants/const_colors.dart';
import 'package:library_management/util/constants/const_controller_tags.dart';
import 'package:library_management/view/home/widget/profile/profile_item.dart';
import 'package:easy_localization/easy_localization.dart' as locale;
import 'package:library_management/view/screen/settings/settings_screen.dart';
import '../../control/global/user_controller.dart';
import '../../util/constants/const_assets.dart';

class ProfileScreen extends StatelessWidget {
  ProfileScreen({Key? key}) : super(key: key);
  final UserController userController = Get.find(tag: kUserControllerTag);

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        children: [
          /// profile header
          Container(
            constraints: BoxConstraints(
              minWidth: 376.w,
              minHeight: 331.h,
            ),
            decoration: const BoxDecoration(
              borderRadius: BorderRadius.vertical(
                bottom: Radius.circular(40),
              ),
              color: kPurpleColor,
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Padding(
                  padding: EdgeInsets.symmetric(vertical: 20.h),
                  child: Container(
                    width: 128.w,
                    height: 128.w,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(color: Theme.of(context).hintColor),
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(300),
                      child: Image.asset('assets/delete/book_temp_image.png'),
                    ),
                  ),
                ),
                Text(
                  '${userController.userData?.user.firstName} ${userController.userData?.user.lastName} ',
                  style: Theme.of(context).textTheme.headline4?.copyWith(
                        color: Theme.of(context).cardColor,
                      ),
                ),
                SizedBox(
                  height: 10.h,
                ),
                Text(
                  '${userController.userData?.user.email}',
                  style: Theme.of(context).textTheme.bodyText1?.copyWith(
                        color: Theme.of(context).cardColor,
                      ),
                ),
              ],
            ),
          ),
          SizedBox(
            height: 5.h,
          ),

          /// part 2
          ProfileItem(
            title: locale.tr('settings'),
            svgIcon: kSettingsIcon,
            onTap: () => Get.to(() => const SettingsScreen()),
          ),
          ProfileItem(
            title: locale.tr('help_center'),
            svgIcon: kHelpIcon,
            onTap: () {},
          ),
          ProfileItem(
            title: locale.tr('about'),
            svgIcon: kInfoIcon,
            onTap: () {},
          ),
          ProfileItem(
            title: locale.tr('logout'),
            svgIcon: kLogOutIcon,
            onTap: () {
              final UserController userController =
                  Get.find(tag: kUserControllerTag);
              userController.signoutUser();
            },
          ),
        ],
      ),
    );
  }
}
