// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'game_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GameModel _$GameModelFromJson(Map<String, dynamic> json) => GameModel(
  id: json['id'] as String,
  theme: $enumDecode(_$CardThemeEnumMap, json['theme']),
  cards: (json['cards'] as List<dynamic>)
      .map((e) => CardModel.fromJson(e as Map<String, dynamic>))
      .toList(),
  score: (json['score'] as num?)?.toInt() ?? 0,
  moves: (json['moves'] as num?)?.toInt() ?? 0,
  startTime: DateTime.parse(json['startTime'] as String),
  status:
      $enumDecodeNullable(_$GameStatusEnumMap, json['status']) ??
      GameStatus.playing,
  matchedPairs:
      (json['matchedPairs'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList() ??
      const [],
  completionTime: json['completionTime'] == null
      ? null
      : Duration(microseconds: (json['completionTime'] as num).toInt()),
);

Map<String, dynamic> _$GameModelToJson(GameModel instance) => <String, dynamic>{
  'id': instance.id,
  'theme': _$CardThemeEnumMap[instance.theme]!,
  'cards': instance.cards,
  'score': instance.score,
  'moves': instance.moves,
  'startTime': instance.startTime.toIso8601String(),
  'status': _$GameStatusEnumMap[instance.status]!,
  'matchedPairs': instance.matchedPairs,
  'completionTime': instance.completionTime?.inMicroseconds,
};

const _$CardThemeEnumMap = {
  CardTheme.animals: 'animals',
  CardTheme.fruits: 'fruits',
  CardTheme.countries: 'countries',
  CardTheme.colors: 'colors',
};

const _$GameStatusEnumMap = {
  GameStatus.playing: 'playing',
  GameStatus.paused: 'paused',
  GameStatus.completed: 'completed',
};

GameStats _$GameStatsFromJson(Map<String, dynamic> json) => GameStats(
  totalGamesPlayed: (json['totalGamesPlayed'] as num?)?.toInt() ?? 0,
  totalScore: (json['totalScore'] as num?)?.toInt() ?? 0,
  bestTime: json['bestTime'] == null
      ? Duration.zero
      : Duration(microseconds: (json['bestTime'] as num).toInt()),
  totalMoves: (json['totalMoves'] as num?)?.toInt() ?? 0,
  themeStats:
      (json['themeStats'] as Map<String, dynamic>?)?.map(
        (k, e) =>
            MapEntry($enumDecode(_$CardThemeEnumMap, k), (e as num).toInt()),
      ) ??
      const {},
);

Map<String, dynamic> _$GameStatsToJson(GameStats instance) => <String, dynamic>{
  'totalGamesPlayed': instance.totalGamesPlayed,
  'totalScore': instance.totalScore,
  'bestTime': instance.bestTime.inMicroseconds,
  'totalMoves': instance.totalMoves,
  'themeStats': instance.themeStats.map(
    (k, e) => MapEntry(_$CardThemeEnumMap[k]!, e),
  ),
};
