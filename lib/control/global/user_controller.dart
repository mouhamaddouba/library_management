import 'package:get/get.dart';
import 'package:library_management/model/login_model.dart';
import 'package:library_management/view/screen/intro_screen.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../util/motion/page_transition.dart';
import '../../util/constants/const_prefs_keys.dart';

class UserController extends GetxController {
  UserData? userData;
  Future<void> saveUserData(UserData userData) async {
    SharedPreferences preferences = await SharedPreferences.getInstance();
    preferences.setString(kApiTokenKey, userData.accessToken);
    preferences.setString(kUserIdKey, userData.user.id);
    preferences.setString(kFirstNameKey, userData.user.firstName);
    preferences.setString(kLastNameKey, userData.user.lastName);
    preferences.setInt(kAgeKey, userData.user.age);
    preferences.setString(kEmailKey, userData.user.email);
    preferences.setString(kUserRoleKey, userData.user.role);
    preferences.setString(kUserImageKey, userData.user.image);
    if (userData.user.libraryId != null) {
      preferences.setString(kLibraryIdKey, userData.user.libraryId!);
    }
    this.userData = userData;
  }

  Future<void> getUserData() async {
    SharedPreferences preferences = await SharedPreferences.getInstance();
    String accessToken = preferences.getString(kApiTokenKey) ?? '';
    String id = preferences.getString(kUserIdKey) ?? '';
    String firstName = preferences.getString(kFirstNameKey) ?? '';
    String lastName = preferences.getString(kLastNameKey) ?? '';
    int age = preferences.getInt(kAgeKey) ?? 0;
    String email = preferences.getString(kEmailKey) ?? '';
    String role = preferences.getString(kUserRoleKey) ?? '';
    String? libraryId = preferences.getString(kLibraryIdKey);
    String image = preferences.getString(kUserImageKey) ?? '';
    User user = User(
      id: id,
      firstName: firstName,
      lastName: lastName,
      age: age,
      email: email,
      role: role,
      libraryId: libraryId,
      image: image,
    );
    userData = UserData(accessToken: accessToken, user: user);
  }

  /// check if there is a saved user data on device
  /// if an API token exists returns [true]
  /// and if it doesn't exist returns [false]
  Future<bool> checkUserToken() async {
    await getUserData();
    SharedPreferences preferences = await SharedPreferences.getInstance();
    String token = preferences.getString(kApiTokenKey) ?? '';
    if (token != '') {
      /// for later if we use notifications
      // bool sentFcm = preferences.getBool(kSentFcmTokenBoolKey) ?? false;
      // if (!sentFcm) {
      //   getFCMToken(token);
      // }
      return true;
    }
    return false;
  }

  Future<void> signoutUser() async {
    SharedPreferences preferences = await SharedPreferences.getInstance();

    /// remove the account only; keep app settings (theme, language)
    for (final key in [
      kApiTokenKey,
      kUserIdKey,
      kFirstNameKey,
      kLastNameKey,
      kAgeKey,
      kEmailKey,
      kUserRoleKey,
      kLibraryIdKey,
      kUserImageKey,
      kLastOpenedBookKey,
    ]) {
      await preferences.remove(key);
    }
    userData = null;
    AppNav.offAll(() => const IntroScreen());
  }
}
