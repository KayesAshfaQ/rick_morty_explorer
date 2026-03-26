import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:hive/hive.dart';

part 'character_location_model.freezed.dart';
part 'character_location_model.g.dart';

@freezed
@HiveType(typeId: 1)
class CharacterLocationModel with _$CharacterLocationModel {
  const factory CharacterLocationModel({
    @HiveField(0) required String name,
    @HiveField(1) required String url,
  }) = _CharacterLocationModel;

  factory CharacterLocationModel.fromJson(Map<String, dynamic> json) =>
      _$CharacterLocationModelFromJson(json);
}
