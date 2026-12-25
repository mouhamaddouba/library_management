import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:library_management/util/constants/const_controller_tags.dart';
import 'package:get/get.dart';
import 'package:library_management/view/signup_signin/signin_screen.dart';
import 'package:library_management/view/signup_signin/widget/signup_info_field.dart';
import 'package:library_management/view/widget/general/loading_icon.dart';
import 'package:easy_localization/easy_localization.dart' as locale;
import '../../control/signup_signin/signup_controller.dart';
import '../widget/general/general_app_actions_button.dart';
import '../widget/general/secondary_appbar.dart';

class SignUpScreen extends StatelessWidget {
  SignUpScreen({Key? key}) : super(key: key);

  final SignUpController signUpController =
      Get.put(SignUpController(), tag: kSignupControllerTag);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Obx(() {
            return LoadingIcon(isLoading: signUpController.loadingData.value);
          }),
          Obx(() {
            if (signUpController.loadingData.value) {
              return Container();
            }
            return SafeArea(
              child: SecondaryAppBar(
                title: locale.tr('signUp'),
                child: Expanded(
                  child: SingleChildScrollView(
                    physics: const BouncingScrollPhysics(),
                    child: Padding(
                      padding: EdgeInsets.symmetric(horizontal: 20.w),
                      child: Column(
                        children: [
                          Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Container(
                              width: 113.w,
                              height: 113.w,
                              decoration: BoxDecoration(
                                color: Theme.of(context).cardColor,
                                shape: BoxShape.circle,
                                border: Border.all(
                                    width: 5,
                                    color: Theme.of(context).hintColor),
                              ),
                            ),
                          ),
                          Form(
                            key: signUpController.formKey,
                            child: Column(
                              children: [
                                for (var type in RegisterFieldType.values)
                                  Padding(
                                    padding:
                                        EdgeInsets.symmetric(vertical: 10.h),
                                    child: RegisterInfoField(type: type),
                                  ),
                              ],
                            ),
                          ),
                          Padding(
                            padding: EdgeInsets.symmetric(vertical: 20.h),
                            child: GeneralAppActionsButton(
                              title: locale.tr('signUp'),
                              width: MediaQuery.of(context).size.width,
                              onTap: () => signUpController.registerUser(),
                            ),
                          ),
                          Padding(
                            padding: EdgeInsets.symmetric(horizontal: 20.w),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text(
                                  locale.tr('already_have_account_hint'),
                                  style: Theme.of(context).textTheme.bodyText1,
                                ),
                                TextButton(
                                  onPressed: () =>
                                      Get.off(() => SignInScreen()),
                                  child: Text(
                                    locale.tr('signIn'),
                                    style: Theme.of(context)
                                        .textTheme
                                        .bodyText1
                                        ?.copyWith(
                                          color: Theme.of(context).focusColor,
                                          decoration: TextDecoration.underline,
                                        ),
                                  ),
                                ),
                              ],
                            ),
                          )
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            );
          })
        ],
      ),
    );
  }
}
