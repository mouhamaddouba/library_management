import 'package:flutter/material.dart';
import 'package:easy_localization/easy_localization.dart' as locale;
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:library_management/control/signup_signin/login_controller.dart';
import 'package:library_management/control/signup_signin/signup_controller.dart';
import 'package:library_management/view/signup_signin/signup_screen.dart';
import 'package:library_management/view/widget/general/loading_icon.dart';
import 'package:library_management/view/widget/general/general_app_actions_button.dart';
import 'package:library_management/view/widget/general/secondary_appbar.dart';
import '../../util/constants/const_controller_tags.dart';
import '../../util/login_register/login_fields_validator.dart';

class SignInScreen extends StatelessWidget {
  SignInScreen({Key? key}) : super(key: key);
  final LoginController loginController =
      Get.put(LoginController(), tag: kLoginControllerTag);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Obx(() {
            return LoadingIcon(isLoading: loginController.loadingData.value);
          }),
          Obx(() {
            if (loginController.loadingData.value) {
              return Container();
            }
            return SafeArea(
              child: SecondaryAppBar(
                title: locale.tr('signIn'),
                child: Expanded(
                  child: SingleChildScrollView(
                    physics: const BouncingScrollPhysics(),
                    child: Form(
                      key: loginController.formKey,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          SizedBox(
                            height: 192.h,
                          ),

                          /// email container
                          Padding(
                            padding: EdgeInsets.symmetric(
                                horizontal: 20.w, vertical: 16.h),
                            child: Container(
                              constraints: BoxConstraints(
                                minWidth: 402.w,
                                minHeight: 64.h,
                              ),
                              child: TextFormField(
                                validator: (text) => validateLoginForms(
                                    RegisterFieldType.email, text ?? ''),
                                controller: loginController.emailController,
                                decoration: InputDecoration(
                                  hintText: locale.tr('email'),
                                ),
                              ),
                            ),
                          ),

                          Padding(
                            padding: EdgeInsets.symmetric(
                                horizontal: 20.w, vertical: 16.h),
                            child: Container(
                              constraints: BoxConstraints(
                                minWidth: 402.w,
                                minHeight: 64.h,
                              ),
                              child: Obx(() {
                                return TextFormField(
                                  obscureText:
                                      loginController.obscurePass.value,
                                  validator: (text) => validateLoginForms(
                                      RegisterFieldType.password, text ?? ''),
                                  controller:
                                      loginController.passwordController,
                                  decoration: InputDecoration(
                                    suffixIcon: IconButton(
                                      icon: Icon(
                                        loginController.obscurePass.value
                                            ? Icons.visibility_rounded
                                            : Icons.visibility_outlined,
                                        color: Theme.of(context).primaryColor,
                                      ),
                                      onPressed: () {
                                        loginController.obscurePass.value =
                                            !loginController.obscurePass.value;
                                      },
                                    ),
                                    border: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(14),
                                      borderSide: BorderSide(
                                        color: Theme.of(context).hintColor,
                                      ),
                                    ),
                                    hintText: locale.tr('password'),
                                  ),
                                );
                              }),
                            ),
                          ),

                          SizedBox(height: 16.h),

                          Padding(
                            padding: EdgeInsets.symmetric(horizontal: 20.w),
                            child: Hero(
                              tag: 'signInButton',
                              child: GeneralAppActionsButton(
                                title: locale.tr('signIn'),
                                onTap: () => loginController.loginUser(),
                                width: MediaQuery.of(context).size.width,
                              ),
                            ),
                          ),
                          SizedBox(
                            height: 16.h,
                          ),

                          TextButton(
                            onPressed: () {},
                            child: Text(
                              '${locale.tr('forget_password')}?',
                              style: Theme.of(context)
                                  .textTheme
                                  .bodyText1
                                  ?.copyWith(
                                      color: Theme.of(context).focusColor),
                            ),
                          ),

                          Padding(
                            padding: EdgeInsets.symmetric(horizontal: 20.w),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text(
                                  "${locale.tr('no_account_hint')}?",
                                  style: Theme.of(context).textTheme.bodyText1,
                                ),
                                TextButton(
                                  onPressed: () =>
                                      Get.off(() => SignUpScreen()),
                                  child: Text(
                                    locale.tr('signUp'),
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
          }),
        ],
      ),
    );
  }
}
