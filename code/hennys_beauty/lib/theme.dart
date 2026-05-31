import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

// All app colors live here.
// This makes it easy to change the design later.
class AppColors {
  // Main warm background for every screen.
  static const ivory = Color(0xFFFFF2E3);

  // Warm white for cards, text fields, and soft surfaces.
  static const surface = Color(0xFFFFFBF6);

  // Soft lilac for selected chips and selected bottom nav circle.
  static const lilac = Color(0xFFC5B4E3);

  // Very light lilac for soft backgrounds.
  static const lilacTint = Color(0xFFEFE9F7);

  // Main plum color for buttons and active icons.
  static const plum = Color(0xFF5E4B70);

  // Darker plum for pressed states.
  static const plumDark = Color(0xFF4A3A5C);

  // Main text color. Use this instead of pure black.
  static const ink = Color(0xFF3D3346);

  // Lighter text color for subtitles and hints.
  static const mutedInk = Color(0xFF8A7F95);

  // Small highlight color.
  static const gold = Color(0xFFBFA06A);

  // Error / delete color.
  static const rose = Color(0xFFB4636B);

  // Soft border color.
  static const hairline = Color(0xFFEADFD2);

  // Rating colors. Keep these different by score.
  static const ratingGood = Color(0xFF5FA463);
  static const ratingMid = Color(0xFFE0A93B);
  static const ratingBad = Color(0xFFC75D5D);
}

