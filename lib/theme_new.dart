import 'package:flutter/material.dart';

class AppTheme {
  // Couleurs principales basées sur le logo - Design CIRCULAIRE
  static const primaryColor = Color(0xFFF6A82F); // orange doré principal
  static const primaryVariant = Color(0xFFE5961F); // orange plus foncé
  static const primaryLight = Color(0xFFFFB74D); // orange clair
  static const primaryPale = Color(0xFFFFF3E0); // orange très pâle

  static const secondaryColor = Color(0xFF451C11); // marron foncé principal
  static const secondaryVariant = Color(0xFF3D140A); // marron très foncé
  static const secondaryLight = Color(0xFF6D4C41); // marron clair
  static const secondaryPale = Color(0xFFEFEBE9); // marron très pâle

  static const accentColor = Color(0xFF1F7CBD); // bleu principal
  static const accentVariant = Color(0xFF1565C0); // bleu foncé
  static const accentLight = Color(0xFF64B5F6); // bleu clair
  static const accentPale = Color(0xFFE3F2FD); // bleu très pâle

  // Couleurs additionnelles du logo - Style CERCLE
  static const goldColor = Color(0xFFD4AF37); // or métallique
  static const bronzeColor = Color(0xFFCD7F32); // bronze
  static const creamColor = Color(0xFFF5E6D3); // crème
  static const sandColor = Color(0xFFE6D5B8); // sable

  // Palette fintech moderne enrichie - Design CIRCULAIRE
  static const surfaceColor = Color(0xFFFAFBFC); // fond très clair
  static const cardColor = Color(0xFFFFFFFF); // cartes blanches
  static const backgroundPrimary = Color(0xFFF8F9FA); // fond principal
  static const backgroundSecondary = Color(0xFFF1F3F4); // fond secondaire

  // Couleurs textuelles
  static const textPrimary = Color(0xFF1A1A1A); // texte principal
  static const textSecondary = Color(0xFF6B7280); // texte secondaire
  static const textTertiary = Color(0xFF9CA3AF); // texte tertiaire

  // Couleurs fonctionnelles enrichies
  static const successColor = Color(0xFF10B981); // vert succès
  static const warningColor = Color(0xFFF59E0B); // orange attention
  static const errorColor = Color(0xFFEF4444); // rouge erreur
  static const infoColor = Color(0xFF3B82F6); // bleu info

  // Palette circulaire inspirée du logo
  static const List<Color> accentColors = [
    Color(0xFFF6A82F), // orange doré
    Color(0xFF1F7CBD), // bleu vif
    Color(0xFFD4AF37), // or métallique
    Color(0xFFCD7F32), // bronze
    Color(0xFF451C11), // marron profond
    Color(0xFF10B981), // vert émeraude
    Color(0xFFF59E0B), // ambre
    Color(0xFF3B82F6), // indigo
  ];

  static const List<Color> pastelColors = [
    Color(0xFFFFF3E0), // orange pâle
    Color(0xFFE3F2FD), // bleu pâle
    Color(0xFFF5E6D3), // crème pâle
    Color(0xFFEFEBE9), // marron pâle
    Color(0xFFD1FAE5), // vert pâle
    Color(0xFFFEE2E2), // rose pâle
    Color(0xFFE0E7FF), // lavande pâle
    Color(0xFFF1F3F4), // gris pâle
  ];

