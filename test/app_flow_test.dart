import 'package:easy_localization/easy_localization.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:library_management/control/global/user_controller.dart';
import 'package:library_management/library_app.dart';
import 'package:library_management/util/api/mock/mock_interceptor.dart';
import 'package:library_management/util/constants/const_controller_tags.dart';
import 'package:library_management/util/constants/const_locales.dart';
import 'package:library_management/util/ui/material.dart';
import 'package:library_management/view/book_details/book_details_screen.dart';
import 'package:library_management/view/home/home_screen.dart';
import 'package:library_management/view/library/home_screen/librarian_home_screen.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Runs the real app against the bundled demo server.
Future<void> pumpApp(WidgetTester tester) async {
  tester.view.physicalSize = const Size(1170, 2532);
  tester.view.devicePixelRatio = 3;
  addTearDown(tester.view.reset);
  await tester.pumpWidget(
    EasyLocalization(
      supportedLocales: const [kArabicLocale, kEnglishLocale, kGermanLocale],
      path: 'assets/locales',
      fallbackLocale: kEnglishLocale,
      startLocale: kEnglishLocale,
      saveLocale: false,
      useOnlyLangCode: true,
      child: ScreenUtilInit(
        designSize: const Size(375, 812),
        builder: (context, _) => const LibraryApp(),
      ),
    ),
  );
}

Future<void> settle(WidgetTester tester, [int ms = 1600]) async {
  for (var i = 0; i < ms ~/ 50; i++) {
    await tester.pump(const Duration(milliseconds: 50));
  }
}

Future<void> signIn(WidgetTester tester, {required bool librarian}) async {
  await tester.runAsync(() async {
    await pumpApp(tester);
    await Future<void>.delayed(const Duration(milliseconds: 300));
  });
  await settle(tester, 2600); // splash -> intro
  await tester.tap(find.text('Sign in').first);
  await settle(tester);
  await tester.ensureVisible(find.text(librarian ? 'Librarian' : 'Reader'));
  await tester.tap(find.text(librarian ? 'Librarian' : 'Reader'));
  await settle(tester, 400);
  await tester.tap(find.text('Sign in').last);
  await tester.runAsync(
    () => Future<void>.delayed(const Duration(milliseconds: 300)),
  );
  await settle(tester, 2000);
}

void main() {
  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    MockApiInterceptor.minLatency = 0;
    MockApiInterceptor.maxLatency = 0;
    MockApiInterceptor.instance.database.reset();
    await EasyLocalization.ensureInitialized();
    Get.reset();
    Get.put(UserController(), tag: kUserControllerTag, permanent: true);
  });

  testWidgets('a reader signs in, opens a book and borrows it', (tester) async {
    await signIn(tester, librarian: false);
    expect(find.byType(HomeScreen), findsOneWidget);
    await tester.runAsync(
      () => Future<void>.delayed(const Duration(milliseconds: 300)),
    );
    await settle(tester);
    expect(find.text('Recently added'), findsOneWidget);

    // open a book from the latest list
    final row = find.text('Crime and Punishment');
    await tester.dragUntilVisible(
      row,
      find.byType(CustomScrollView).first,
      const Offset(0, -250),
    );
    await settle(tester, 600);
    await tester.tap(row.first);
    await settle(tester, 1500);
    expect(find.byType(BookDetailsScreen), findsOneWidget);

    await tester.tap(find.text('Borrow'));
    await settle(tester, 900);
    await tester.tap(find.text('Pay and continue'));
    await tester.runAsync(
      () => Future<void>.delayed(const Duration(milliseconds: 300)),
    );
    await settle(tester, 1500);
    expect(find.text('The book is on your shelf'), findsOneWidget);
  });

  testWidgets('a librarian signs in and sees the statistics', (tester) async {
    await signIn(tester, librarian: true);
    expect(find.byType(LibrarianHomeScreen), findsOneWidget);
    await tester.runAsync(
      () => Future<void>.delayed(const Duration(milliseconds: 300)),
    );
    await settle(tester, 2000);
    expect(find.text('Al-Shahba Library'), findsWidgets);
  });
}
