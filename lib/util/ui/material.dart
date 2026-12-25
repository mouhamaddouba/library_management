// Single entry point for Flutter's material library.
//
// Flutter 3.47 moved Material into the separate `material_ui` package and
// deprecated `package:flutter/material.dart`. GetX, easy_localization,
// pdfx and the map plugin still build on the Flutter copy, and the two
// copies have different types (ThemeData, routes, ...), so the app keeps the
// Flutter copy until those packages move. Importing it once here keeps that
// decision in one place.
// ignore: deprecated_member_use
export 'package:flutter/material.dart';
