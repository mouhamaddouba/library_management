import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:library_management/view/signup_signin/signin_screen.dart';
import 'package:library_management/view/signup_signin/signup_screen.dart';
import 'package:library_management/view/widget/general/general_app_actions_button.dart';
import 'package:easy_localization/easy_localization.dart' as locale;
import '../../util/constants/const_assets.dart';
import '../../util/constants/const_colors.dart';
import 'package:get/get.dart';

class IntroScreen extends StatelessWidget {
  const IntroScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    Size mediaQuerySize = MediaQuery.of(context).size;
    return Scaffold(
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Expanded(
            child: Container(
              decoration: const BoxDecoration(
                color: kPurpleColor,
                borderRadius: BorderRadius.vertical(
                  bottom: Radius.circular(8),
                ),
              ),
              child: SizedBox(
                width: mediaQuerySize.width,
                child: ClipRRect(
                  borderRadius: const BorderRadius.vertical(
                    bottom: Radius.circular(8),
                  ),
                  child: Image.asset(
                    kIntroImage,
                    fit: BoxFit.fitWidth,
                  ),
                ),
              ),
            ),
          ),
          SizedBox(
            height: 27.h,
          ),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 80.w),
            child: Text(
              'Read your books wherever you are',
              style: Theme.of(context).textTheme.headline4,
              textAlign: TextAlign.center,
            ),
          ),
          SizedBox(
            height: 32.h,
          ),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 10.h),
            child: Hero(
              tag: 'signInButton',
              child: GeneralAppActionsButton(
                title: locale.tr('signIn'),
                onTap: () => Get.to(() => SignInScreen()),
                width: mediaQuerySize.width,
              ),
            ),
          ),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 10.h),
            child: GeneralAppActionsButton(
              title: locale.tr('signUp'),
              onTap: () => Get.to(() => SignUpScreen()),
              width: mediaQuerySize.width,
              isOutLine: true,
            ),
          ),
        ],
      ),
    );
  }
}
