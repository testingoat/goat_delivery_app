import 'package:flutter/material.dart';

/// GOAT DELIVERY App Color Palette
/// 
/// Material 3 Design System Colors:
/// - Primary: #C4622D (Goat Brown)
/// - Secondary: #F2A541 (Warm Sand) 
/// - Tertiary: #004D40 (Deep Teal accent)
/// - Neutral: #FFFFFF / #121212 (system)
/// - Error: #B00020
/// 
/// WCAG 2.1 AA contrast compliant
class AppColors {
  AppColors._();

  // Primary Colors
  static const Color primary = Color(0xFFC4622D); // Goat Brown
  static const Color onPrimary = Color(0xFFFFFFFF);
  static const Color primaryContainer = Color(0xFFFFDCC2);
  static const Color onPrimaryContainer = Color(0xFF3E1400);

  // Secondary Colors  
  static const Color secondary = Color(0xFFF2A541); // Warm Sand
  static const Color onSecondary = Color(0xFF000000);
  static const Color secondaryContainer = Color(0xFFFFE0B3);
  static const Color onSecondaryContainer = Color(0xFF4A2800);

  // Tertiary Colors
  static const Color tertiary = Color(0xFF004D40); // Deep Teal
  static const Color onTertiary = Color(0xFFFFFFFF);
  static const Color tertiaryContainer = Color(0xFF6FF6E8);
  static const Color onTertiaryContainer = Color(0xFF00201B);

  // Error Colors
  static const Color error = Color(0xFFB00020);
  static const Color onError = Color(0xFFFFFFFF);
  static const Color errorContainer = Color(0xFFFFDAD6);
  static const Color onErrorContainer = Color(0xFF410002);

  // Neutral Colors (Light Theme)
  static const Color backgroundLight = Color(0xFFFFFFFF);
  static const Color onBackgroundLight = Color(0xFF1F1B16);
  static const Color surfaceLight = Color(0xFFFFFBFF);
  static const Color onSurfaceLight = Color(0xFF1F1B16);
  static const Color surfaceVariantLight = Color(0xFFF0E0CF);
  static const Color onSurfaceVariantLight = Color(0xFF50453A);

  // Neutral Colors (Dark Theme)
  static const Color backgroundDark = Color(0xFF121212);
  static const Color onBackgroundDark = Color(0xFFEAE1D9);
  static const Color surfaceDark = Color(0xFF1F1B16);
  static const Color onSurfaceDark = Color(0xFFEAE1D9);
  static const Color surfaceVariantDark = Color(0xFF50453A);
  static const Color onSurfaceVariantDark = Color(0xFFD3C4B4);

  // Outline Colors
  static const Color outlineLight = Color(0xFF82746A);
  static const Color outlineDark = Color(0xFFA08D82);
  static const Color outlineVariantLight = Color(0xFFD3C4B4);
  static const Color outlineVariantDark = Color(0xFF50453A);

  // Surface Tint
  static const Color surfaceTint = primary;

  // Inverse Colors
  static const Color inverseSurface = Color(0xFF34302A);
  static const Color onInverseSurface = Color(0xFFF5F1EA);
  static const Color inversePrimary = Color(0xFFFFB68A);

  // Shadow & Scrim
  static const Color shadow = Color(0xFF000000);
  static const Color scrim = Color(0xFF000000);

  // Custom App Colors
  static const Color success = Color(0xFF4CAF50);
  static const Color warning = Color(0xFFFF9800);
  static const Color info = Color(0xFF2196F3);

  // Delivery Status Colors
  static const Color statusPending = Color(0xFFFF9800);
  static const Color statusConfirmed = Color(0xFF2196F3);
  static const Color statusPreparing = Color(0xFFFF5722);
  static const Color statusOnTheWay = Color(0xFF9C27B0);
  static const Color statusDelivered = Color(0xFF4CAF50);
  static const Color statusCancelled = Color(0xFFF44336);

  // Meat Category Colors
  static const Color goatMeat = Color(0xFFD32F2F);
  static const Color beef = Color(0xFF8D6E63);
  static const Color mutton = Color(0xFF795548);
  static const Color chicken = Color(0xFFFFB74D);
  static const Color seafood = Color(0xFF26C6DA);

  // Gradient Colors
  static const List<Color> primaryGradient = [
    Color(0xFF004D40), // Deep Teal
    Color(0xFFC4622D), // Goat Brown
  ];

  static const List<Color> secondaryGradient = [
    Color(0xFFF2A541), // Warm Sand
    Color(0xFFFFE0B3), // Light Sand
  ];

  static const List<Color> successGradient = [
    Color(0xFF4CAF50),
    Color(0xFF81C784),
  ];

  static const List<Color> errorGradient = [
    Color(0xFFB00020),
    Color(0xFFEF5350),
  ];

  // Glassmorphism Colors
  static Color glassMorphismLight = Colors.white.withOpacity(0.25);
  static Color glassMorphismDark = Colors.white.withOpacity(0.1);
  static Color glassMorphismBorder = Colors.white.withOpacity(0.2);

  // Card Colors
  static const Color cardLight = Color(0xFFFFFFFF);
  static const Color cardDark = Color(0xFF2C2C2C);

  // Divider Colors
  static Color dividerLight = Colors.grey.withOpacity(0.2);
  static Color dividerDark = Colors.white.withOpacity(0.1);

  // Text Colors
  static const Color textPrimaryLight = Color(0xFF1F1B16);
  static const Color textPrimaryDark = Color(0xFFEAE1D9);
  static const Color textSecondaryLight = Color(0xFF50453A);
  static const Color textSecondaryDark = Color(0xFFD3C4B4);
  static const Color textDisabledLight = Color(0xFF82746A);
  static const Color textDisabledDark = Color(0xFFA08D82);

  // Helper Methods
  static Color getStatusColor(String status) {
    switch (status.toLowerCase()) {
      case 'pending':
        return statusPending;
      case 'confirmed':
        return statusConfirmed;
      case 'preparing':
        return statusPreparing;
      case 'on_the_way':
      case 'ontheway':
        return statusOnTheWay;
      case 'delivered':
        return statusDelivered;
      case 'cancelled':
        return statusCancelled;
      default:
        return statusPending;
    }
  }

  static Color getMeatCategoryColor(String category) {
    switch (category.toLowerCase()) {
      case 'goat':
      case 'goat_meat':
        return goatMeat;
      case 'beef':
        return beef;
      case 'mutton':
      case 'lamb':
        return mutton;
      case 'chicken':
      case 'poultry':
        return chicken;
      case 'seafood':
      case 'fish':
        return seafood;
      default:
        return primary;
    }
  }

  static LinearGradient getPrimaryGradient({
    AlignmentGeometry begin = Alignment.topLeft,
    AlignmentGeometry end = Alignment.bottomRight,
  }) {
    return LinearGradient(
      begin: begin,
      end: end,
      colors: primaryGradient,
    );
  }

  static LinearGradient getSecondaryGradient({
    AlignmentGeometry begin = Alignment.topLeft,
    AlignmentGeometry end = Alignment.bottomRight,
  }) {
    return LinearGradient(
      begin: begin,
      end: end,
      colors: secondaryGradient,
    );
  }

  static LinearGradient getStatusGradient(String status) {
    final color = getStatusColor(status);
    return LinearGradient(
      colors: [
        color,
        color.withOpacity(0.7),
      ],
    );
  }
}
