import 'package:library_management/control/global/user_controller.dart';
import 'package:get/get.dart';
import 'package:library_management/util/constants/const_controller_tags.dart';
import 'package:library_management/view/home/home_screen.dart';
import 'package:library_management/view/library/home_screen/librarian_home_screen.dart';
import 'package:library_management/view/screen/intro_screen.dart';

Future<void> initialScreenGetter() async {
  final UserController userController = Get.find(tag: kUserControllerTag);
  if (await userController.checkUserToken()) {
    if (userController.userData!.user.role.toLowerCase() == 'user') {
      Get.offAll(() => const HomeScreen());
    } else {
      Get.offAll(() => const LibrarianHomeScreen());
    }
  } else {
    Get.offAll(() => const IntroScreen());
  }
}
