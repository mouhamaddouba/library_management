import 'package:library_management/util/ui/material.dart';
import 'package:get/get.dart';
import 'package:library_management/control/global/user_controller.dart';
import 'package:library_management/util/constants/const_assets.dart';
import 'package:library_management/util/constants/const_controller_tags.dart';
import 'package:library_management/view/home/widget/profile/profile_item.dart';
import 'package:library_management/view/screen/settings/settings_screen.dart';
import 'package:easy_localization/easy_localization.dart' as locale;
import '../../control/home_screens/bookshelf_controller.dart';
import '../../util/motion/count_up.dart';
import '../../util/motion/page_transition.dart';
import '../../util/motion/reveal.dart';
import '../../util/show_dialog.dart';
import '../../util/theme/app_palette.dart';
import '../widget/general/app_sheet.dart';
import '../widget/general/author_avatar.dart';
import '../widget/general/brand_mark.dart';

class ProfileScreen extends StatelessWidget {
  ProfileScreen({super.key});
  final UserController userController = Get.find(tag: kUserControllerTag);

  void _confirmLogout() {
    showAppDialog(
      locale.tr('logout_confirm'),
      caption: locale.tr('logout_caption'),
      icon: Icons.logout_rounded,
      acceptMessage: locale.tr('logout'),
      cancelMessage: locale.tr('cancel'),
      acceptFunction: () {
        Get.back();
        userController.signoutUser();
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    final user = userController.userData?.user;
    final isReader = !(user?.isLibrarian ?? false);
    return ListView(
      physics: const BouncingScrollPhysics(),
      padding: EdgeInsets.only(
        top: MediaQuery.paddingOf(context).top + 20,
        bottom: MediaQuery.paddingOf(context).bottom + 24,
        left: 20,
        right: 20,
      ),
      children: [
        Reveal(
          child: Column(
            children: [
              AuthorAvatar(
                url: user?.image ?? '',
                name: user?.fullName ?? '',
                size: 104,
              ),
              const SizedBox(height: 14),
              Text(user?.fullName ?? '', style: context.text.headlineMedium),
              const SizedBox(height: 2),
              Text(
                user?.email ?? '',
                style: context.text.bodyMedium?.copyWith(color: p.inkSoft),
              ),
              const SizedBox(height: 10),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 5,
                ),
                decoration: BoxDecoration(
                  color: p.accentSoft,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  locale.tr(isReader ? 'role_reader' : 'role_librarian'),
                  style: context.text.labelMedium?.copyWith(color: p.accent),
                ),
              ),
            ],
          ),
        ),
        if (isReader &&
            Get.isRegistered<BookshelfController>(tag: kBookshelfControllerTag))
          Padding(
            padding: const EdgeInsets.only(top: 22),
            child: Reveal(index: 1, child: _ReaderStats()),
          ),
        const SizedBox(height: 22),
        Reveal(
          index: 2,
          child: ProfileGroup(
            children: [
              ProfileItem(
                title: locale.tr('settings'),
                subtitle: locale.tr('settings_subtitle'),
                svgIcon: kSettingsIcon,
                onTap: () => AppNav.to(() => const SettingsScreen()),
              ),
              ProfileItem(
                title: locale.tr('help_center'),
                svgIcon: kHelpIcon,
                onTap: () => _showHelp(),
              ),
              ProfileItem(
                title: locale.tr('about'),
                svgIcon: kInfoIcon,
                onTap: () => _showAbout(),
              ),
            ],
          ),
        ),
        const SizedBox(height: 14),
        Reveal(
          index: 3,
          child: ProfileGroup(
            children: [
              ProfileItem(
                title: locale.tr('logout'),
                svgIcon: kLogOutIcon,
                danger: true,
                onTap: _confirmLogout,
              ),
            ],
          ),
        ),
      ],
    );
  }

  void _showAbout() {
    showAppSheet(
      builder: (context) {
        final p = context.palette;
        return Padding(
          padding: const EdgeInsets.fromLTRB(24, 8, 24, 24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const BrandMark(size: 72),
              const SizedBox(height: 14),
              Text(locale.tr('app_name'), style: context.text.headlineSmall),
              Text('1.0.0', style: context.text.bodySmall),
              const SizedBox(height: 14),
              Text(
                locale.tr('about_text'),
                textAlign: TextAlign.center,
                style: context.text.bodyMedium?.copyWith(color: p.inkSoft),
              ),
            ],
          ),
        );
      },
    );
  }

  void _showHelp() {
    showAppSheet(
      scrollable: true,
      builder: (context) {
        final p = context.palette;
        return Padding(
          padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              SheetTitle(locale.tr('help_center')),
              for (var i = 1; i <= 4; i++)
                Padding(
                  padding: const EdgeInsets.only(bottom: 10),
                  child: Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: p.paper,
                      borderRadius: BorderRadius.circular(18),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          locale.tr('faq_q$i'),
                          style: context.text.titleSmall,
                        ),
                        const SizedBox(height: 4),
                        Text(
                          locale.tr('faq_a$i'),
                          style: context.text.bodySmall,
                        ),
                      ],
                    ),
                  ),
                ),
            ],
          ),
        );
      },
    );
  }
}

class _ReaderStats extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    return GetBuilder<BookshelfController>(
      init: BookshelfController(),
      tag: kBookshelfControllerTag,
      builder: (controller) {
        final items = controller.bookshelfData?.data ?? [];
        final owned = items.where((b) => b.type == 'buy').length;
        final borrowed = items.where((b) => b.type == 'borrow').length;
        final ebooks = items.where((b) => b.book.ebook).length;
        Widget stat(num value, String label) => Expanded(
          child: Column(
            children: [
              CountUp(value: value, style: context.text.headlineSmall),
              Text(label, style: context.text.labelMedium),
            ],
          ),
        );
        return Container(
          padding: const EdgeInsets.symmetric(vertical: 16),
          decoration: BoxDecoration(
            color: p.surface,
            borderRadius: BorderRadius.circular(24),
            border: Border.all(color: p.line),
          ),
          child: Row(
            children: [
              stat(owned, locale.tr('filter_bought')),
              Container(width: 1, height: 34, color: p.line),
              stat(borrowed, locale.tr('filter_borrowed')),
              Container(width: 1, height: 34, color: p.line),
              stat(ebooks, locale.tr('ebooks')),
            ],
          ),
        );
      },
    );
  }
}
