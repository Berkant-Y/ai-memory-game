import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/card_model.dart';
import '../models/game_state.dart';
import '../services/game_service.dart';

/// Game business logic - MVVM ViewModel katmanı
class GameNotifier extends StateNotifier<GameState> {
  final GameService _gameService;

  GameNotifier(this._gameService) : super(const GameState());

  /// Yeni oyun başlat
  void startNewGame(CardTheme theme) {
    state = state.copyWith(isLoading: true, clearError: true);
    
    try {
      final game = _gameService.startNewGame(theme);
      state = state.copyWith(
        game: game,
        isLoading: false,
      );
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        errorMessage: 'Oyun başlatılamadı: $e',
      );
    }
  }

  /// Kart çevir
  Future<void> flipCard(String cardId) async {
    if (state.isLoading) return;

    state = state.copyWith(isLoading: true);
    
    try {
      final result = await _gameService.flipCard(cardId);
      
      if (result.success) {
        state = state.copyWith(
          game: result.updatedGame,
          isLoading: false,
        );

        // Eşleşme başarılıysa bilgi kartını göster
        if (result.isMatch && result.matchedCard != null) {
          showCardInfo(result.matchedCard!);
        }
      } else {
        state = state.copyWith(
          isLoading: false,
          errorMessage: result.message,
        );
      }
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        errorMessage: 'Kart çevrilemedi: $e',
      );
    }
  }

  /// Kart bilgisini göster
  void showCardInfo(CardModel card) {
    state = state.copyWith(showingInfoCard: card);
  }

  /// Bilgi kartını kapat
  void hideCardInfo() {
    state = state.copyWith(clearInfoCard: true);
  }

  /// Oyunu duraklat
  void pauseGame() {
    _gameService.pauseGame();
    if (_gameService.currentGame != null) {
      state = state.copyWith(game: _gameService.currentGame);
    }
  }

  /// Oyunu devam ettir
  void resumeGame() {
    _gameService.resumeGame();
    if (_gameService.currentGame != null) {
      state = state.copyWith(game: _gameService.currentGame);
    }
  }

  /// Oyunu sıfırla
  void resetGame() {
    _gameService.resetGame();
    state = const GameState();
  }

  /// Hatayı temizle
  void clearError() {
    state = state.copyWith(clearError: true);
  }
}

/// Collection business logic - MVVM ViewModel katmanı
class CollectionNotifier extends StateNotifier<List<CardModel>> {
  CollectionNotifier() : super([]);

  /// Koleksiyona kart ekle
  void addCard(CardModel card) {
    if (!state.any((c) => c.name == card.name && c.theme == card.theme)) {
      state = [...state, card]..sort((a, b) => a.name.compareTo(b.name));
    }
  }

  /// Koleksiyonu temizle
  void clearCollection() {
    state = [];
  }

  /// Belirli temadaki kartları getir
  List<CardModel> getCardsByTheme(CardTheme theme) {
    return state.where((card) => card.theme == theme).toList();
  }
}
