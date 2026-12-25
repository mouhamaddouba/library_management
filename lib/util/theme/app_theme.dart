import 'package:library_management/util/ui/cupertino.dart';
import 'package:library_management/util/ui/material.dart';
import 'package:flutter/services.dart';
import 'app_palette.dart';

/// Body font (Arabic + Latin), bundled in assets/fonts/almarai.
const String kBodyFont = 'almarai';

/// Display font for titles: a classic book serif (Arabic + Latin).
const String kDisplayFont = 'amiri';

class AppTheme {
  AppTheme._();

  static ThemeData light() => _build(AppPalette.light);

  static ThemeData dark() => _build(AppPalette.dark);

  static TextTheme _textTheme(AppPalette p) {
    TextStyle display(double size, {FontWeight weight = FontWeight.w700}) =>
        TextStyle(
          fontFamily: kDisplayFont,
          fontSize: size,
          fontWeight: weight,
          color: p.ink,
          height: 1.3,
          letterSpacing: -0.2,
        );
    TextStyle body(
      double size,
      FontWeight weight, {
      Color? color,
      double height = 1.45,
      double spacing = 0,
    }) => TextStyle(
      fontFamily: kBodyFont,
      fontSize: size,
      fontWeight: weight,
      color: color ?? p.ink,
      height: height,
      letterSpacing: spacing,
    );

    return TextTheme(
      displayLarge: display(52),
      displayMedium: display(42),
      displaySmall: display(34),
      headlineLarge: display(30),
      headlineMedium: display(26),
      headlineSmall: display(22),
      titleLarge: body(18, FontWeight.w800),
      titleMedium: body(16, FontWeight.w700),
      titleSmall: body(14, FontWeight.w700),
      bodyLarge: body(16, FontWeight.w400, height: 1.65),
      bodyMedium: body(14, FontWeight.w400, height: 1.6),
      bodySmall: body(12, FontWeight.w400, color: p.inkSoft, height: 1.5),
      labelLarge: body(14, FontWeight.w700),
      labelMedium: body(12, FontWeight.w700, color: p.inkSoft),
      labelSmall: body(11, FontWeight.w700, color: p.inkSoft, spacing: 0.4),
    );
  }

