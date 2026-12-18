import 'package:flutter/material.dart';

const moonbowGold = Color(0xFFD4AF37);
const moonbowTeal = Color(0xFF4DB6AC);
const moonbowClay = Color(0xFFC9825F);
const moonbowSage = Color(0xFF4D8F7C);
const moonbowNavy = Color(0xFF2A3F54);

/// Token warna dari css/01-base.css versi web (mode terang dan gelap).
class MoonbowPalette {
  const MoonbowPalette({
    required this.bgTop,
    required this.bgBottom,
    required this.surface,
    required this.beige,
    required this.beigeDark,
    required this.textPrimary,
    required this.textSecondary,
    required this.textTertiary,
    required this.border,
    required this.glassFill,
    required this.glassFillSoft,
    required this.glassBorder,
  });

  final Color bgTop;
  final Color bgBottom;
  final Color surface;
  final Color beige;
  final Color beigeDark;
  final Color textPrimary;
  final Color textSecondary;
  final Color textTertiary;
  final Color border;
  final Color glassFill;
  final Color glassFillSoft;
  final Color glassBorder;

  static const light = MoonbowPalette(
    bgTop: Color(0xFFFDF9F3),
    bgBottom: Color(0xFFF5F0E9),
    surface: Color(0xFFFFFFFF),
    beige: Color(0xFFFDF9F3),
    beigeDark: Color(0xFFE8D9C0),
    textPrimary: Color(0xFF1E2A38),
    textSecondary: Color(0xFF666666),
    textTertiary: Color(0xFF999999),
    border: Color(0xFFE8D9C0),
    glassFill: Color(0x8CFFFFFF),
    glassFillSoft: Color(0x66FFFFFF),
    glassBorder: Color(0xA6FFFFFF),
  );

  static const dark = MoonbowPalette(
    bgTop: Color(0xFF1A1A2E),
    bgBottom: Color(0xFF16213E),
    surface: Color(0xFF1E2A3A),
    beige: Color(0xFF2A3447),
    beigeDark: Color(0xFF3D4A5C),
    textPrimary: Color(0xFFE8E8E8),
    textSecondary: Color(0xFFB8B8B8),
    textTertiary: Color(0xFF888888),
    border: Color(0xFF3D4A5C),
    glassFill: Color(0x8C1E2A3A),
    glassFillSoft: Color(0x593D4A5C),
    glassBorder: Color(0x1AFFFFFF),
  );

  static MoonbowPalette of(BuildContext context) =>
      Theme.of(context).brightness == Brightness.dark ? dark : light;
}

ThemeData buildMoonbowTheme(Brightness brightness) {
  final p = brightness == Brightness.dark ? MoonbowPalette.dark : MoonbowPalette.light;
  final base = ThemeData(brightness: brightness, useMaterial3: true);

  return base.copyWith(
    colorScheme: ColorScheme.fromSeed(
      seedColor: moonbowGold,
      brightness: brightness,
    ).copyWith(
      primary: moonbowGold,
      onPrimary: const Color(0xFF1E2A38),
      surface: p.surface,
      onSurface: p.textPrimary,
    ),
    scaffoldBackgroundColor: Colors.transparent,
    canvasColor: p.surface,
    dividerColor: p.border,
    textTheme: base.textTheme.apply(
      fontFamily: 'Georgia',
      fontFamilyFallback: const ['Noto Serif', 'serif'],
      bodyColor: p.textPrimary,
      displayColor: p.textPrimary,
    ),
    appBarTheme: AppBarTheme(
      backgroundColor: Colors.transparent,
      surfaceTintColor: Colors.transparent,
      elevation: 0,
      scrolledUnderElevation: 0,
      foregroundColor: p.textPrimary,
    ),
    drawerTheme: DrawerThemeData(backgroundColor: p.surface),
  );
}

/// Latar gradien Moonbow; berubah halus saat mode terang/gelap berganti.
class MoonbowBackground extends StatelessWidget {
  const MoonbowBackground({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    final p = MoonbowPalette.of(context);
    return AnimatedContainer(
      duration: const Duration(milliseconds: 400),
      curve: Curves.easeInOut,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [p.bgTop, p.bgBottom],
        ),
      ),
      child: child,
    );
  }
}
