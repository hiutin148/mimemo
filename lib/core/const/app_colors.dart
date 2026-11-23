import 'package:material_ui/material_ui.dart';

abstract final class AppColors {
  static const Color surface = Color(0XFF181C14);
  static const Color primary = Color(0XFF3C3D37);
  static const Color secondary = Color(0XFF697565);

  // Basic colors
  static const Color purple = Color(0XFF6a4c93);
  static const Color red = Color(0XFFff595e);
  static const Color orange = Color(0XFFf77f00);
  static const Color yellow = Color(0XFFffca3a);
  static const Color green = Color(0XFF8ac926);
  static const Color blue = Color(0XFF1982c4);

  // AQI Basics for Ozone and Particle Pollution Colors
  static const Color airGood = Color(0XFF1DCFFF);
  static const Color airModerate = Color(0XFF43D357);
  static const Color airPoor = Color(0XFFFDB80D);
  static const Color airUnhealthy = Color(0XFFE9365A);
  static const Color airVeryUnhealthy = Color(0XFFA829D4);
  static const Color airHazardous = Color(0XFF6A0AFF);

  // Common color
  static const Color cardBackground = Colors.white12;
  static const Color whiteBorderColor = Colors.white54;
  static const Color blackBorderColor = Colors.black26;

  static MaterialColor createMaterialColor(Color color) {
    final strengths = <double>[.05];
    final swatch = <int, Color>{};
    final r = color.r;
    final g = color.g;
    final b = color.b;

    for (var i = 1; i < 10; i++) {
      strengths.add(0.1 * i);
    }
    for (final strength in strengths) {
      final ds = 0.5 - strength;
      swatch[(strength * 1000).round()] = Color.from(
        alpha: 1,
        red: r + ((ds < 0 ? r : (255 - r)) * ds).round(),
        green: g + ((ds < 0 ? g : (255 - g)) * ds).round(),
        blue: b + ((ds < 0 ? b : (255 - b)) * ds).round(),
      );
    }
    return MaterialColor(color.toARGB32(), swatch);
  }

  // ── Palette 0 ──
  static const Color palette0Background = Color(0xFFF7CE46);
  static const Color palette0Ink = Color(0xFF292B22);
  static const Color palette0Muted = Color(0xFF6F6130);
  static const Color palette0Surface = Color(0xFFFFE8A0);
  static const Color palette0Raised = Color(0xFFFFF6D6);
  static const Color palette0Accent = Color(0xFFE2603F);
  static const Color palette0Motif = Color(0xFFE2603F);
  static const Color palette0Note = Color(0xFFF9F0DA);
  static const Color palette0Line = Color(0xFFD2A933);

  // ── Palette 1 ──
  static const Color palette1Background = Color(0xFFDEDCCD);
  static const Color palette1Ink = Color(0xFF303F37);
  static const Color palette1Muted = Color(0xFF626C61);
  static const Color palette1Surface = Color(0xFFEEEEE3);
  static const Color palette1Raised = Color(0xFFF9F8F0);
  static const Color palette1Accent = Color(0xFFB9C7A7);
  static const Color palette1Motif = Color(0xFFA2B397);
  static const Color palette1Note = Color(0xFFF8F3D6);
  static const Color palette1Line = Color(0xFFC2C8BA);

  // ── Palette 2 ──
  static const Color palette2Background = Color(0xFFC8D8CF);
  static const Color palette2Ink = Color(0xFF183F3A);
  static const Color palette2Muted = Color(0xFF536E64);
  static const Color palette2Surface = Color(0xFFE2EBDF);
  static const Color palette2Raised = Color(0xFFF3F6EA);
  static const Color palette2Accent = Color(0xFFDDF18C);
  static const Color palette2Motif = Color(0xFF9FBA9D);
  static const Color palette2Note = Color(0xFFE5F29B);
  static const Color palette2Line = Color(0xFFADC5B6);

