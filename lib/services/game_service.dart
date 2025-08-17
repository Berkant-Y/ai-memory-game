import 'dart:async';
import 'dart:math';
import '../models/card_model.dart';
import '../models/game_model.dart';
import '../data/theme_data.dart';
import 'audio_service.dart';

class GameService {
  static final GameService _instance = GameService._internal();
  factory GameService() => _instance;
  GameService._internal();

  GameModel? _currentGame;
  final List<CardModel> _flippedCards = [];
  Timer? _flipBackTimer;
  final AudioService _audioService = AudioService();

  GameModel? get currentGame => _currentGame;
  List<CardModel> get flippedCards => _flippedCards;

  // Yeni oyun başlat
  GameModel startNewGame(CardTheme theme) {
    _currentGame = GameModel(
      id: _generateGameId(),
      theme: theme,
      cards: ThemeData.getCardsForTheme(theme),
      startTime: DateTime.now(),
    );
    
    _flippedCards.clear();
    _flipBackTimer?.cancel();
    
    return _currentGame!;
  }

  // Kart tıklama işlemi
  Future<GameUpdateResult> flipCard(String cardId) async {
    if (_currentGame == null) {
      return GameUpdateResult(
        success: false,
        message: 'Oyun başlatılmamış',
      );
    }

    final cardIndex = _currentGame!.cards.indexWhere((card) => card.id == cardId);
    if (cardIndex == -1) {
      return GameUpdateResult(
        success: false,
        message: 'Kart bulunamadı',
      );
    }

    final card = _currentGame!.cards[cardIndex];

    // Zaten açık veya eşleşmiş kartlara tıklanmasını engelle
    if (card.isFlipped || card.isMatched) {
      return GameUpdateResult(
        success: false,
        message: 'Bu kart zaten açık',
      );
    }

    // Maksimum 2 kart açık olabilir
    if (_flippedCards.length >= 2) {
      return GameUpdateResult(
        success: false,
        message: 'Maksimum 2 kart açık olabilir',
      );
    }

    // Kartı çevir
    final updatedCard = card.copyWith(isFlipped: true);
    _currentGame!.cards[cardIndex] = updatedCard;
    _flippedCards.add(updatedCard);

    // Kart çevirme sesi çal
    _audioService.playCardFlip();

    // Hamle sayısını artır
    _currentGame = _currentGame!.copyWith(
      moves: _currentGame!.moves + 1,
    );

    // 2 kart açıldıysa eşleştirme kontrolü yap
    if (_flippedCards.length == 2) {
      return await _checkMatch();
    }

    return GameUpdateResult(
      success: true,
      message: 'Kart çevrildi',
      updatedGame: _currentGame,
    );
  }

  // Eşleştirme kontrolü
  Future<GameUpdateResult> _checkMatch() async {
    if (_flippedCards.length != 2) {
      return GameUpdateResult(success: false, message: 'Hata: 2 kart olmalı');
    }

    final card1 = _flippedCards[0];
    final card2 = _flippedCards[1];

    if (card1.name == card2.name) {
      // Eşleşme başarılı
      await _handleMatch(card1, card2);
      
      // Eşleşme sesi çal
      _audioService.playCardMatch();
      
      return GameUpdateResult(
        success: true,
        message: 'Eşleşme bulundu!',
        isMatch: true,
        matchedCard: card1,
        updatedGame: _currentGame,
      );
    } else {
      // Eşleşme başarısız - 1 saniye sonra kartları geri çevir
      _flipBackTimer = Timer(const Duration(seconds: 1), () {
        _flipCardsBack();
      });
      
      return GameUpdateResult(
        success: true,
        message: 'Eşleşme yok',
        isMatch: false,
        updatedGame: _currentGame,
      );
    }
  }

  // Eşleşme durumunda yapılacaklar
  Future<void> _handleMatch(CardModel card1, CardModel card2) async {
    // Kartları eşleşmiş olarak işaretle
    for (int i = 0; i < _currentGame!.cards.length; i++) {
      if (_currentGame!.cards[i].id == card1.id || 
          _currentGame!.cards[i].id == card2.id) {
        _currentGame!.cards[i] = _currentGame!.cards[i].copyWith(
          isMatched: true,
          isFlipped: true,
        );
      }
    }

    // Skor hesapla (daha az hamlede eşleştirme = daha yüksek puan)
    final scoreGain = max(100 - _currentGame!.moves, 10);
    
    // Eşleşen çifti listeye ekle
    final updatedMatchedPairs = List<String>.from(_currentGame!.matchedPairs);
    updatedMatchedPairs.add(card1.name);

    _currentGame = _currentGame!.copyWith(
      score: _currentGame!.score + scoreGain,
      matchedPairs: updatedMatchedPairs,
    );

    _flippedCards.clear();

    // Oyun tamamlandı mı kontrol et
    if (_isGameCompleted()) {
      _currentGame = _currentGame!.copyWith(
        status: GameStatus.completed,
        completionTime: DateTime.now().difference(_currentGame!.startTime),
      );
      
      // Oyun tamamlanma sesi çal
      _audioService.playGameComplete();
    }
  }

  // Kartları geri çevir
  void _flipCardsBack() {
    if (_currentGame == null) return;

    for (int i = 0; i < _currentGame!.cards.length; i++) {
      final card = _currentGame!.cards[i];
      if (_flippedCards.any((flipped) => flipped.id == card.id) && !card.isMatched) {
        _currentGame!.cards[i] = card.copyWith(isFlipped: false);
      }
    }

    _flippedCards.clear();
  }

  // Oyun tamamlandı mı?
  bool _isGameCompleted() {
    return _currentGame!.cards.every((card) => card.isMatched);
  }

  // Oyunu sıfırla
  void resetGame() {
    _flipBackTimer?.cancel();
    _flippedCards.clear();
    _currentGame = null;
  }

  // Oyunu duraklat/devam ettir
  void pauseGame() {
    if (_currentGame?.status == GameStatus.playing) {
      _currentGame = _currentGame!.copyWith(status: GameStatus.paused);
    }
  }

  void resumeGame() {
    if (_currentGame?.status == GameStatus.paused) {
      _currentGame = _currentGame!.copyWith(status: GameStatus.playing);
    }
  }

  String _generateGameId() {
    return 'game_${DateTime.now().millisecondsSinceEpoch}_${Random().nextInt(1000)}';
  }

  void dispose() {
    _flipBackTimer?.cancel();
  }
}

class GameUpdateResult {
  final bool success;
  final String message;
  final bool isMatch;
  final CardModel? matchedCard;
  final GameModel? updatedGame;

  GameUpdateResult({
    required this.success,
    required this.message,
    this.isMatch = false,
    this.matchedCard,
    this.updatedGame,
  });
}
