import 'package:library_management/util/ui/material.dart';
import 'package:easy_localization/easy_localization.dart' as locale;
import 'package:get/get.dart';
import 'package:library_management/control/signup_signin/login_controller.dart';
import 'package:library_management/control/signup_signin/signup_controller.dart';
import 'package:library_management/view/signup_signin/signup_screen.dart';
import 'package:library_management/view/widget/general/general_app_actions_button.dart';
import 'package:library_management/view/widget/general/secondary_appbar.dart';
import '../../util/api/api_links.dart';
import '../../util/constants/const_controller_tags.dart';
import '../../util/login_register/login_fields_validator.dart';
import '../../util/motion/page_transition.dart';
import '../../util/motion/pressable.dart';
import '../../util/motion/reveal.dart';
import '../../util/show_toast.dart';
import '../../util/theme/app_palette.dart';
import '../widget/general/app_text_field.dart';

class SignInScreen extends StatelessWidget {
  SignInScreen({super.key});
  final LoginController loginController = Get.put(
    LoginController(),
    tag: kLoginControllerTag,
  );

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          child: SecondaryAppBar(
            title: locale.tr('welcome_back'),
            subtitle: locale.tr('signin_subtitle'),
            child: Padding(
              padding: const EdgeInsets.fromLTRB(24, 24, 24, 24),
              child: Form(
                key: loginController.formKey,
                child: AutofillGroup(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Reveal(
                        index: 1,
                        child: AppTextField(
                          controller: loginController.emailController,
                          label: locale.tr('email'),
                          icon: Icons.alternate_email_rounded,
                          keyboardType: TextInputType.emailAddress,
                          textInputAction: TextInputAction.next,
                          autofillHints: const [AutofillHints.email],
                          validator: (text) => validateLoginForms(
                            RegisterFieldType.email,
                            text ?? '',
                          ),
                        ),
                      ),
                      const SizedBox(height: 16),
                      Reveal(
                        index: 2,
                        child: AppTextField(
                          controller: loginController.passwordController,
                          label: locale.tr('password'),
                          icon: Icons.lock_outline_rounded,
                          isPassword: true,
                          textInputAction: TextInputAction.done,
                          autofillHints: const [AutofillHints.password],
                          onSubmitted: (_) => loginController.loginUser(),
                          validator: (text) => validateLoginForms(
                            RegisterFieldType.password,
                            text ?? '',
                          ),
                        ),
                      ),
                      Align(
                        alignment: AlignmentDirectional.centerEnd,
                        child: TextButton(
                          onPressed: () =>
                              showAppToast(locale.tr('forgot_password_hint')),
                          child: Text('${locale.tr('forget_password')}?'),
                        ),
                      ),
                      const SizedBox(height: 8),
                      Reveal(
                        index: 3,
                        child: Hero(
                          tag: 'signInButton',
                          child: Obx(() {
                            return GeneralAppActionsButton(
                              title: locale.tr('signIn'),
                              loading: loginController.loadingData.value,
                              onTap: () => loginController.loginUser(),
                              width: double.infinity,
                            );
                          }),
                        ),
                      ),
                      const SizedBox(height: 18),
                      Reveal(
                        index: 4,
                        child: Wrap(
                          alignment: WrapAlignment.center,
                          crossAxisAlignment: WrapCrossAlignment.center,
                          children: [
                            Text(
                              "${locale.tr('no_account_hint')}?",
                              style: context.text.bodyMedium?.copyWith(
                                color: p.inkSoft,
                              ),
                            ),
                            TextButton(
                              onPressed: () => AppNav.off(() => SignUpScreen()),
                              child: Text(locale.tr('signUp')),
                            ),
                          ],
                        ),
                      ),
                      if (ApiLinks.useMockApi) ...[
                        const SizedBox(height: 18),
                        Reveal(
                          index: 5,
                          child: _DemoAccounts(controller: loginController),
                        ),
                      ],
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// Card offering the demo accounts of the bundled server.
class _DemoAccounts extends StatelessWidget {
  const _DemoAccounts({required this.controller});

  final LoginController controller;

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    Widget chip(String label, IconData icon, bool librarian) => Expanded(
      child: Pressable(
        onTap: () {
          controller.fillDemoAccount(librarian: librarian);
          showAppToast(locale.tr('demo_filled'), tone: ToastTone.success);
        },
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 14),
          decoration: BoxDecoration(
            color: p.surface,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: p.line),
          ),
          child: Column(
            children: [
              Icon(icon, color: p.primary, size: 22),
              const SizedBox(height: 6),
              Text(label, style: context.text.labelLarge),
            ],
          ),
        ),
      ),
    );

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: p.accentSoft.withValues(alpha: p.isDark ? 0.6 : 0.7),
        borderRadius: BorderRadius.circular(22),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.auto_awesome_rounded, size: 18, color: p.accent),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  locale.tr('try_demo'),
                  style: context.text.titleSmall,
                ),
              ),
            ],
          ),
          const SizedBox(height: 4),
          Text(locale.tr('try_demo_hint'), style: context.text.bodySmall),
          const SizedBox(height: 12),
          Row(
            children: [
              chip(locale.tr('demo_reader'), Icons.menu_book_rounded, false),
              const SizedBox(width: 10),
              chip(
                locale.tr('demo_librarian'),
                Icons.local_library_rounded,
                true,
              ),
            ],
          ),
        ],
      ),
    );
  }
}
