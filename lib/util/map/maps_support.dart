import 'dart:io';
import 'package:flutter/foundation.dart';

/// Live Google Maps run on Android and iOS. Elsewhere (web without a key,
/// widget tests) the app shows its drawn map preview instead.
bool get liveMapsSupported {
  if (kIsWeb) return false;
  if (Platform.environment.containsKey('FLUTTER_TEST')) return false;
  return Platform.isAndroid || Platform.isIOS;
}

/// Soft, low-contrast map styles matching the paper and night palettes.
const String kMapStyleLight = '''
[
  {"elementType":"geometry","stylers":[{"color":"#efe8dc"}]},
  {"elementType":"labels.text.fill","stylers":[{"color":"#6b6358"}]},
  {"elementType":"labels.text.stroke","stylers":[{"color":"#f7f3ec"}]},
  {"featureType":"poi","stylers":[{"visibility":"off"}]},
  {"featureType":"poi.park","elementType":"geometry","stylers":[{"visibility":"on"},{"color":"#d6e5d2"}]},
  {"featureType":"road","elementType":"geometry","stylers":[{"color":"#fffbf4"}]},
  {"featureType":"road.highway","elementType":"geometry","stylers":[{"color":"#f5e6cf"}]},
  {"featureType":"transit","stylers":[{"visibility":"off"}]},
  {"featureType":"water","elementType":"geometry","stylers":[{"color":"#cfe0de"}]}
]
''';

const String kMapStyleDark = '''
[
  {"elementType":"geometry","stylers":[{"color":"#1d1a17"}]},
  {"elementType":"labels.text.fill","stylers":[{"color":"#b3aa9c"}]},
  {"elementType":"labels.text.stroke","stylers":[{"color":"#141210"}]},
  {"featureType":"poi","stylers":[{"visibility":"off"}]},
  {"featureType":"poi.park","elementType":"geometry","stylers":[{"visibility":"on"},{"color":"#1f2e25"}]},
  {"featureType":"road","elementType":"geometry","stylers":[{"color":"#2c2823"}]},
  {"featureType":"road.highway","elementType":"geometry","stylers":[{"color":"#3a2c1a"}]},
  {"featureType":"transit","stylers":[{"visibility":"off"}]},
  {"featureType":"water","elementType":"geometry","stylers":[{"color":"#1c2b2e"}]}
]
''';
