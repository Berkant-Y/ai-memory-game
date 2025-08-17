import '../models/card_model.dart' as models;
import 'package:flutter/material.dart';

extension CardThemeExtension on models.CardTheme {
  String get displayName {
    switch (this) {
      case models.CardTheme.animals:
        return 'Hayvanlar';
      case models.CardTheme.fruits:
        return 'Meyveler';
      case models.CardTheme.countries:
        return 'Ülkeler';
      case models.CardTheme.colors:
        return 'Renkler';
    }
  }

  String get description {
    switch (this) {
      case models.CardTheme.animals:
        return 'Hayvanlari eşleştir ve öğren!';
      case models.CardTheme.fruits:
        return 'Meyveleri eşleştir ve öğren!';
      case models.CardTheme.countries:
        return 'Ülke bayraklarını eşleştir ve öğren!';
      case models.CardTheme.colors:
        return 'Renkleri eşleştirerek öğren!';
    }
  }
  
  Color get themeColor {
    switch (this) {
      case models.CardTheme.animals:
        return const Color(0xFF10B981);
      case models.CardTheme.fruits:
        return const Color(0xFFF59E0B);
      case models.CardTheme.countries:
        return const Color(0xFFEF4444);
      case models.CardTheme.colors:
        return const Color(0xFF8B5CF6);
    }
  }
}
