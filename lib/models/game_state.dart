import 'game_model.dart';
import 'card_model.dart';

/// Game state model - UI katmanının ihtiyaç duyduğu state yapısı
class GameState {
  final GameModel? game;
  final bool isLoading;
  final String? errorMessage;
  final CardModel? showingInfoCard;

  const GameState({
    this.game,
    this.isLoading = false,
    this.errorMessage,
    this.showingInfoCard,
  });

  GameState copyWith({
    GameModel? game,
    bool? isLoading,
    String? errorMessage,
    CardModel? showingInfoCard,
    bool clearError = false,
    bool clearInfoCard = false,
  }) {
    return GameState(
      game: game ?? this.game,
      isLoading: isLoading ?? this.isLoading,
      errorMessage: clearError ? null : (errorMessage ?? this.errorMessage),
      showingInfoCard: clearInfoCard ? null : (showingInfoCard ?? this.showingInfoCard),
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is GameState &&
        other.game == game &&
        other.isLoading == isLoading &&
        other.errorMessage == errorMessage &&
        other.showingInfoCard == showingInfoCard;
  }

  @override
  int get hashCode {
    return game.hashCode ^
        isLoading.hashCode ^
        errorMessage.hashCode ^
        showingInfoCard.hashCode;
  }
}