  static ThemeData _build(AppPalette p) {
    final textTheme = _textTheme(p);
    final scheme = ColorScheme(
      brightness: p.isDark ? Brightness.dark : Brightness.light,
      primary: p.primary,
      onPrimary: p.onPrimary,
      primaryContainer: p.primarySoft,
      onPrimaryContainer: p.ink,
      secondary: p.accent,
      onSecondary: p.onPrimary,
      secondaryContainer: p.accentSoft,
      onSecondaryContainer: p.ink,
      error: p.rose,
      onError: p.onPrimary,
      errorContainer: p.roseSoft,
      onErrorContainer: p.ink,
      surface: p.surface,
      onSurface: p.ink,
      onSurfaceVariant: p.inkSoft,
      surfaceContainerLowest: p.paper,
      surfaceContainerLow: p.surface,
      surfaceContainer: p.surface,
      surfaceContainerHigh: p.surfaceAlt,
      surfaceContainerHighest: p.surfaceAlt,
      outline: p.line,
      outlineVariant: p.line,
      shadow: p.shadow,
      scrim: Colors.black,
      inverseSurface: p.ink,
      onInverseSurface: p.paper,
      inversePrimary: p.primarySoft,
    );

    final fieldRadius = BorderRadius.circular(18);

    return ThemeData(
      useMaterial3: true,
      brightness: scheme.brightness,
      colorScheme: scheme,
      fontFamily: kBodyFont,
      textTheme: textTheme,
      primaryColor: p.primary,
      scaffoldBackgroundColor: p.paper,
      canvasColor: p.paper,
      cardColor: p.surface,
      hintColor: p.inkFaint,
      dividerColor: p.line,
      shadowColor: p.shadow,
      focusColor: p.primary,
      splashFactory: NoSplash.splashFactory,
      highlightColor: Colors.transparent,
      splashColor: Colors.transparent,
      hoverColor: p.primary.withValues(alpha: 0.04),
      extensions: [p],
      cupertinoOverrideTheme: CupertinoThemeData(primaryColor: p.primary),
      pageTransitionsTheme: const PageTransitionsTheme(
        builders: {
          TargetPlatform.android: CupertinoPageTransitionsBuilder(),
          TargetPlatform.iOS: CupertinoPageTransitionsBuilder(),
        },
      ),
      appBarTheme: AppBarTheme(
        backgroundColor: Colors.transparent,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        scrolledUnderElevation: 0,
        foregroundColor: p.ink,
        centerTitle: true,
        titleTextStyle: textTheme.titleMedium,
        systemOverlayStyle: p.isDark
            ? SystemUiOverlayStyle.light.copyWith(
                statusBarColor: Colors.transparent,
              )
            : SystemUiOverlayStyle.dark.copyWith(
                statusBarColor: Colors.transparent,
              ),
      ),
      iconTheme: IconThemeData(color: p.ink, size: 22),
      dividerTheme: DividerThemeData(color: p.line, thickness: 1, space: 1),
      textSelectionTheme: TextSelectionThemeData(
        cursorColor: p.primary,
        selectionColor: p.primary.withValues(alpha: 0.18),
        selectionHandleColor: p.primary,
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: p.surface,
        isDense: false,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 18,
          vertical: 18,
        ),
        hintStyle: textTheme.bodyMedium?.copyWith(color: p.inkFaint),
        labelStyle: textTheme.bodyMedium?.copyWith(color: p.inkSoft),
        floatingLabelStyle: textTheme.labelMedium?.copyWith(
          color: p.primary,
          fontSize: 13,
        ),
        errorStyle: textTheme.bodySmall?.copyWith(color: p.rose),
        prefixIconColor: p.inkFaint,
        suffixIconColor: p.inkSoft,
        border: OutlineInputBorder(
          borderRadius: fieldRadius,
          borderSide: BorderSide(color: p.line),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: fieldRadius,
          borderSide: BorderSide(color: p.line),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: fieldRadius,
          borderSide: BorderSide(color: p.primary, width: 1.4),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: fieldRadius,
          borderSide: BorderSide(color: p.rose),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: fieldRadius,
          borderSide: BorderSide(color: p.rose, width: 1.4),
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: ButtonStyle(
          foregroundColor: WidgetStatePropertyAll(p.primary),
          textStyle: WidgetStatePropertyAll(textTheme.labelLarge),
          overlayColor: const WidgetStatePropertyAll(Colors.transparent),
        ),
      ),
      switchTheme: SwitchThemeData(
        thumbColor: WidgetStateProperty.resolveWith(
          (states) =>
              states.contains(WidgetState.selected) ? p.onPrimary : p.surface,
        ),
        trackColor: WidgetStateProperty.resolveWith(
          (states) =>
              states.contains(WidgetState.selected) ? p.primary : p.surfaceAlt,
        ),
        trackOutlineColor: WidgetStatePropertyAll(p.line),
      ),
      progressIndicatorTheme: ProgressIndicatorThemeData(
        color: p.primary,
        linearTrackColor: p.surfaceAlt,
        circularTrackColor: p.surfaceAlt,
      ),
      bottomSheetTheme: const BottomSheetThemeData(
        backgroundColor: Colors.transparent,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
      ),
      dialogTheme: DialogThemeData(
        backgroundColor: p.surface,
        surfaceTintColor: Colors.transparent,
      ),
      datePickerTheme: DatePickerThemeData(
        backgroundColor: p.surface,
        surfaceTintColor: Colors.transparent,
        headerBackgroundColor: p.primary,
        headerForegroundColor: p.onPrimary,
      ),
    );
  }
}
