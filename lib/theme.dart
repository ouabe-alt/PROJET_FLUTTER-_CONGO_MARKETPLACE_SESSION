import 'package:flutter/material.dart';

class AppTheme {
  // Couleurs principales basées sur le logo - Design FINTECH MODERNE
  static const primaryColor = Color(0xFFF6A82F); // orange doré principal
  static const primaryVariant = Color(0xFFE5961F); // orange plus foncé
  static const primaryLight = Color(0xFFFFB74D); // orange clair
  static const primaryPale = Color(0xFFFFF3E0); // orange très pâle

  static const secondaryColor = Color(
    0xFF1F7CBD,
  ); // bleu professionnel (réorganisé)
  static const secondaryVariant = Color(0xFF1565C0); // bleu foncé
  static const secondaryLight = Color(0xFF64B5F6); // bleu clair
  static const secondaryPale = Color(0xFFE3F2FD); // bleu très pâle

  static const accentColor = Color(0xFF451C11); // marron profond (tertiaire)
  static const accentVariant = Color(0xFF3D140A); // marron très foncé
  static const accentLight = Color(0xFF6D4C41); // marron clair
  static const accentPale = Color(0xFFEFEBE9); // marron très pâle

  // Couleurs additionnelles du logo - Style FINTECH
  static const goldColor = Color(0xFFD4AF37); // or métallique
  static const bronzeColor = Color(0xFFCD7F32); // bronze
  static const creamColor = Color(0xFFF5E6D3); // crème
  static const sandColor = Color(0xFFE6D5B8); // sable

  // Palette fintech moderne enrichie - Design FINTECH
  static const surfaceColor = Color(0xFFF8FAFC); // fond très clair moderne
  static const cardColor = Color(0xFFFFFFFF); // cartes blanches
  static const backgroundPrimary = Color(0xFFF1F5F9); // fond principal moderne
  static const backgroundSecondary = Color(0xFFE2E8F0); // fond secondaire
  static const backgroundTertiary = Color(0xFFF8FAFC); // fond tertiaire

  // Couleurs textuelles modernes
  static const textPrimary = Color(0xFF0F172A); // texte principal (plus foncé)
  static const textSecondary = Color(0xFF475569); // texte secondaire
  static const textTertiary = Color(0xFF94A3B8); // texte tertiaire
  static const textDisabled = Color(0xFFCBD5E1); // texte désactivé

  // Couleurs fonctionnelles fintech
  static const successColor = Color(
    0xFF059669,
  ); // vert succès (plus professionnel)
  static const warningColor = Color(0xFFD97706); // orange attention
  static const errorColor = Color(0xFFDC2626); // rouge erreur
  static const infoColor = Color(0xFF0284C7); // bleu info

  // Couleurs additionnelles fintech
  static const profitColor = Color(0xFF10B981); // vert profit
  static const lossColor = Color(0xFFEF4444); // rouge perte
  static const neutralColor = Color(0xFF6B7280); // gris neutre
  static const highlightColor = Color(0xFFFBBF24); // jaune highlight

