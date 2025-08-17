import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../models/game_model.dart';
import '../models/card_model.dart' as models;
import '../extensions/card_theme_extension.dart';

class CompletionDialog extends StatelessWidget {
  final GameModel game;

  const CompletionDialog({
    super.key,
    required this.game,
  });

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: Colors.transparent,
      child: Container(
        constraints: const BoxConstraints(maxWidth: 400),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.2),
              blurRadius: 20,
              offset: const Offset(0, 10),
            ),
          ],
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Header with celebration
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(30),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [
                    _getThemeColor(game.theme),
                    _getThemeColor(game.theme).withValues(alpha: 0.8),
                  ],
                ),
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(20),
                  topRight: Radius.circular(20),
                ),
              ),
              child: Column(
                children: [
                  const Icon(
                    Icons.celebration,
                    color: Colors.white,
                    size: 60,
                  ).animate().scale(delay: 200.ms).then().shake(),
                  const SizedBox(height: 16),
                  const Text(
                    'Tebrikler!',
                    style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    '${game.theme.displayName} temasını tamamladın!',
                    style: const TextStyle(
                      fontSize: 16,
                      color: Colors.white,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),
            
            // Game statistics
            Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                children: [
                  _buildStatRow(
                    'Toplam Skor',
                    '${game.score}',
                    Icons.star,
                    Colors.amber.shade600,
                  ),
                  const SizedBox(height: 12),
                  _buildStatRow(
                    'Hamle Sayısı',
                    '${game.moves}',
                    Icons.touch_app,
                    Colors.blue.shade600,
                  ),
                  const SizedBox(height: 12),
                  _buildStatRow(
                    'Süre',
                    _formatDuration(game.completionTime ?? Duration.zero),
                    Icons.timer,
                    Colors.green.shade600,
                  ),
                  const SizedBox(height: 12),
                  _buildStatRow(
                    'Eşleşen Çiftler',
                    '${game.matchedPairsCount}/${game.totalPairs}',
                    Icons.check_circle,
                    Colors.purple.shade600,
                  ),
                ],
              ),
            ),
            
            // Action buttons
            Padding(
              padding: const EdgeInsets.only(bottom: 20, left: 20, right: 20),
              child: Column(
                children: [
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: () {
                        Navigator.of(context).pop(); // Dialog'u kapat
                        Navigator.of(context).pop(); // Game ekranından çık
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: _getThemeColor(game.theme),
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      child: const Text(
                        'Ana Menüye Dön',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  SizedBox(
                    width: double.infinity,
                    child: OutlinedButton(
                      onPressed: () {
                        Navigator.of(context).pop(); // Dialog'u kapat
                        // Oyunu yeniden başlat
                        // Bu functionality GameScreen'de handle edilecek
                      },
                      style: OutlinedButton.styleFrom(
                        foregroundColor: _getThemeColor(game.theme),
                        side: BorderSide(color: _getThemeColor(game.theme)),
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      child: const Text(
                        'Tekrar Oyna',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStatRow(String title, String value, IconData icon, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: color.withValues(alpha: 0.2),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(
              icon,
              color: color,
              size: 20,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              title,
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w500,
                color: Colors.grey.shade700,
              ),
            ),
          ),
          Text(
            value,
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: color,
            ),
          ),
        ],
      ),
    );
  }

  String _formatDuration(Duration duration) {
    final minutes = duration.inMinutes;
    final seconds = duration.inSeconds % 60;
    return '${minutes.toString().padLeft(1, '0')}:${seconds.toString().padLeft(2, '0')}';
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
