import 'package:shared_preferences/shared_preferences.dart';
import '../constants/const_prefs_keys.dart';

/// save current locale for next open usage
/// not used yet
/// testing saving locale from package
Future<void> saveAppLocale(String localeName) async {
  SharedPreferences preferences = await SharedPreferences.getInstance();
  preferences.setString(kSavedAppLocaleKey, localeName);
}
