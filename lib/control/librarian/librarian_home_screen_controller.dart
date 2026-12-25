import 'package:get/get.dart';

enum LibrarianHomeScreens { statistics, myBooks, checklist, profile }

class LibrarianHomeController extends GetxController {
  LibrarianHomeScreens currentHomeScreen = LibrarianHomeScreens.statistics;

  void changeHomeScreen(LibrarianHomeScreens newHome) {
    currentHomeScreen = newHome;
    update();
  }
}
