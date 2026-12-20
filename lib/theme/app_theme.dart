import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

/// Central theme file for Skill Swap App.
/// Every colour, font, spacing value and component style comes from the
/// Assignment 1 style guide and is defined only here.
class AppTheme {
  AppTheme._();

  // ---------- Colours (style guide) ----------
  static const Color primaryColor = Color(0xFF3C6E71); // muted teal
  static const Color secondaryColor = Color(0xFF284B63); // deep blue
  static const Color backgroundColor = Color(0xFFFFFFFF); // white
  static const Color textColor = Color(0xFF353535); // charcoal
  static const Color borderColor = Color(0xFFD9D9D9); // light gray
  static const Color tagBackgroundColor = borderColor;

  // Added in Assignment 2 (explained in the report)
  static const Color errorColor = Color(0xFFB3261E); // form errors, delete
  static const Color hintColor = Color(0xFF6B6B6B); // placeholder text

  // ---------- Spacing and shape (8 dp grid) ----------
  static const double spaceSm = 8;
  static const double spaceMd = 16;
  static const double spaceLg = 24;
  static const double radiusButton = 12;
  static const double radiusCard = 16;
  static const double radiusPill = 28;
  static const double maxContentWidth = 640;

  static const EdgeInsets screenPadding = EdgeInsets.all(spaceMd);
  // Extra bottom space so the + button never covers the last card.
  static const EdgeInsets listPadding = EdgeInsets.fromLTRB(
    spaceMd,
    spaceMd,
    spaceMd,
    88,
  );

  // ---------- Typography: Poppins ----------
  static const String fontFamily = 'Poppins';

  static const TextStyle headingStyle = TextStyle(
    fontFamily: fontFamily,
    fontSize: 22,
    fontWeight: FontWeight.w600,
    color: textColor,
  );
  static const TextStyle subheadingStyle = TextStyle(
    fontFamily: fontFamily,
    fontSize: 16,
    fontWeight: FontWeight.w600,
    color: textColor,
  );
  static const TextStyle bodyStyle = TextStyle(
    fontFamily: fontFamily,
    fontSize: 14,
    fontWeight: FontWeight.w400,
    color: textColor,
  );
  static const TextStyle captionStyle = TextStyle(
    fontFamily: fontFamily,
    fontSize: 12,
    fontWeight: FontWeight.w400,
    color: textColor,
  );

  // ---------- Reusable input styling ----------
  static OutlineInputBorder outlineBorder(
    Color color, {
    double width = 1,
    double radius = radiusButton,
  }) {
    return OutlineInputBorder(
      borderRadius: BorderRadius.circular(radius),
      borderSide: BorderSide(color: color, width: width),
    );
  }

  static InputDecoration fieldDecoration({
    String? label,
    String? hint,
    Widget? prefixIcon,
    Widget? suffixIcon,
    double radius = radiusButton,
  }) {
    return InputDecoration(
      labelText: label,
      hintText: hint,
      prefixIcon: prefixIcon,
      suffixIcon: suffixIcon,
      labelStyle: bodyStyle,
      floatingLabelStyle: bodyStyle.copyWith(color: secondaryColor),
      hintStyle: bodyStyle.copyWith(color: hintColor),
      errorStyle: captionStyle.copyWith(color: errorColor),
      filled: true,
      fillColor: backgroundColor,
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      constraints: const BoxConstraints(minHeight: 48),
      border: outlineBorder(borderColor, radius: radius),
      enabledBorder: outlineBorder(borderColor, radius: radius),
      focusedBorder: outlineBorder(primaryColor, width: 2, radius: radius),
      errorBorder: outlineBorder(errorColor, radius: radius),
      focusedErrorBorder: outlineBorder(errorColor, width: 2, radius: radius),
    );
  }

  // ---------- ThemeData ----------
  static ThemeData get lightTheme {
    const ColorScheme colorScheme = ColorScheme.light(
      primary: primaryColor,
      onPrimary: Colors.white,
      secondary: secondaryColor,
      onSecondary: Colors.white,
      surface: backgroundColor,
      onSurface: textColor,
      error: errorColor,
      onError: Colors.white,
      outline: borderColor,
    );

    const TextStyle buttonText = TextStyle(
      fontFamily: fontFamily,
      fontSize: 14,
      fontWeight: FontWeight.w600,
    );

    return ThemeData(
      useMaterial3: true,
      colorScheme: colorScheme,
      fontFamily: fontFamily,
      scaffoldBackgroundColor: backgroundColor,
      textTheme: const TextTheme(
        headlineSmall: headingStyle,
        titleMedium: subheadingStyle,
        bodyLarge: bodyStyle,
        bodyMedium: bodyStyle,
        bodySmall: captionStyle,
      ),
      appBarTheme: AppBarTheme(
        backgroundColor: secondaryColor,
        foregroundColor: Colors.white,
        elevation: 0,
        scrolledUnderElevation: 0,
        surfaceTintColor: Colors.transparent,
        centerTitle: false,
        iconTheme: const IconThemeData(color: Colors.white),
        actionsIconTheme: const IconThemeData(color: Colors.white),
        titleTextStyle: subheadingStyle.copyWith(
          color: Colors.white,
          fontSize: 18,
        ),
        systemOverlayStyle: SystemUiOverlayStyle.light,
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: primaryColor,
          foregroundColor: Colors.white,
          elevation: 0,
          minimumSize: const Size(48, 48),
          textStyle: buttonText,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(radiusButton),
          ),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: secondaryColor,
          minimumSize: const Size(48, 48),
          textStyle: buttonText,
          side: const BorderSide(color: secondaryColor),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(radiusButton),
          ),
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: primaryColor,
          minimumSize: const Size(48, 48),
          textStyle: buttonText,
        ),
      ),
      floatingActionButtonTheme: const FloatingActionButtonThemeData(
        backgroundColor: primaryColor,
        foregroundColor: Colors.white,
        elevation: 2,
        shape: CircleBorder(),
      ),
      snackBarTheme: SnackBarThemeData(
        backgroundColor: secondaryColor,
        contentTextStyle: bodyStyle.copyWith(color: Colors.white),
        behavior: SnackBarBehavior.floating,
      ),
      dividerTheme: const DividerThemeData(
        color: borderColor,
        thickness: 1,
        space: 1,
      ),
    );
  }

  /// Short alias used by older code.
  static ThemeData get light => lightTheme;
}
