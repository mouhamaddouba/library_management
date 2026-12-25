import 'package:library_management/util/ui/material.dart';
import 'package:get/get.dart';
import 'package:library_management/util/constants/const_prefs_keys.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ThemeController extends GetxController {
  ThemeMode themeMode = ThemeMode.system;

  Future<void> changeThemeMode() async {
    late bool darkModeActive;

    if (themeMode == ThemeMode.light) {
      themeMode = ThemeMode.dark;
      darkModeActive = true;
    } else if (themeMode == ThemeMode.dark) {
      themeMode = ThemeMode.light;
      darkModeActive = false;
    } else {
      darkModeActive = true;
      themeMode = ThemeMode.dark;
    }
    update();
    SharedPreferences preferences = await SharedPreferences.getInstance();
    preferences.setBool(kIsDarkModeActiveKey, darkModeActive);
  }

  void getInitialThemeMode() async {
    SharedPreferences preferences = await SharedPreferences.getInstance();
    bool isDarkModeActive = preferences.getBool(kIsDarkModeActiveKey) ?? false;
    if (isDarkModeActive) {
      themeMode = ThemeMode.dark;
    } else {
      themeMode = ThemeMode.light;
    }
    update();
  }

  @override
  void onInit() {
    getInitialThemeMode();
    super.onInit();
  }
}
