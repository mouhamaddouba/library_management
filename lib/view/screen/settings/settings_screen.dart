import 'package:library_management/util/ui/material.dart';
import 'package:get/get.dart';
import 'package:easy_localization/easy_localization.dart' as locale;
import 'package:library_management/util/locale/select_lang_dialog.dart';
import '../../../control/global/theme_controller.dart';
import '../../../util/constants/const_controller_tags.dart';
import '../../../util/motion/reveal.dart';
import '../../home/widget/profile/profile_item.dart';
import '../../widget/general/secondary_appbar.dart';
import 'widget/dark_mode_switch.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final languages = {'ar': 'العربية', 'en': 'English', 'de': 'Deutsch'};
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          child: SecondaryAppBar(
            title: locale.tr('settings'),
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20, 20, 20, 24),
              child: Column(
                children: [
                  Reveal(
                    index: 1,
                    child: ProfileGroup(
                      children: [
                        ProfileItem(
                          icon: Icons.translate_rounded,
                          title: locale.tr('language'),
                          subtitle: languages[context.locale.languageCode],
                          onTap: selectLangDialog,
                        ),
                        GetBuilder<ThemeController>(
                          tag: kThemeControllerTag,
                          builder: (theme) => ProfileItem(
                            icon: theme.themeMode == ThemeMode.dark
                                ? Icons.dark_mode_rounded
                                : Icons.light_mode_rounded,
                            title: locale.tr('dark_mode'),
                            subtitle: locale.tr(
                              theme.themeMode == ThemeMode.dark
                                  ? 'theme_night'
                                  : 'theme_day',
                            ),
                            onTap: theme.changeThemeMode,
                            trailing: DarkModeSwitch(),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
