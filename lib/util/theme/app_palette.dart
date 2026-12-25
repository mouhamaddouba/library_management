import 'package:library_management/util/ui/material.dart';
import '../constants/const_colors.dart';

/// Colours of the reading room, resolved for the current theme mode.
@immutable
class AppPalette extends ThemeExtension<AppPalette> {
  const AppPalette({
    required this.paper,
    required this.surface,
    required this.surfaceAlt,
    required this.ink,
    required this.inkSoft,
    required this.inkFaint,
    required this.line,
    required this.primary,
    required this.primarySoft,
    required this.onPrimary,
    required this.accent,
    required this.accentSoft,
    required this.rose,
    required this.roseSoft,
    required this.shadow,
    required this.isDark,
  });

  final Color paper;
  final Color surface;
  final Color surfaceAlt;
  final Color ink;
  final Color inkSoft;
  final Color inkFaint;
  final Color line;
  final Color primary;
  final Color primarySoft;
  final Color onPrimary;
  final Color accent;
  final Color accentSoft;
  final Color rose;
  final Color roseSoft;
  final Color shadow;
  final bool isDark;

  static const AppPalette light = AppPalette(
    paper: kPaperColor,
    surface: kSurfaceColor,
    surfaceAlt: kSurfaceAltColor,
    ink: kInkColor,
    inkSoft: kInkSoftColor,
    inkFaint: kInkFaintColor,
    line: kLineColor,
    primary: kLibraryGreenColor,
    primarySoft: kLibraryGreenSoftColor,
    onPrimary: kSurfaceColor,
    accent: kBrassColor,
    accentSoft: kBrassSoftColor,
    rose: kRoseColor,
    roseSoft: kRoseSoftColor,
    shadow: Color(0x1F3A2A18),
    isDark: false,
  );

  static const AppPalette dark = AppPalette(
    paper: kNightPaperColor,
    surface: kNightSurfaceColor,
    surfaceAlt: kNightSurfaceAltColor,
    ink: kNightInkColor,
    inkSoft: kNightInkSoftColor,
    inkFaint: kNightInkFaintColor,
    line: kNightLineColor,
    primary: kNightGreenColor,
    primarySoft: kNightGreenSoftColor,
    onPrimary: Color(0xFF0F1A15),
    accent: kLampColor,
    accentSoft: kLampSoftColor,
    rose: kNightRoseColor,
    roseSoft: kNightRoseSoftColor,
    shadow: Color(0x66000000),
    isDark: true,
  );

  /// Soft, layered shadow used under floating cards.
  List<BoxShadow> get softShadow => [
    BoxShadow(
      color: shadow,
      blurRadius: 28,
      offset: const Offset(0, 14),
      spreadRadius: -10,
    ),
    BoxShadow(
      color: shadow.withValues(alpha: shadow.a * 0.5),
      blurRadius: 6,
      offset: const Offset(0, 2),
      spreadRadius: -2,
    ),
  ];

  @override
  AppPalette copyWith({Color? primary, Color? accent}) {
    return AppPalette(
      paper: paper,
      surface: surface,
      surfaceAlt: surfaceAlt,
      ink: ink,
      inkSoft: inkSoft,
      inkFaint: inkFaint,
      line: line,
      primary: primary ?? this.primary,
      primarySoft: primarySoft,
      onPrimary: onPrimary,
      accent: accent ?? this.accent,
      accentSoft: accentSoft,
      rose: rose,
      roseSoft: roseSoft,
      shadow: shadow,
      isDark: isDark,
    );
  }

  @override
  AppPalette lerp(AppPalette? other, double t) {
    if (other == null) return this;
    return AppPalette(
      paper: Color.lerp(paper, other.paper, t)!,
      surface: Color.lerp(surface, other.surface, t)!,
      surfaceAlt: Color.lerp(surfaceAlt, other.surfaceAlt, t)!,
      ink: Color.lerp(ink, other.ink, t)!,
      inkSoft: Color.lerp(inkSoft, other.inkSoft, t)!,
      inkFaint: Color.lerp(inkFaint, other.inkFaint, t)!,
      line: Color.lerp(line, other.line, t)!,
      primary: Color.lerp(primary, other.primary, t)!,
      primarySoft: Color.lerp(primarySoft, other.primarySoft, t)!,
      onPrimary: Color.lerp(onPrimary, other.onPrimary, t)!,
      accent: Color.lerp(accent, other.accent, t)!,
      accentSoft: Color.lerp(accentSoft, other.accentSoft, t)!,
      rose: Color.lerp(rose, other.rose, t)!,
      roseSoft: Color.lerp(roseSoft, other.roseSoft, t)!,
      shadow: Color.lerp(shadow, other.shadow, t)!,
      isDark: t < 0.5 ? isDark : other.isDark,
    );
  }
}

extension AppPaletteContext on BuildContext {
  AppPalette get palette =>
      Theme.of(this).extension<AppPalette>() ?? AppPalette.light;

  TextTheme get text => Theme.of(this).textTheme;
}
