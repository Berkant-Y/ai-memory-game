import 'package:json_annotation/json_annotation.dart';
import 'card_model.dart';

part 'game_model.g.dart';

@JsonSerializable()
class GameModel {
  final String id;
  final CardTheme theme;
  final List<CardModel> cards;
  final int score;
  final int moves;
  final DateTime startTime;
  final GameStatus status;
  final List<String> matchedPairs;
  final Duration? completionTime;

  GameModel({
    required this.id,
    required this.theme,
    required this.cards,
    this.score = 0,
    this.moves = 0,
    required this.startTime,
    this.status = GameStatus.playing,
    this.matchedPairs = const [],
    this.completionTime,
  });

  GameModel copyWith({
    String? id,
    CardTheme? theme,
    List<CardModel>? cards,
    int? score,
    int? moves,
    DateTime? startTime,
    GameStatus? status,
    List<String>? matchedPairs,
    Duration? completionTime,
  }) {
    return GameModel(
      id: id ?? this.id,
      theme: theme ?? this.theme,
      cards: cards ?? this.cards,
      score: score ?? this.score,
      moves: moves ?? this.moves,
      startTime: startTime ?? this.startTime,
      status: status ?? this.status,
      matchedPairs: matchedPairs ?? this.matchedPairs,
      completionTime: completionTime ?? this.completionTime,
    );
  }

  bool get isCompleted => status == GameStatus.completed;
  
  int get totalPairs => cards.length ~/ 2;
  
  int get matchedPairsCount => matchedPairs.length;
  
  double get progressPercentage => 
      totalPairs > 0 ? (matchedPairsCount / totalPairs) * 100 : 0;

  factory GameModel.fromJson(Map<String, dynamic> json) =>
      _$GameModelFromJson(json);

  Map<String, dynamic> toJson() => _$GameModelToJson(this);
}

enum GameStatus {
  @JsonValue('playing')
  playing,
  @JsonValue('paused')
  paused,
  @JsonValue('completed')
  completed,
}

@JsonSerializable()
class GameStats {
  final int totalGamesPlayed;
  final int totalScore;
  final Duration bestTime;
  final int totalMoves;
  final Map<CardTheme, int> themeStats;

  GameStats({
    this.totalGamesPlayed = 0,
    this.totalScore = 0,
    this.bestTime = Duration.zero,
    this.totalMoves = 0,
    this.themeStats = const {},
  });

  GameStats copyWith({
    int? totalGamesPlayed,
    int? totalScore,
    Duration? bestTime,
    int? totalMoves,
    Map<CardTheme, int>? themeStats,
  }) {
    return GameStats(
      totalGamesPlayed: totalGamesPlayed ?? this.totalGamesPlayed,
      totalScore: totalScore ?? this.totalScore,
      bestTime: bestTime ?? this.bestTime,
      totalMoves: totalMoves ?? this.totalMoves,
      themeStats: themeStats ?? this.themeStats,
    );
  }

  factory GameStats.fromJson(Map<String, dynamic> json) =>
      _$GameStatsFromJson(json);

  Map<String, dynamic> toJson() => _$GameStatsToJson(this);
}
