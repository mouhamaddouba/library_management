import 'package:flutter/material.dart';
import 'package:easy_localization/easy_localization.dart' as locale;
import 'package:library_management/util/locale/select_lang_dialog.dart';
import 'package:library_management/view/screen/settings/widget/settings_item.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(locale.tr('settings')),
      ),
      body: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        child: Column(
          children: [
            SettingsItem(
              icon: Icons.language,
              title: locale.tr('language'),
              hasSwitch: false,
              onTap: selectLangDialog,
            ),
            SettingsItem(
              icon: Icons.dark_mode,
              title: locale.tr('dark_mode'),
              hasSwitch: true,
            ),
          ],
        ),
      ),
    );
  }
}
