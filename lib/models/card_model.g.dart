// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'card_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CardModel _$CardModelFromJson(Map<String, dynamic> json) => CardModel(
  id: json['id'] as String,
  name: json['name'] as String,
  imagePath: json['imagePath'] as String,
  theme: $enumDecode(_$CardThemeEnumMap, json['theme']),
  details: (json['details'] as Map<String, dynamic>?)?.map(
    (k, e) => MapEntry(k, e as String),
  ),
  isFlipped: json['isFlipped'] as bool? ?? false,
  isMatched: json['isMatched'] as bool? ?? false,
);

Map<String, dynamic> _$CardModelToJson(CardModel instance) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'imagePath': instance.imagePath,
  'theme': _$CardThemeEnumMap[instance.theme]!,
  'details': instance.details,
  'isFlipped': instance.isFlipped,
  'isMatched': instance.isMatched,
};

const _$CardThemeEnumMap = {
  CardTheme.animals: 'animals',
  CardTheme.fruits: 'fruits',
  CardTheme.countries: 'countries',
  CardTheme.colors: 'colors',
};
