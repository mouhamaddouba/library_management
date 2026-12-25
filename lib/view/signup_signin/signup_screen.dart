import 'package:library_management/util/ui/material.dart';
import 'package:library_management/util/constants/const_controller_tags.dart';
import 'package:get/get.dart';
import 'package:library_management/view/signup_signin/signin_screen.dart';
import 'package:library_management/view/signup_signin/widget/signup_info_field.dart';
import 'package:easy_localization/easy_localization.dart' as locale;
import '../../control/signup_signin/signup_controller.dart';
import '../../util/motion/page_transition.dart';
import '../../util/motion/reveal.dart';
import '../../util/theme/app_palette.dart';
import '../widget/general/general_app_actions_button.dart';
import '../widget/general/secondary_appbar.dart';

class SignUpScreen extends StatelessWidget {
  SignUpScreen({super.key});

  final SignUpController signUpController = Get.put(
    SignUpController(),
    tag: kSignupControllerTag,
  );

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    const types = RegisterFieldType.values;
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          child: SecondaryAppBar(
            title: locale.tr('create_account'),
            subtitle: locale.tr('signup_subtitle'),
            child: Padding(
              padding: const EdgeInsets.fromLTRB(24, 20, 24, 24),
              child: Form(
                key: signUpController.formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Reveal(
                      index: 1,
                      child: Row(
                        children: [
                          const Expanded(
                            child: RegisterInfoField(
                              type: RegisterFieldType.firstName,
                            ),
                          ),
                          const SizedBox(width: 12),
                          const Expanded(
                            child: RegisterInfoField(
                              type: RegisterFieldType.lastName,
                            ),
                          ),
                        ],
                      ),
                    ),
                    for (var i = 2; i < types.length; i++)
                      Padding(
                        padding: const EdgeInsets.only(top: 14),
                        child: Reveal(
                          index: i,
                          child: RegisterInfoField(type: types[i]),
                        ),
                      ),
                    const SizedBox(height: 26),
                    Reveal(
                      index: types.length,
                      child: Obx(() {
                        return GeneralAppActionsButton(
                          title: locale.tr('signUp'),
                          loading: signUpController.loadingData.value,
                          width: double.infinity,
                          onTap: () => signUpController.registerUser(),
                        );
                      }),
                    ),
                    const SizedBox(height: 12),
                    Wrap(
                      alignment: WrapAlignment.center,
                      crossAxisAlignment: WrapCrossAlignment.center,
                      children: [
                        Text(
                          locale.tr('already_have_account_hint'),
                          style: context.text.bodyMedium?.copyWith(
                            color: p.inkSoft,
                          ),
                        ),
                        TextButton(
                          onPressed: () => AppNav.off(() => SignInScreen()),
                          child: Text(locale.tr('signIn')),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
