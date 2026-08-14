import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// Brand palette — mirrors the SwiftUI `Brand` enum.
class Brand {
  Brand._();

  static const indigo = Color.fromRGBO(91, 61, 246, 1);
  static const coral = Color.fromRGBO(255, 90, 95, 1);
  static const mint = Color.fromRGBO(26, 158, 122, 1);
  static const night = Color.fromRGBO(17, 24, 39, 1);

  // Light-mode surfaces. Dark-mode equivalents are pulled from Theme.of(context)
  // at call sites via `context.canvas` / `context.surface` / `context.ink` below.
  static const canvasLight = Color.fromRGBO(242, 242, 247, 1);
  static const surfaceLight = Colors.white;
  static const inkLight = Color.fromRGBO(17, 17, 20, 1);

  static const canvasDark = Color.fromRGBO(12, 14, 20, 1);
  static const surfaceDark = Color.fromRGBO(24, 26, 34, 1);
  static const inkDark = Colors.white;

  static TextTheme _textTheme(Brightness brightness) {
    final base = brightness == Brightness.dark ? inkDark : inkLight;
    return GoogleFonts.plusJakartaSansTextTheme().apply(
      bodyColor: base,
      displayColor: base,
    );
  }

  static ThemeData light() {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,
      scaffoldBackgroundColor: canvasLight,
      colorScheme: ColorScheme.fromSeed(
        seedColor: indigo,
        brightness: Brightness.light,
      ),
      textTheme: _textTheme(Brightness.light),
      splashFactory: NoSplash.splashFactory,
      highlightColor: Colors.transparent,
    );
  }

  static ThemeData dark() {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      scaffoldBackgroundColor: canvasDark,
      colorScheme: ColorScheme.fromSeed(
        seedColor: indigo,
        brightness: Brightness.dark,
      ),
      textTheme: _textTheme(Brightness.dark),
      splashFactory: NoSplash.splashFactory,
      highlightColor: Colors.transparent,
    );
  }
}

/// Convenience accessors so widgets can read brand-aware colors without
/// re-deriving brightness everywhere (mirrors how the Swift code just
/// referenced `Brand.ink` / `Brand.surface` and let the system handle
/// light/dark mode).
extension BrandContext on BuildContext {
  bool get isDark => Theme.of(this).brightness == Brightness.dark;
  Color get ink => isDark ? Brand.inkDark : Brand.inkLight;
  Color get canvas => isDark ? Brand.canvasDark : Brand.canvasLight;
  Color get surface => isDark ? Brand.surfaceDark : Brand.surfaceLight;
}
