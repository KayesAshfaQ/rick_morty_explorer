import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:hive/hive.dart';
import '../../domain/entities/character.dart';
import 'character_location_model.dart';

part 'character_model.freezed.dart';
part 'character_model.g.dart';

@freezed
@HiveType(typeId: 0)
class CharacterModel with _$CharacterModel {
  const CharacterModel._();

  const factory CharacterModel({
    @HiveField(0) required int id,
    @HiveField(1) required String name,
    @HiveField(2) required String status,
    @HiveField(3) required String species,
    @HiveField(4) required String type,
    @HiveField(5) required String gender,
    @HiveField(6) required CharacterLocationModel origin,
    @HiveField(7) required CharacterLocationModel location,
    @HiveField(8) required String image,
  }) = _CharacterModel;

  factory CharacterModel.fromJson(Map<String, dynamic> json) =>
      _$CharacterModelFromJson(json);

  factory CharacterModel.fromDomain(Character character) {
    return CharacterModel(
      id: character.id,
      name: character.name,
      status: character.status,
      species: character.species,
      type: character.type,
      gender: character.gender,
      origin: CharacterLocationModel(name: character.originName, url: ''),
      location: CharacterLocationModel(name: character.locationName, url: ''),
      image: character.image,
    );
  }

  Character toDomain() {
    return Character(
      id: id,
      name: name,
      status: status,
      species: species,
      type: type,
      gender: gender,
      originName: origin.name,
      locationName: location.name,
      image: image,
    );
  }
}
