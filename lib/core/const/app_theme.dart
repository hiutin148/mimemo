import 'package:material_ui/material_ui.dart';

import 'package:mimemo/core/const/app_colors.dart';

class AppTheme {
  static ThemeData of(AppColorSet c, {bool dark = false}) {
    final brightness = dark ? Brightness.dark : Brightness.light;
    final onAccent =
        ThemeData.estimateBrightnessForColor(c.accent) == Brightness.dark
        ? Colors.white
        : c.ink;

    final scheme = ColorScheme(
      brightness: brightness,
      primary: c.accent,
      onPrimary: onAccent,
      secondary: c.motif,
      onSecondary: c.ink,
      surface: c.background,
      onSurface: c.ink,
      onSurfaceVariant: c.muted,
      surfaceContainer: c.surface,
      surfaceContainerHigh: c.raised,
      outline: c.line,
      outlineVariant: c.line,
      error: const Color(0xFFB3261E),
      onError: Colors.white,
    );

    return ThemeData(
      useMaterial3: true,
      colorScheme: scheme,
      scaffoldBackgroundColor: c.background,
      appBarTheme: AppBarTheme(
        iconTheme: IconThemeData(
          color: c.ink,
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ButtonStyle(
          minimumSize: const WidgetStatePropertyAll(Size.zero),
          backgroundColor: WidgetStatePropertyAll(c.ink),
          padding: const WidgetStatePropertyAll(
            EdgeInsets.symmetric(vertical: 18, horizontal: 20),
          ),
        ),
      ),
      iconTheme: IconThemeData(
        color: c.ink,
      ),
      extensions: [
        AppColorsExtension(note: c.note, motif: c.motif),
        AppColorSetExtension(colorSet: c),
      ],
    );
  }
}

class AppColorSetExtension extends ThemeExtension<AppColorSetExtension> {
  new({required this.colorSet});

  final AppColorSet colorSet;

  @override
  ThemeExtension<AppColorSetExtension> copyWith({AppColorSet? colorSet}) {
    return AppColorSetExtension(colorSet: colorSet ?? this.colorSet);
  }

  @override
  ThemeExtension<AppColorSetExtension> lerp(
    AppColorSetExtension? other,
    double t,
  ) {
    if (other == null) return this;
    return AppColorSetExtension(
      colorSet: AppColorSet(
        background: Color.lerp(
          colorSet.background,
          other.colorSet.background,
          t,
        )!,
        ink: Color.lerp(colorSet.ink, other.colorSet.ink, t)!,
        muted: Color.lerp(colorSet.muted, other.colorSet.muted, t)!,
        surface: Color.lerp(colorSet.surface, other.colorSet.surface, t)!,
        raised: Color.lerp(colorSet.raised, other.colorSet.raised, t)!,
        accent: Color.lerp(colorSet.accent, other.colorSet.accent, t)!,
        motif: Color.lerp(colorSet.motif, other.colorSet.motif, t)!,
        note: Color.lerp(colorSet.note, other.colorSet.note, t)!,
        line: Color.lerp(colorSet.line, other.colorSet.line, t)!,
      ),
    );
  }
}

class AppColorsExtension extends ThemeExtension<AppColorsExtension> {
  const new({required this.note, required this.motif});

  final Color note;
  final Color motif;

  @override
  AppColorsExtension copyWith({Color? note, Color? motif}) =>
      AppColorsExtension(note: note ?? this.note, motif: motif ?? this.motif);

  @override
  AppColorsExtension lerp(AppColorsExtension? other, double t) {
    if (other == null) return this;
    return AppColorsExtension(
      note: Color.lerp(note, other.note, t)!,
      motif: Color.lerp(motif, other.motif, t)!,
    );
  }
}
