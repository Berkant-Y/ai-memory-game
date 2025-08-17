import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../models/card_model.dart' as models;
import '../models/game_model.dart';
import '../models/game_state.dart';
import '../viewmodels/game_providers.dart';
import '../widgets/game_card.dart';
import '../widgets/info_dialog.dart';
import '../widgets/completion_dialog.dart';
import '../extensions/card_theme_extension.dart';
import '../constants/app_constants.dart';
import '../utils/common_widgets.dart';

class GameScreen extends ConsumerStatefulWidget {
  final models.CardTheme theme;

  const GameScreen({super.key, required this.theme});

  @override
  ConsumerState<GameScreen> createState() => _GameScreenState();
}

class _GameScreenState extends ConsumerState<GameScreen> {
  @override
  void initState() {
    super.initState();
    // Oyunu başlat
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref.read(gameProvider.notifier).startNewGame(widget.theme);
    });
  }

  @override
  Widget build(BuildContext context) {
    final gameState = ref.watch(gameProvider);
    
    return Scaffold(
      backgroundColor: widget.theme.themeColor,
      appBar: AppBar(
        backgroundColor: widget.theme.themeColor,
        elevation: 0,
        foregroundColor: Colors.white,
        title: Text(
          widget.theme.displayName,
          style: TextStyles.title.copyWith(fontSize: UIConstants.fontXLarge),
        ),
        actions: [
          if (gameState.game != null) ...[
            // Skor göstergesi
            Container(
              margin: const EdgeInsets.only(right: 16),
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.2),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Text(
                'Skor: ${gameState.game!.score}',
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        ],
      ),
      body: Column(
        children: [
          // Oyun bilgileri
          Container(
            padding: const EdgeInsets.all(UIConstants.paddingMedium),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _buildInfoCard(
                  'Hamle',
                  '${gameState.game?.moves ?? 0}',
                  Icons.touch_app,
                ),
                _buildInfoCard(
                  'Eşleşen',
                  '${gameState.game?.matchedPairsCount ?? 0}/${gameState.game?.totalPairs ?? 0}',
                  Icons.check_circle,
                ),
                _buildInfoCard(
                  'İlerleme',
                  '%${gameState.game?.progressPercentage.toInt() ?? 0}',
                  Icons.trending_up,
                ),
              ],
            ),
          ),
          
          // Oyun alanı
          Expanded(
            child: Container(
              margin: const EdgeInsets.all(UIConstants.paddingMedium),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(UIConstants.radiusLarge),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.1),
                    blurRadius: 10,
                    offset: const Offset(0, 5),
                  ),
                ],
              ),
              child: _buildGameArea(gameState),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildGameArea(GameState gameState) {
    if (gameState.isLoading && gameState.game == null) {
      return CommonWidgets.loadingWidget(text: 'Oyun yükleniyor...');
    }

    if (gameState.errorMessage != null) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(
              Icons.error_outline,
              size: UIConstants.iconLarge,
              color: UIConstants.errorRed,
            ),
            const SizedBox(height: UIConstants.paddingMedium),
            Text(
              gameState.errorMessage!,
              textAlign: TextAlign.center,
              style: TextStyles.body.copyWith(color: UIConstants.errorRed),
            ),
            const SizedBox(height: UIConstants.paddingMedium),
            CommonWidgets.primaryButton(
              text: 'Tekrar Dene',
              onPressed: () {
                ref.read(gameProvider.notifier).clearError();
                ref.read(gameProvider.notifier).startNewGame(widget.theme);
              },
            ),
          ],
        ),
      );
    }

    if (gameState.game == null) {
      return const Center(
        child: Text('Oyun yükleniyor...'),
      );
    }

    final game = gameState.game!;

    // Oyun tamamlandıysa tebrik dialog'unu göster
    if (game.isCompleted) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        _showCompletionDialog(game);
      });
    }

    // Bilgi kartı gösteriliyorsa dialog'u göster
    if (gameState.showingInfoCard != null) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        _showInfoDialog(gameState.showingInfoCard!);
      });
    }

    return Padding(
      padding: const EdgeInsets.all(16),
      child: GridView.builder(
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 4,
          mainAxisSpacing: 8,
          crossAxisSpacing: 8,
          childAspectRatio: 0.75,
        ),
        itemCount: game.cards.length,
        itemBuilder: (context, index) {
          final card = game.cards[index];
          return GameCard(
            card: card,
            onTap: gameState.isLoading ? null : () {
              ref.read(gameProvider.notifier).flipCard(card.id);
            },
          ).animate().fadeIn(delay: Duration(milliseconds: index * 50));
        },
      ),
    );
  }

  Widget _buildInfoCard(String title, String value, IconData icon) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: UIConstants.paddingMedium, 
        vertical: UIConstants.paddingSmall
      ),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.2),
        borderRadius: BorderRadius.circular(UIConstants.radiusMedium),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            icon,
            color: Colors.white,
            size: UIConstants.iconMedium,
          ),
          const SizedBox(height: UIConstants.paddingSmall / 2),
          Text(
            value,
            style: TextStyles.button,
          ),
          Text(
            title,
            style: TextStyle(
              color: Colors.white.withValues(alpha: 0.8),
              fontSize: UIConstants.fontSmall,
            ),
          ),
        ],
      ),
    );
  }

  void _showInfoDialog(models.CardModel card) {
    showDialog(
      context: context,
      builder: (context) => InfoDialog(card: card),
    ).then((_) {
      ref.read(gameProvider.notifier).hideCardInfo();
    });
  }

  void _showCompletionDialog(GameModel game) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => CompletionDialog(game: game),
    );
  }
}
