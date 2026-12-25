import 'package:get/get.dart';

enum HomeScreens { home, bookshelf, libraries, profile }

class HomeScreenController extends GetxController {
  HomeScreens currentHomeScreen = HomeScreens.home;

  void changeHomeScreen(HomeScreens newHome) {
    currentHomeScreen = newHome;
    update();
  }
}
