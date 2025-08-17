import 'package:json_annotation/json_annotation.dart';

part 'card_model.g.dart';

@JsonSerializable()
class CardModel {
  final String id;
  final String name;
  final String imagePath;
  final CardTheme theme;
  final Map<String, String>? details;
  bool isFlipped;
  bool isMatched;

  CardModel({
    required this.id,
    required this.name,
    required this.imagePath,
    required this.theme,
    this.details,
    this.isFlipped = false,
    this.isMatched = false,
  });

  CardModel copyWith({
    String? id,
    String? name,
    String? imagePath,
    CardTheme? theme,
    Map<String, String>? details,
    bool? isFlipped,
    bool? isMatched,
  }) {
    return CardModel(
      id: id ?? this.id,
      name: name ?? this.name,
      imagePath: imagePath ?? this.imagePath,
      theme: theme ?? this.theme,
      details: details ?? this.details,
      isFlipped: isFlipped ?? this.isFlipped,
      isMatched: isMatched ?? this.isMatched,
    );
  }

  factory CardModel.fromJson(Map<String, dynamic> json) =>
      _$CardModelFromJson(json);

  Map<String, dynamic> toJson() => _$CardModelToJson(this);
}

enum CardTheme {
  @JsonValue('animals')
  animals,
  @JsonValue('fruits')
  fruits,
  @JsonValue('countries')
  countries,
  @JsonValue('colors')
  colors,
}
