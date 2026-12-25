import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:library_management/control/global/theme_controller.dart';
import 'package:library_management/util/constants/const_colors.dart';
import 'package:library_management/util/constants/const_controller_tags.dart';
import 'package:library_management/view/splash_screen.dart';
import 'package:flutter/material.dart';
import 'package:easy_localization/easy_localization.dart';

class LibraryApp extends StatelessWidget {
  const LibraryApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GetBuilder<ThemeController>(
        init: ThemeController(),
        tag: kThemeControllerTag,
        builder: (themeController) {
          return GetMaterialApp(
            localizationsDelegates: context.localizationDelegates,
            supportedLocales: context.supportedLocales,
            locale: context.locale,
            debugShowCheckedModeBanner: false,
            builder: (context, widget) {
              return MediaQuery(
                ///Setting font does not change with system font size
                data: MediaQuery.of(context).copyWith(textScaleFactor: 1.0),
                child: widget!,
              );
            },
            home: const SplashScreen(),
            themeMode: themeController.themeMode,
            theme: ThemeData(
              fontFamily: "almarai",
              appBarTheme: const AppBarTheme(
                backgroundColor: kPurpleColor,
              ),
              primaryColor: kPurpleColor,
              focusColor: kPurpleColor,
              canvasColor: kPurpleColor,
              scaffoldBackgroundColor: kFogWhiteColor,
              hintColor: kHintColor,
              cardColor: kWhiteColor,
              shadowColor: kShadowColor,
              textButtonTheme: TextButtonThemeData(
                  style: ButtonStyle(
                foregroundColor: MaterialStateProperty.all(kLightBlackColor),
              )),
              inputDecorationTheme: InputDecorationTheme(
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(14),
                  borderSide: BorderSide(
                    color: Theme.of(context).hintColor,
                    width: 1,
                  ),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(14),
                  borderSide: const BorderSide(
                    color: kPurpleColor,
                    width: 1,
                  ),
                ),
                hintStyle: Theme.of(context).textTheme.bodyText1?.copyWith(
                      color: Theme.of(context).hintColor,
                    ),
              ),
              textTheme: TextTheme(
                
              
                headline1: TextStyle(
                  color: kBlackColor,
                  fontSize: 60.sp,
                  fontWeight: FontWeight.w400,
                ),
                headline2: TextStyle(
                  color: kBlackColor,
                  fontSize: 48.sp,
                  fontWeight: FontWeight.w400,
                ),
                headline3: TextStyle(
                  color: kBlackColor,
                  fontSize: 34.sp,
                  fontWeight: FontWeight.bold,
                ),
                headline4: TextStyle(
                  color: kBlackColor,
                  fontSize: 24.sp,
                  fontWeight: FontWeight.bold,
                ),
                headline5: TextStyle(
                  color: kBlackColor,
                  fontSize: 20.sp,
                  fontWeight: FontWeight.bold,
                ),
                subtitle1: TextStyle(
                  color: kBlackColor,
                  fontSize: 16.sp,
                  fontWeight: FontWeight.bold,
                ),
                subtitle2: TextStyle(
                  color: kBlackColor,
                  fontSize: 14.sp,
                  fontWeight: FontWeight.bold,
                ),
                button: TextStyle(
                  color: kBlackColor,
                  fontSize: 14.sp,
                  fontWeight: FontWeight.bold,
                ),
                bodyText1: TextStyle(
                  color: kBlackColor,
                  fontSize: 16.sp,
                  fontWeight: FontWeight.normal,
                ),
                bodyText2: TextStyle(
                  color: kBlackColor,
                  fontSize: 14.sp,
                  fontWeight: FontWeight.normal,
                ),
                caption: TextStyle(
                  color: kBlackColor,
                  fontSize: 12.sp,
                  fontWeight: FontWeight.normal,
                ),
              ),
              colorScheme:
                  ColorScheme.fromSwatch().copyWith(secondary: kPurpleColor),
            ),

            /// dark theme
            darkTheme: ThemeData(
              fontFamily: "almarai",
              primaryColor: kLightBlackColor,
              focusColor: kLightBlackColor,
              canvasColor: kLightBlackColor,
              scaffoldBackgroundColor: kBlackColor,
              hintColor: kHintColor,
              cardColor: kDarkerGray,
              shadowColor: kShadowColor,
              textButtonTheme: TextButtonThemeData(
                  style: ButtonStyle(
                foregroundColor: MaterialStateProperty.all(kLightBlackColor),
              )),
              inputDecorationTheme: InputDecorationTheme(
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(14),
                  borderSide: BorderSide(
                    color: Theme.of(context).hintColor,
                    width: 1,
                  ),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(14),
                  borderSide: const BorderSide(
                    color: kLightBlackColor,
                    width: 1,
                  ),
                ),
                hintStyle: Theme.of(context).textTheme.bodyText1?.copyWith(
                      color: Theme.of(context).hintColor,
                    ),
              ),
              textTheme: TextTheme(
                headline1: TextStyle(
                  color: kWhiteColor,
                  fontSize: 60.sp,
                  fontWeight: FontWeight.w400,
                ),
                headline2: TextStyle(
                  color: kWhiteColor,
                  fontSize: 48.sp,
                  fontWeight: FontWeight.w400,
                ),
                headline3: TextStyle(
                  color: kWhiteColor,
                  fontSize: 34.sp,
                  fontWeight: FontWeight.bold,
                ),
                headline4: TextStyle(
                  color: kWhiteColor,
                  fontSize: 24.sp,
                  fontWeight: FontWeight.bold,
                ),
                headline5: TextStyle(
                  color: kWhiteColor,
                  fontSize: 20.sp,
                  fontWeight: FontWeight.bold,
                ),
                subtitle1: TextStyle(
                  color: kWhiteColor,
                  fontSize: 16.sp,
                  fontWeight: FontWeight.bold,
                ),
                subtitle2: TextStyle(
                  color: kWhiteColor,
                  fontSize: 14.sp,
                  fontWeight: FontWeight.bold,
                ),
                button: TextStyle(
                  color: kWhiteColor,
                  fontSize: 14.sp,
                  fontWeight: FontWeight.bold,
                ),
                bodyText1: TextStyle(
                  color: kWhiteColor,
                  fontSize: 16.sp,
                  fontWeight: FontWeight.normal,
                ),
                bodyText2: TextStyle(
                  color: kWhiteColor,
                  fontSize: 14.sp,
                  fontWeight: FontWeight.normal,
                ),
                caption: TextStyle(
                  color: kWhiteColor,
                  fontSize: 12.sp,
                  fontWeight: FontWeight.normal,
                ),
              ),
              colorScheme: ColorScheme.fromSwatch()
                  .copyWith(secondary: kLightBlackColor),
            ),
          );
        });
  }
}
