import 'package:library_management/control/global/user_controller.dart';
import 'package:get/get.dart';
import 'package:library_management/util/constants/const_controller_tags.dart';
import 'package:library_management/view/home/home_screen.dart';
import 'package:library_management/view/library/home_screen/librarian_home_screen.dart';
import 'package:library_management/view/screen/intro_screen.dart';
import 'motion/page_transition.dart';

Future<void> initialScreenGetter() async {
  final UserController userController = Get.find(tag: kUserControllerTag);
  if (await userController.checkUserToken()) {
    if (userController.userData!.user.role.toLowerCase() == 'user') {
      AppNav.offAll(() => const HomeScreen());
    } else {
      AppNav.offAll(() => const LibrarianHomeScreen());
    }
  } else {
    AppNav.offAll(() => const IntroScreen());
  }
}
