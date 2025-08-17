import 'package:flutter/material.dart';

/// UI Constants - Tekrar eden UI değerleri
class UIConstants {
  // Renkler
  static const Color primaryBlue = Color(0xFF1E3A8A);
  static const Color lightBlue = Color(0xFF3B82F6);
  static const Color successGreen = Color(0xFF10B981);
  static const Color warningOrange = Color(0xFFF59E0B);
  static const Color errorRed = Color(0xFFEF4444);
  static const Color purpleAccent = Color(0xFF8B5CF6);
  
  // Padding & Margin değerleri
  static const double paddingSmall = 8.0;
  static const double paddingMedium = 16.0;
  static const double paddingLarge = 20.0;
  static const double paddingXLarge = 30.0;
  
  // Border Radius değerleri
  static const double radiusSmall = 8.0;
  static const double radiusMedium = 12.0;
  static const double radiusLarge = 20.0;
  
  // Font Size değerleri
  static const double fontSmall = 12.0;
  static const double fontMedium = 14.0;
  static const double fontLarge = 16.0;
  static const double fontXLarge = 18.0;
  static const double fontTitle = 24.0;
  static const double fontHeader = 32.0;
  
  // Icon Size değerleri
  static const double iconSmall = 20.0;
  static const double iconMedium = 24.0;
  static const double iconLarge = 40.0;
  
  // Card boyutları
  static const double cardWidth = 80.0;
  static const double cardHeight = 100.0;
  
  // Animation süreleri
  static const Duration animationShort = Duration(milliseconds: 200);
  static const Duration animationMedium = Duration(milliseconds: 300);
  static const Duration animationLong = Duration(milliseconds: 500);
}

/// Text Style Constants - Tekrar eden text stilleri
class TextStyles {
  static const TextStyle title = TextStyle(
    fontSize: UIConstants.fontHeader,
    fontWeight: FontWeight.bold,
    color: Colors.white,
  );
  
  static const TextStyle subtitle = TextStyle(
    fontSize: UIConstants.fontLarge,
    fontWeight: FontWeight.w500,
    color: Colors.white70,
  );
  
  static const TextStyle body = TextStyle(
    fontSize: UIConstants.fontMedium,
    color: Colors.black87,
  );
  
  static const TextStyle caption = TextStyle(
    fontSize: UIConstants.fontSmall,
    color: Colors.grey,
  );
  
  static const TextStyle button = TextStyle(
    fontSize: UIConstants.fontLarge,
    fontWeight: FontWeight.w600,
    color: Colors.white,
  );
}

/// Game Constants - Oyun ile ilgili sabitler
class GameConstants {
  static const int defaultGridSize = 4;
  static const int maxFlippedCards = 2;
  static const Duration cardFlipDelay = Duration(milliseconds: 1000);
  static const Duration infoCardDelay = Duration(milliseconds: 2000);
}
