import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../models/card_model.dart' as models;

class GameCard extends StatelessWidget {
  final models.CardModel card;
  final VoidCallback? onTap;

  const GameCard({
    super.key,
    required this.card,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 600),
        curve: Curves.easeInOut,
        child: card.isFlipped || card.isMatched
            ? _buildFrontSide()
            : _buildBackSide(),
      ),
    );
  }

  Widget _buildFrontSide() {
    return Container(
      decoration: BoxDecoration(
        color: card.isMatched ? Colors.green.shade100 : Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: card.isMatched ? Colors.green : _getThemeColor(card.theme),
          width: card.isMatched ? 3 : 2,
        ),
        boxShadow: [
          BoxShadow(
            color: (card.isMatched ? Colors.green : _getThemeColor(card.theme))
                .withValues(alpha: 0.3),
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // Emoji display instead of icon
          Container(
            width: 50,
            height: 50,
            decoration: BoxDecoration(
              color: card.isMatched 
                  ? Colors.green.withValues(alpha: 0.1)
                  : _getThemeColor(card.theme).withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Center(
              child: Text(
                card.imagePath,
                style: const TextStyle(fontSize: 30),
              ),
            ),
          ),
          const SizedBox(height: 8),
          Text(
            card.name,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.bold,
              color: card.isMatched ? Colors.green.shade700 : Colors.grey.shade700,
            ),
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
          if (card.isMatched)
            const Icon(
              Icons.check_circle,
              color: Colors.green,
              size: 16,
            ).animate().scale(delay: 200.ms),
        ],
      ),
    );
  }

  Widget _buildBackSide() {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            _getThemeColor(card.theme),
            _getThemeColor(card.theme).withValues(alpha: 0.8),
          ],
        ),
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: _getThemeColor(card.theme).withValues(alpha: 0.3),
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: const Center(
        child: Icon(
          Icons.help_outline,
          color: Colors.white,
          size: 32,
        ),
      ),
    );
  }

  Color _getThemeColor(models.CardTheme theme) {
    switch (theme) {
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