  // Gradients multi-couleurs inspirés du logo - Style CERCLE
  static const primaryGradient = LinearGradient(
    colors: [primaryColor, primaryVariant],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const circularGradient = LinearGradient(
    colors: [Color(0xFFF6A82F), Color(0xFF1F7CBD), Color(0xFFD4AF37)],
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    stops: [0.0, 0.5, 1.0],
  );

  static const cardGradient = LinearGradient(
    colors: [Color(0xFFFFFFFF), Color(0xFFF8F9FA)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const buttonGradient = LinearGradient(
    colors: [Color(0xFFF6A82F), Color(0xFFE5961F)],
    begin: Alignment.centerLeft,
    end: Alignment.centerRight,
  );

  static const successGradient = LinearGradient(
    colors: [Color(0xFF10B981), Color(0xFF059669)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const warningGradient = LinearGradient(
    colors: [Color(0xFFF59E0B), Color(0xFFD97706)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const errorGradient = LinearGradient(
    colors: [Color(0xFFEF4444), Color(0xFFDC2626)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const infoGradient = LinearGradient(
    colors: [Color(0xFF3B82F6), Color(0xFF2563EB)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  // Méthodes utilitaires pour le design circulaire
  static Color getRandomAccentColor(int index) {
    return accentColors[index % accentColors.length];
  }

  static Color getRandomPastelColor(int index) {
    return pastelColors[index % pastelColors.length];
  }

  static BoxDecoration getCircleDecoration(Color color, {double radius = 12.0}) {
    return BoxDecoration(
      shape: BoxShape.circle,
      color: color,
      boxShadow: [
        BoxShadow(
          color: color.withOpacity(0.3),
          blurRadius: radius,
          offset: const Offset(0, 4),
        ),
      ],
    );
  }

  static BoxDecoration getCircleBorder(Color color, {double width = 2.0}) {
    return BoxDecoration(
      shape: BoxShape.circle,
      border: Border.all(
        color: color,
        width: width,
      ),
    );
  }

  static BoxDecoration getRoundedCircleDecoration(Color color, {double radius = 16.0}) {
    return BoxDecoration(
      borderRadius: BorderRadius.circular(radius),
      color: color,
      boxShadow: [
        BoxShadow(
          color: color.withOpacity(0.2),
          blurRadius: radius,
          offset: const Offset(0, 4),
        ),
      ],
    );
  }

  static Color getStockColor(int stock) {
    if (stock > 10) {
      return successColor;
    } else if (stock > 5) {
      return warningColor;
    } else if (stock > 0) {
      return infoColor;
    } else {
      return errorColor;
    }
  }

  // Thème global de l'application
  static ThemeData get theme {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,
      primarySwatch: MaterialColor(primaryColor.value, {
        50: primaryPale,
        100: primaryLight.withOpacity(0.2),
        200: primaryLight.withOpacity(0.4),
        300: primaryLight.withOpacity(0.6),
        400: primaryLight.withOpacity(0.8),
        500: primaryColor,
        600: primaryVariant,
        700: secondaryColor,
        800: secondaryVariant,
        900: secondaryColor,
      }),
      scaffoldBackgroundColor: surfaceColor,
      cardColor: cardColor,
      dividerColor: textSecondary.withOpacity(0.2),
      textTheme: const TextTheme(
        displayLarge: TextStyle(
          color: textPrimary,
          fontSize: 32,
          fontWeight: FontWeight.w700,
        ),
        displayMedium: TextStyle(
          color: textPrimary,
          fontSize: 28,
          fontWeight: FontWeight.w600,
        ),
        displaySmall: TextStyle(
          color: textPrimary,
          fontSize: 24,
          fontWeight: FontWeight.w600,
        ),
        headlineLarge: TextStyle(
          color: textPrimary,
          fontSize: 22,
          fontWeight: FontWeight.w700,
        ),
        headlineMedium: TextStyle(
          color: textPrimary,
          fontSize: 20,
          fontWeight: FontWeight.w600,
        ),
        headlineSmall: TextStyle(
          color: textPrimary,
          fontSize: 18,
          fontWeight: FontWeight.w700,
        ),
        titleLarge: TextStyle(
          color: textPrimary,
          fontSize: 16,
          fontWeight: FontWeight.w600,
        ),
        titleMedium: TextStyle(
          color: textPrimary,
          fontSize: 14,
          fontWeight: FontWeight.w500,
        ),
        titleSmall: TextStyle(
          color: textPrimary,
          fontSize: 12,
          fontWeight: FontWeight.w500,
        ),
        bodyLarge: TextStyle(
          color: textPrimary,
          fontSize: 16,
          fontWeight: FontWeight.w400,
        ),
        bodyMedium: TextStyle(
          color: textSecondary,
          fontSize: 14,
          fontWeight: FontWeight.w400,
        ),
        bodySmall: TextStyle(
          color: textTertiary,
          fontSize: 12,
          fontWeight: FontWeight.w400,
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: primaryColor,
          foregroundColor: Colors.white,
          elevation: 4,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: cardColor,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: textSecondary.withOpacity(0.3)),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: textSecondary.withOpacity(0.3)),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: primaryColor, width: 2),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: errorColor, width: 1.5),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: errorColor, width: 2),
        ),
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
        labelStyle: const TextStyle(
          color: textSecondary,
          fontSize: 14,
          fontWeight: FontWeight.w500,
        ),
        hintStyle: const TextStyle(color: textTertiary, fontSize: 14),
        prefixIconColor: textSecondary,
        suffixIconColor: textSecondary,
      ),
      cardTheme: CardTheme(
        color: cardColor,
        elevation: 2,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
      ),
      appBarTheme: const AppBarTheme(
        backgroundColor: primaryColor,
        foregroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        titleTextStyle: TextStyle(
          color: Colors.white,
          fontSize: 18,
          fontWeight: FontWeight.w700,
        ),
      ),
      bottomNavigationBarTheme: BottomNavigationBarThemeData(
        backgroundColor: cardColor,
        selectedItemColor: primaryColor,
        unselectedItemColor: textSecondary,
        elevation: 8,
        type: BottomNavigationBarType.fixed,
        selectedLabelStyle: const TextStyle(
          color: primaryColor,
          fontWeight: FontWeight.w600,
        ),
        unselectedLabelStyle: const TextStyle(
          color: textSecondary,
          fontWeight: FontWeight.w400,
        ),
      ),
      floatingActionButtonTheme: const FloatingActionButtonThemeData(
        backgroundColor: primaryColor,
        foregroundColor: Colors.white,
        elevation: 4,
        shape: CircleBorder(),
      ),
      chipTheme: ChipThemeData(
        backgroundColor: backgroundSecondary,
        selectedColor: primaryColor.withOpacity(0.1),
        disabledColor: Colors.grey.withOpacity(0.1),
        labelStyle: const TextStyle(
          color: textPrimary,
          fontSize: 14,
          fontWeight: FontWeight.w500,
        ),
        secondaryLabelStyle: const TextStyle(
          color: primaryColor,
          fontSize: 14,
          fontWeight: FontWeight.w500,
        ),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
          side: BorderSide(color: Colors.grey.withOpacity(0.2)),
        ),
      ),
    );
  }
}
