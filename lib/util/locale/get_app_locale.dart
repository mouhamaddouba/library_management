import 'package:shared_preferences/shared_preferences.dart';
import '../constants/const_prefs_keys.dart';

/// get last used locale when app opened
Future<String?> getAppLocale() async {
  SharedPreferences preferences = await SharedPreferences.getInstance();
  return preferences.getString(kSavedAppLocaleKey);
}
