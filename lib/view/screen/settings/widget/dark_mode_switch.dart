import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../control/global/theme_controller.dart';
import '../../../../util/constants/const_controller_tags.dart';

class DarkModeSwitch extends StatelessWidget {
  DarkModeSwitch({
    Key? key,
  }) : super(key: key);
  final ThemeController themeController = Get.find(
    tag: kThemeControllerTag,
  );

  @override
  Widget build(BuildContext context) {
    return Switch(
      value: themeController.themeMode == ThemeMode.dark,
      onChanged: (value) => themeController.changeThemeMode(),
      inactiveThumbColor: Theme.of(context).disabledColor,
      activeColor: Theme.of(context).colorScheme.secondary,
    );
  }
}
