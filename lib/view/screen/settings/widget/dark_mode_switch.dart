import 'package:library_management/util/ui/cupertino.dart';
import 'package:library_management/util/ui/material.dart';
import 'package:get/get.dart';
import '../../../../control/global/theme_controller.dart';
import '../../../../util/constants/const_controller_tags.dart';
import '../../../../util/theme/app_palette.dart';

class DarkModeSwitch extends StatelessWidget {
  DarkModeSwitch({super.key});

  final ThemeController themeController = Get.find(tag: kThemeControllerTag);

  @override
  Widget build(BuildContext context) {
    return CupertinoSwitch(
      value: themeController.themeMode == ThemeMode.dark,
      onChanged: (value) => themeController.changeThemeMode(),
      activeTrackColor: context.palette.primary,
    );
  }
}
