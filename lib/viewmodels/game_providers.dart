import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/card_model.dart';
import '../models/game_state.dart';
import '../services/game_service.dart';
import 'game_notifiers.dart';

// Service Providers
final gameServiceProvider = Provider<GameService>((ref) {
  return GameService();
});

// State Providers - MVVM Provider layer
final gameProvider = StateNotifierProvider<GameNotifier, GameState>((ref) {
  final gameService = ref.watch(gameServiceProvider);
  return GameNotifier(gameService);
});

final collectionProvider = StateNotifierProvider<CollectionNotifier, List<CardModel>>((ref) {
  return CollectionNotifier();
});

final selectedThemeProvider = StateProvider<CardTheme?>((ref) {
  return null;
});