class AppTheme {
  static ThemeData get light {
    // Start from Flutter's light theme.
    final base = ThemeData.light(useMaterial3: true);
    final body = GoogleFonts.gelasioTextTheme(base.textTheme);
    TextStyle serif(TextStyle? style, double size, FontWeight weight) {
      return GoogleFonts.gelasio(
        textStyle: style,
        fontSize: size,
        fontWeight: weight,
        height: 1.12,
        color: AppColors.ink,
      );
    }

    // Main text styles for the app.
    final textTheme = body.copyWith(
      // Big page titles.
      displayLarge: serif(body.displayLarge, 40, FontWeight.w600),
      displayMedium: serif(body.displayMedium, 34, FontWeight.w600),

      // Section headings.
      headlineLarge: serif(body.headlineLarge, 30, FontWeight.w600),
      headlineMedium: serif(body.headlineMedium, 26, FontWeight.w600),
      headlineSmall: serif(body.headlineSmall, 22, FontWeight.w600),

      // Smaller titles.
      titleLarge: serif(body.titleLarge, 22, FontWeight.w600),
      titleMedium: body.titleMedium?.copyWith(
        color: AppColors.ink,
        fontWeight: FontWeight.w700,
      ),
      titleSmall: body.titleSmall?.copyWith(
        color: AppColors.ink,
        fontWeight: FontWeight.w600,
      ),

      // Button / chip labels.
      labelLarge: body.labelLarge?.copyWith(
        color: AppColors.ink,
        fontWeight: FontWeight.w600,
        letterSpacing: 0.2,
      ),
      labelMedium: body.labelMedium?.copyWith(
        color: AppColors.ink,
        fontWeight: FontWeight.w600,
      ),
      labelSmall: body.labelSmall?.copyWith(
        color: AppColors.mutedInk,
        fontWeight: FontWeight.w600,
      ),

      // Body text.
      bodyLarge: body.bodyLarge?.copyWith(color: AppColors.ink),
      bodyMedium: body.bodyMedium?.copyWith(color: AppColors.ink),
      bodySmall: body.bodySmall?.copyWith(color: AppColors.mutedInk),
    ).apply(
      bodyColor: AppColors.ink,
      displayColor: AppColors.ink,
    );

    // Main color system for Material widgets.
    const scheme = ColorScheme.light(
      primary: AppColors.plum,
      onPrimary: Colors.white,
      secondary: AppColors.lilac,
      onSecondary: AppColors.ink,
      surface: AppColors.surface,
      onSurface: AppColors.ink,
      error: AppColors.rose,
      onError: Colors.white,
      outline: AppColors.hairline,
    );

    return base.copyWith(
      // Main app colors.
      scaffoldBackgroundColor: AppColors.ivory,
      colorScheme: scheme,
      textTheme: textTheme,
      primaryColor: AppColors.plum,
      dividerColor: AppColors.hairline,

      // Top app bar.
      appBarTheme: AppBarTheme(
        backgroundColor: AppColors.ivory,
        foregroundColor: AppColors.ink,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: true,
        toolbarHeight: 92,

        titleTextStyle: GoogleFonts.gelasio(
          color: AppColors.ink,
          fontSize: 26,
          fontWeight: FontWeight.w600,
        ),
      ),

      // Cards.
      cardTheme: CardThemeData(
        color: AppColors.surface,
        elevation: 0,
        margin: const EdgeInsets.symmetric(vertical: 8),
        shadowColor: AppColors.plum.withValues(alpha: 0.10),
        surfaceTintColor: Colors.transparent,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(24),
          side: const BorderSide(color: AppColors.hairline),
        ),
      ),

      // Chips.
      // Used for product tags, profile options, and small pills.
      chipTheme: ChipThemeData(
        backgroundColor: AppColors.surface,
        selectedColor: AppColors.lilac,
        secondarySelectedColor: AppColors.lilac,
        disabledColor: AppColors.lilacTint,
        checkmarkColor: AppColors.plum,
        showCheckmark: false,
        surfaceTintColor: Colors.transparent,
        labelStyle: GoogleFonts.gelasio(
          color: AppColors.ink,
          fontWeight: FontWeight.w600,
          fontSize: 16,
        ),
        secondaryLabelStyle: GoogleFonts.gelasio(
          color: AppColors.ink,
          fontWeight: FontWeight.w600,
          fontSize: 16,
        ),

        side: const BorderSide(color: AppColors.hairline),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
      ),

      // Main filled buttons.
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.plum,
          foregroundColor: Colors.white,
          disabledBackgroundColor: AppColors.lilacTint,
          disabledForegroundColor: AppColors.mutedInk,
          elevation: 0,
          minimumSize: const Size(0, 56),

          textStyle: GoogleFonts.gelasio(
            fontWeight: FontWeight.w700,
            fontSize: 18,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(18),
          ),
        ),
      ),

      // FilledButton style.
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: AppColors.plum,
          foregroundColor: Colors.white,
          minimumSize: const Size(0, 56),
          textStyle: GoogleFonts.gelasio(
            fontWeight: FontWeight.w700,
            fontSize: 18,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(18),
          ),
        ),
      ),

      // Outline buttons, like Take Photo.
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: AppColors.plum,
          minimumSize: const Size(0, 52),
          side: const BorderSide(
            color: AppColors.lilac,
            width: 1.5,
          ),
          textStyle: GoogleFonts.gelasio(
            fontWeight: FontWeight.w600,
            fontSize: 18,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(18),
          ),
        ),
      ),

      // Text-only buttons.
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: AppColors.plum,
          textStyle: GoogleFonts.gelasio(
            fontWeight: FontWeight.w600,
            fontSize: 18,
          ),
        ),
      ),

      // Text fields.
      inputDecorationTheme: InputDecorationTheme(
        filled: true,

        // Warm white, not pure white.
        fillColor: AppColors.surface,
        hintStyle: GoogleFonts.gelasio(
          color: AppColors.mutedInk,
          fontSize: 18,
        ),

        contentPadding: const EdgeInsets.all(18),

        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(18),
          borderSide: const BorderSide(color: AppColors.hairline),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(18),
          borderSide: const BorderSide(
            color: AppColors.plum,
            width: 1.5,
          ),
        ),
      ),

      // Sliders, like the journal rating slider.
      sliderTheme: SliderThemeData(
        activeTrackColor: AppColors.plum,
        inactiveTrackColor: AppColors.lilacTint,
        thumbColor: AppColors.plum,
        overlayColor: AppColors.lilac.withValues(alpha: 0.3),
        trackHeight: 4,
      ),

      // Bottom navigation bar.
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: AppColors.ivory,
        indicatorColor: AppColors.lilac,
        elevation: 0,

        // Bottom nav text.
        labelTextStyle: WidgetStateProperty.resolveWith((states) {
          final selected = states.contains(WidgetState.selected);

          return GoogleFonts.gelasio(
            fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
            color: AppColors.ink,
            fontSize: 14,
          );
        }),

        // Bottom nav icons.
        iconTheme: WidgetStateProperty.resolveWith((states) {
          final selected = states.contains(WidgetState.selected);

          return IconThemeData(
            color: selected ? AppColors.plum : AppColors.mutedInk,
          );
        }),
      ),

      // Old BottomNavigationBar fallback.
      bottomNavigationBarTheme: const BottomNavigationBarThemeData(
        backgroundColor: AppColors.ivory,
        selectedItemColor: AppColors.plum,
        unselectedItemColor: AppColors.mutedInk,
        elevation: 0,
        type: BottomNavigationBarType.fixed,
      ),

      // Default icons.
      iconTheme: const IconThemeData(color: AppColors.ink),

      // Dividers.
      dividerTheme: const DividerThemeData(
        color: AppColors.hairline,
        thickness: 1,
      ),

      // Loading spinner.
      progressIndicatorTheme: const ProgressIndicatorThemeData(
        color: AppColors.plum,
      ),
    );
  }
}