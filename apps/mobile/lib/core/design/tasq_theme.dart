import 'package:flutter/material.dart';
import 'tasq_tokens.dart';

class TasqTheme {
  static ThemeData dark() {
    final base = ThemeData.dark(useMaterial3: true);
    return base.copyWith(
      scaffoldBackgroundColor: TasqColors.obsidian,
      colorScheme: const ColorScheme.dark(
        primary: TasqColors.champagne,
        secondary: TasqColors.slate,
        surface: TasqColors.graphite,
        error: TasqColors.ruby,
        onPrimary: TasqColors.obsidian,
        onSurface: TasqColors.ice,
      ),
      textTheme: base.textTheme.apply(
        fontFamily: 'Inter',
        bodyColor: TasqColors.ice,
        displayColor: TasqColors.ice,
      ),
      cardTheme: CardThemeData(
        color: TasqColors.smokedGlass,
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(TasqRadius.lg),
          side: const BorderSide(color: TasqColors.border),
        ),
      ),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: TasqColors.smokedGlass,
        indicatorColor: TasqColors.champagne.withValues(alpha: 0.18),
        labelTextStyle: WidgetStateProperty.all(
          const TextStyle(fontSize: 12, fontWeight: FontWeight.w600),
        ),
      ),
      floatingActionButtonTheme: const FloatingActionButtonThemeData(
        backgroundColor: TasqColors.champagne,
        foregroundColor: TasqColors.obsidian,
        shape: StadiumBorder(),
      ),
    );
  }
}
