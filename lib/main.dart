import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/foundation.dart';
import 'package:library_management/util/ui/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:library_management/control/global/user_controller.dart';
import 'package:library_management/util/api/api_links.dart';
import 'package:library_management/util/constants/const_controller_tags.dart';
import 'package:library_management/util/constants/const_locales.dart';
import 'library_app.dart';
import 'package:get/get.dart';
import 'package:firebase_core/firebase_core.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await EasyLocalization.ensureInitialized();

  /// Firebase is only needed to upload covers and PDFs to the real server.
  if (!ApiLinks.useMockApi) {
    try {
      await Firebase.initializeApp();
    } catch (exception) {
      if (kDebugMode) debugPrint('Firebase not available: $exception');
    }
  }

  SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge);
  Get.put(UserController(), tag: kUserControllerTag, permanent: true);
  runApp(
    EasyLocalization(
      supportedLocales: const [kArabicLocale, kEnglishLocale, kGermanLocale],
      path: 'assets/locales',
      fallbackLocale: const Locale('en'),
      saveLocale: true,
      useOnlyLangCode: true,
      child: ScreenUtilInit(
        designSize: const Size(375, 812),
        minTextAdapt: true,
        splitScreenMode: true,
        builder: (context, widget) {
          return const LibraryApp();
        },
      ),
    ),
  );
}