  // Palette fintech moderne inspirée du logo
  static const List<Color> accentColors = [
    Color(0xFFF6A82F), // orange doré
    Color(0xFF1F7CBD), // bleu professionnel
    Color(0xFFD4AF37), // or métallique
    Color(0xFF059669), // vert succès
    Color(0xFF451C11), // marron profond
    Color(0xFF0284C7), // bleu info
    Color(0xFFD97706), // orange attention
    Color(0xFF6B7280), // gris neutre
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

  // Gradients modernes fintech
  static const primaryGradient = LinearGradient(
    colors: [primaryColor, primaryVariant],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const fintechGradient = LinearGradient(
    colors: [Color(0xFFF6A82F), Color(0xFF1F7CBD), Color(0xFFD4AF37)],
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    stops: [0.0, 0.6, 1.0],
  );

  static const cardGradient = LinearGradient(
    colors: [Color(0xFFFFFFFF), Color(0xFFF8FAFC)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const buttonGradient = LinearGradient(
    colors: [Color(0xFFF6A82F), Color(0xFFE5961F)],
    begin: Alignment.centerLeft,
    end: Alignment.centerRight,
  );

  static const successGradient = LinearGradient(
    colors: [Color(0xFF059669), Color(0xFF047857)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const warningGradient = LinearGradient(
    colors: [Color(0xFFD97706), Color(0xFFB45309)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const errorGradient = LinearGradient(
    colors: [Color(0xFFDC2626), Color(0xFFB91C1C)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const infoGradient = LinearGradient(
    colors: [Color(0xFF0284C7), Color(0xFF0369A1)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  // Nouveaux gradients fintech
  static const surfaceGradient = LinearGradient(
    colors: [Color(0xFFF8FAFC), Color(0xFFF1F5F9)],
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
  );

  static final glassGradient = LinearGradient(
    colors: [Color(0xFFFFFFFF), Color(0xFFFFFFFF).withValues(alpha: 0.8)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  // Méthodes utilitaires pour le design fintech moderne
  static Color getRandomAccentColor(int index) {
    return accentColors[index % accentColors.length];
  }

  static Color getRandomPastelColor(int index) {
    return pastelColors[index % pastelColors.length];
  }

  // Décorations modernes fintech
  static BoxDecoration getModernCardDecoration({
    Color? color,
    double radius = 16.0,
  }) {
    return BoxDecoration(
      borderRadius: BorderRadius.circular(radius),
      color: color ?? cardColor,
      boxShadow: [
        BoxShadow(
          color: Colors.black.withOpacity(0.05),
          blurRadius: 10,
          offset: const Offset(0, 4),
        ),
        BoxShadow(
          color: Colors.black.withOpacity(0.03),
          blurRadius: 20,
          offset: const Offset(0, 8),
        ),
      ],
    );
  }

  static BoxDecoration getGlassDecoration({
    Color? color,
    double radius = 16.0,
  }) {
    return BoxDecoration(
      borderRadius: BorderRadius.circular(radius),
      gradient: glassGradient,
      boxShadow: [
        BoxShadow(
          color: Colors.black.withOpacity(0.1),
          blurRadius: 10,
          offset: const Offset(0, 4),
        ),
      ],
    );
  }

  static BoxDecoration getCircleDecoration(
    Color color, {
    double radius = 12.0,
  }) {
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
      border: Border.all(color: color, width: width),
    );
  }

  static BoxDecoration getRoundedCircleDecoration(
    Color color, {
    double radius = 16.0,
  }) {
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

  // Nouvelles méthodes fintech
  static Color getProfitColor(double profit) {
    if (profit > 0) return profitColor;
    if (profit < 0) return lossColor;
    return neutralColor;
  }

  static Color getRatingColor(double rating) {
    if (rating >= 4.5) return successColor;
    if (rating >= 3.5) return primaryColor;
    if (rating >= 2.5) return warningColor;
    return errorColor;
  }

  static TextStyle getHeadingStyle({double size = 24, Color? color}) {
    return TextStyle(
      fontSize: size,
      fontWeight: FontWeight.w700,
      color: color ?? textPrimary,
      letterSpacing: -0.5,
    );
  }

  static TextStyle getBodyStyle({double size = 16, Color? color}) {
    return TextStyle(
      fontSize: size,
      fontWeight: FontWeight.w400,
      color: color ?? textSecondary,
      height: 1.5,
    );
  }

  static TextStyle getCaptionStyle({double size = 12, Color? color}) {
    return TextStyle(
      fontSize: size,
      fontWeight: FontWeight.w500,
      color: color ?? textTertiary,
      letterSpacing: 0.2,
    );
  }

  // Thème global fintech moderne
  static ThemeData get theme {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,
      colorScheme: ColorScheme.fromSeed(
        seedColor: primaryColor,
        brightness: Brightness.light,
        primary: primaryColor,
        secondary: secondaryColor,
        surface: surfaceColor,
        background: backgroundPrimary,
        error: errorColor,
        onPrimary: Colors.white,
        onSecondary: Colors.white,
        onSurface: textPrimary,
        onBackground: textPrimary,
        onError: Colors.white,
      ),
      scaffoldBackgroundColor: surfaceColor,
      cardColor: cardColor,
      dividerColor: textSecondary.withOpacity(0.15),
      hintColor: textTertiary,

      // Typography moderne fintech
      textTheme: TextTheme(
        displayLarge: getHeadingStyle(size: 32),
        displayMedium: getHeadingStyle(size: 28),
        displaySmall: getHeadingStyle(size: 24),
        headlineLarge: getHeadingStyle(size: 22),
        headlineMedium: getHeadingStyle(size: 20),
        headlineSmall: getHeadingStyle(size: 18),
        titleLarge: getHeadingStyle(size: 16),
        titleMedium: TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.w600,
          color: textPrimary,
          letterSpacing: -0.2,
        ),
        titleSmall: TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.w600,
          color: textPrimary,
          letterSpacing: 0.1,
        ),
        bodyLarge: getBodyStyle(size: 16),
        bodyMedium: getBodyStyle(size: 14),
        bodySmall: getBodyStyle(size: 12),
        labelLarge: TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.w600,
          color: Colors.white,
          letterSpacing: 0.5,
        ),
        labelMedium: TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.w500,
          color: textPrimary,
          letterSpacing: 0.3,
        ),
        labelSmall: getCaptionStyle(size: 10),
      ),
      // Buttons modernes fintech
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: primaryColor,
          foregroundColor: Colors.white,
          elevation: 0,
          shadowColor: primaryColor.withOpacity(0.3),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
          textStyle: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
            letterSpacing: 0.2,
          ),
        ),
      ),

      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: primaryColor,
          side: BorderSide(color: primaryColor, width: 1.5),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
          textStyle: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
            letterSpacing: 0.2,
          ),
        ),
      ),

      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: primaryColor,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          textStyle: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w600,
            letterSpacing: 0.1,
          ),
        ),
      ),
      // Input fields modernes fintech
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: cardColor,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: textSecondary.withOpacity(0.2)),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: textSecondary.withOpacity(0.2)),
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
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 16,
        ),
        labelStyle: TextStyle(
          color: textSecondary,
          fontSize: 14,
          fontWeight: FontWeight.w500,
        ),
        hintStyle: TextStyle(color: textTertiary, fontSize: 14),
        prefixIconColor: textSecondary,
        suffixIconColor: textSecondary,
        floatingLabelStyle: TextStyle(
          color: primaryColor,
          fontSize: 14,
          fontWeight: FontWeight.w600,
        ),
      ),
      // Cards modernes fintech
      cardTheme: CardThemeData(
        color: cardColor,
        elevation: 0,
        shadowColor: Colors.black.withValues(alpha: 0.05),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      ),
      // AppBar moderne fintech
      appBarTheme: AppBarTheme(
        backgroundColor: surfaceColor,
        foregroundColor: textPrimary,
        elevation: 0,
        centerTitle: true,
        titleSpacing: 16,
        titleTextStyle: getHeadingStyle(size: 18),
        iconTheme: IconThemeData(color: textPrimary, size: 24),
        actionsIconTheme: IconThemeData(color: textPrimary, size: 24),
      ),
      // Bottom navigation moderne fintech
      bottomNavigationBarTheme: BottomNavigationBarThemeData(
        backgroundColor: cardColor,
        selectedItemColor: primaryColor,
        unselectedItemColor: textTertiary,
        elevation: 0,
        type: BottomNavigationBarType.fixed,
        selectedLabelStyle: const TextStyle(
          color: primaryColor,
          fontWeight: FontWeight.w600,
          fontSize: 12,
        ),
        unselectedLabelStyle: const TextStyle(
          color: textTertiary,
          fontWeight: FontWeight.w400,
          fontSize: 12,
        ),
        landscapeLayout: BottomNavigationBarLandscapeLayout.centered,
      ),
      // Floating action button moderne fintech
      floatingActionButtonTheme: FloatingActionButtonThemeData(
        backgroundColor: primaryColor,
        foregroundColor: Colors.white,
        elevation: 4,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        extendedTextStyle: const TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.w600,
          letterSpacing: 0.2,
        ),
      ),
      // Chips modernes fintech
      chipTheme: ChipThemeData(
        backgroundColor: backgroundSecondary,
        selectedColor: primaryColor.withOpacity(0.1),
        disabledColor: textDisabled.withOpacity(0.2),
        labelStyle: TextStyle(
          color: textPrimary,
          fontSize: 14,
          fontWeight: FontWeight.w500,
        ),
        secondaryLabelStyle: TextStyle(
          color: primaryColor,
          fontSize: 14,
          fontWeight: FontWeight.w600,
        ),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
          side: BorderSide(color: textSecondary.withOpacity(0.2)),
        ),
      ),

      // List tiles modernes fintech
      listTileTheme: ListTileThemeData(
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        titleTextStyle: getHeadingStyle(size: 16),
        subtitleTextStyle: getBodyStyle(size: 14),
        leadingAndTrailingTextStyle: getBodyStyle(size: 14),
        iconColor: textSecondary,
        tileColor: Colors.transparent,
        selectedTileColor: primaryColor.withOpacity(0.08),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),

      // Divider moderne fintech
      dividerTheme: DividerThemeData(
        color: textSecondary.withOpacity(0.15),
        thickness: 1,
        space: 1,
      ),

      // Icon theme moderne fintech
      iconTheme: IconThemeData(color: textSecondary, size: 24),

      // Progress indicators modernes fintech
      progressIndicatorTheme: ProgressIndicatorThemeData(
        color: primaryColor,
        linearTrackColor: backgroundSecondary,
        circularTrackColor: backgroundSecondary,
        linearMinHeight: 6,
      ),
    );
  }
}