  // ── Palette 3 ──
  static const Color palette3Background = Color(0xFFC9BCEA);
  static const Color palette3Ink = Color(0xFF30263F);
  static const Color palette3Muted = Color(0xFF6F5D82);
  static const Color palette3Surface = Color(0xFFDFD5F0);
  static const Color palette3Raised = Color(0xFFF3EDFF);
  static const Color palette3Accent = Color(0xFFECFF8A);
  static const Color palette3Motif = Color(0xFFAE97CE);
  static const Color palette3Note = Color(0xFFECFF8A);
  static const Color palette3Line = Color(0xFFAD9ACC);

  // ── Palette 4 ──
  static const Color palette4Background = Color(0xFF202A40);
  static const Color palette4Ink = Color(0xFFF4EDDA);
  static const Color palette4Muted = Color(0xFFB4BED1);
  static const Color palette4Surface = Color(0xFF303D56);
  static const Color palette4Raised = Color(0xFF3D4A64);
  static const Color palette4Accent = Color(0xFFD9EC9A);
  static const Color palette4Motif = Color(0xFF7386AE);
  static const Color palette4Note = Color(0xFFD9EC9A);
  static const Color palette4Line = Color(0xFF53617B);

  // ── Palette 5 ──
  static const Color palette5Background = Color(0xFFDCE2B9);
  static const Color palette5Ink = Color(0xFF344334);
  static const Color palette5Muted = Color(0xFF677154);
  static const Color palette5Surface = Color(0xFFEDF0D7);
  static const Color palette5Raised = Color(0xFFF8FAEC);
  static const Color palette5Accent = Color(0xFFEBA16E);
  static const Color palette5Motif = Color(0xFFB7C78C);
  static const Color palette5Note = Color(0xFFF8E7C9);
  static const Color palette5Line = Color(0xFFB5C194);

  // ── Theme "Bầu trời" (alias → palette) ──
  static const AppColorSet sky0 = AppColorSet(
    background: palette0Background,
    ink: palette0Ink,
    muted: palette0Muted,
    surface: palette0Surface,
    raised: palette0Raised,
    accent: palette0Accent,
    motif: palette0Motif,
    note: palette0Note,
    line: palette0Line,
  );

  static const AppColorSet sky1 = AppColorSet(
    background: palette1Background,
    ink: palette1Ink,
    muted: palette1Muted,
    surface: palette1Surface,
    raised: palette1Raised,
    accent: palette1Accent,
    motif: palette1Motif,
    note: palette1Note,
    line: palette1Line,
  );

  static const AppColorSet sky2 = AppColorSet(
    background: palette2Background,
    ink: palette2Ink,
    muted: palette2Muted,
    surface: palette2Surface,
    raised: palette2Raised,
    accent: palette2Accent,
    motif: palette2Motif,
    note: palette2Note,
    line: palette2Line,
  );

  static const AppColorSet sky3 = AppColorSet(
    background: palette3Background,
    ink: palette3Ink,
    muted: palette3Muted,
    surface: palette3Surface,
    raised: palette3Raised,
    accent: palette3Accent,
    motif: palette3Motif,
    note: palette3Note,
    line: palette3Line,
  );

  static const AppColorSet sky4 = AppColorSet(
    background: palette4Background,
    ink: palette4Ink,
    muted: palette4Muted,
    surface: palette4Surface,
    raised: palette4Raised,
    accent: palette4Accent,
    motif: palette4Motif,
    note: palette4Note,
    line: palette4Line,
  );

  static const AppColorSet sky5 = AppColorSet(
    background: palette5Background,
    ink: palette5Ink,
    muted: palette5Muted,
    surface: palette5Surface,
    raised: palette5Raised,
    accent: palette5Accent,
    motif: palette5Motif,
    note: palette5Note,
    line: palette5Line,
  );

  /// Danh sách theme theo index (0..5).
  static const List<AppColorSet> skyThemes = [
    sky0,
    sky1,
    sky2,
    sky3,
    sky4,
    sky5,
  ];
}

/// Một bộ màu hoàn chỉnh (9 role) của 1 theme.
class AppColorSet {
  const new({
    required this.background,
    required this.ink,
    required this.muted,
    required this.surface,
    required this.raised,
    required this.accent,
    required this.motif,
    required this.note,
    required this.line,
  });

  final Color background;
  final Color ink;
  final Color muted;
  final Color surface;
  final Color raised;
  final Color accent;
  final Color motif;
  final Color note;
  final Color line;
}
