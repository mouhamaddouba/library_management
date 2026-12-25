import 'package:library_management/util/ui/material.dart';
import 'package:get/get.dart';
import 'package:library_management/control/global/theme_controller.dart';
import 'package:library_management/util/constants/const_controller_tags.dart';
import 'package:library_management/util/motion/motion.dart';
import 'package:library_management/util/theme/app_theme.dart';
import 'package:library_management/view/splash_screen.dart';
import 'package:easy_localization/easy_localization.dart';

class LibraryApp extends StatelessWidget {
  const LibraryApp({super.key, this.home});

  /// lets tests start on a given screen
  final Widget? home;

  @override
  Widget build(BuildContext context) {
    return GetBuilder<ThemeController>(
      init: ThemeController(),
      tag: kThemeControllerTag,
      builder: (themeController) {
        return GetMaterialApp(
          title: 'Maktabty',
          localizationsDelegates: context.localizationDelegates,
          supportedLocales: context.supportedLocales,
          locale: context.locale,
          debugShowCheckedModeBanner: false,
          defaultTransition: Transition.cupertino,
          transitionDuration: Motion.page,
          popGesture: true,
          themeMode: themeController.themeMode,
          theme: AppTheme.light(),
          darkTheme: AppTheme.dark(),
          builder: (context, widget) {
            final media = MediaQuery.of(context);
            return MediaQuery(
              /// keep the layout steady with very large system fonts
              data: media.copyWith(
                textScaler: media.textScaler.clamp(
                  minScaleFactor: 1.0,
                  maxScaleFactor: 1.15,
                ),
              ),
              child: widget!,
            );
          },
          home: home ?? const SplashScreen(),
        );
      },
    );
  }
}
